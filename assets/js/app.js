(() => {
  const $ = (id) => document.getElementById(id);
  const cfg = window.FIED_CONFIG || {};
  const bucketName = cfg.STORAGE_BUCKET || "fied-course-materials";
  let client = null;
  let selectedRole = "candidate";
  let activeUser = null;
  let activeProfile = null;
  let currentCandidateCourses = [];
  let currentCandidateApp = null;
  let currentCertificate = null;

  const escapeHtml = (value) => String(value ?? "").replace(/[&<>"']/g, (c) => ({
    "&":"&amp;","<":"&lt;",">":"&gt;","\"":"&quot;","'":"&#39;"
  }[c]));
  const readableDate = (value) => value ? new Date(value).toLocaleDateString("fr-FR") : "—";
  const formatStatus = (status) => ({
    submitted:"Dossier reçu",payment_review:"Paiement à vérifier",approved:"Candidature validée",rejected:"Candidature rejetée"
  }[status] || status || "—");
  const statusClass = (status) => status === "approved" ? "good" : status === "rejected" ? "bad" : "";

  function getClient() {
    if (client) return client;
    if (!cfg.SUPABASE_URL || !cfg.SUPABASE_ANON_KEY || !window.supabase?.createClient) return null;
    client = window.supabase.createClient(cfg.SUPABASE_URL, cfg.SUPABASE_ANON_KEY, {
      auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true }
    });
    return client;
  }

  function showMessage(node, message, isError = false) {
    if (!node) return;
    node.textContent = message;
    node.classList.toggle("portal-error", isError);
  }

  function openLogin() {
    const modal = $("loginModal");
    modal.classList.add("open");
    modal.setAttribute("aria-hidden", "false");
  }
  function closeLogin() {
    const modal = $("loginModal");
    modal.classList.remove("open");
    modal.setAttribute("aria-hidden", "true");
  }
  function openPortal() {
    $("portalBackdrop").classList.add("open");
    $("portalBackdrop").setAttribute("aria-hidden", "false");
  }
  function closePortal() {
    $("portalBackdrop").classList.remove("open");
    $("portalBackdrop").setAttribute("aria-hidden", "true");
  }

  async function openMySpace() {
    const sb = getClient();
    if (!sb) { openLogin(); showMessage($("loginMessage"), "La plateforme doit d'abord être configurée avec les paramètres du projet Supabase.", true); return; }
    const { data } = await sb.auth.getSession();
    if (data.session?.user) {
      activeUser = data.session.user;
      await enterPortal();
    } else openLogin();
  }

  $("year").textContent = new Date().getFullYear();
  $("openLogin").addEventListener("click", openMySpace);
  $("openLoginIcon").addEventListener("click", openMySpace);
  $("closeLogin").addEventListener("click", closeLogin);
  $("loginModal").addEventListener("click", (event) => { if (event.target === $("loginModal")) closeLogin(); });
  $("closePortal").addEventListener("click", closePortal);
  $("portalBackdrop").addEventListener("click", (event) => { if (event.target === $("portalBackdrop")) closePortal(); });
  document.addEventListener("keydown", (event) => { if (event.key === "Escape") { closeLogin(); closePortal(); } });

  document.querySelectorAll(".role-tab").forEach((tab) => tab.addEventListener("click", () => {
    document.querySelectorAll(".role-tab").forEach((item) => item.classList.remove("active"));
    tab.classList.add("active");
    selectedRole = tab.dataset.role;
    $("loginIdLabel").textContent = selectedRole === "admin" ? "Identifiant administrateur" : "Adresse e-mail";
    $("loginId").placeholder = selectedRole === "admin" ? (cfg.ADMIN_LOGIN_ALIAS || "JP Ndiaye") : "votre@email.com";
    $("loginMessage").textContent = selectedRole === "admin"
      ? "Connectez-vous avec le compte administrateur créé dans Supabase."
      : "Utilisez l'adresse e-mail associée à votre compte candidat.";
  }));

  $("loginForm").addEventListener("submit", async (event) => {
    event.preventDefault();
    const sb = getClient();
    if (!sb) { showMessage($("loginMessage"), "Supabase n'est pas configuré. Renseignez l'URL et la clé anon dans assets/js/config.js.", true); return; }
    const rawId = $("loginId").value.trim();
    let email = rawId;
    if (selectedRole === "admin" && rawId.toLowerCase() === String(cfg.ADMIN_LOGIN_ALIAS || "JP Ndiaye").toLowerCase()) {
      email = cfg.ADMIN_EMAIL || "";
      if (!email) { showMessage($("loginMessage"), "L'adresse e-mail du compte administrateur doit être renseignée dans config.js. L'identifiant affiché reste « JP Ndiaye ».", true); return; }
    }
    if (!email.includes("@")) { showMessage($("loginMessage"), "Saisissez l'adresse e-mail du compte. Pour l'administrateur, l'alias JP Ndiaye doit être associé à ADMIN_EMAIL.", true); return; }
    showMessage($("loginMessage"), "Connexion en cours…");
    const { data, error } = await sb.auth.signInWithPassword({ email, password: $("loginPassword").value });
    if (error) { showMessage($("loginMessage"), error.message, true); return; }
    activeUser = data.user;
    const { data: profile, error: profileError } = await sb.from("fied_profiles").select("*").eq("user_id", activeUser.id).single();
    if (profileError || !profile) {
      await sb.auth.signOut();
      showMessage($("loginMessage"), "Le profil n'a pas été créé. Vérifiez que supabase/schema.sql a bien été exécuté.", true);
      return;
    }
    if (selectedRole === "admin" && profile.role !== "admin") {
      await sb.auth.signOut();
      showMessage($("loginMessage"), "Ce compte n'a pas le rôle administrateur. Attribuez-le depuis Supabase SQL Editor.", true);
      return;
    }
    if (selectedRole === "candidate" && profile.role === "admin") {
      await sb.auth.signOut();
      showMessage($("loginMessage"), "Ce compte est administrateur. Sélectionnez l'onglet Administrateur.", true);
      return;
    }
    activeProfile = profile;
    closeLogin();
    await enterPortal();
  });

  $("applicationForm").addEventListener("submit", async (event) => {
    event.preventDefault();
    const sb = getClient();
    if (!sb) {
      showMessage($("formMessage"), "Le compte ne peut pas encore être créé : la connexion Supabase n'est pas configurée. Aucun renseignement n'a été envoyé.", true);
      return;
    }
    const form = new FormData(event.currentTarget);
    const fullName = String(form.get("full_name") || "").trim();
    const email = String(form.get("email") || "").trim();
    const phone = String(form.get("phone") || "").trim();
    const region = String(form.get("region") || "").trim();
    const experience = String(form.get("experience") || "").trim();
    const password = String(form.get("password") || "");
    if (password.length < 8) { showMessage($("formMessage"), "Le mot de passe doit comporter au moins 8 caractères.", true); return; }
    showMessage($("formMessage"), "Création du compte et enregistrement de la candidature…");
    const { data, error } = await sb.auth.signUp({
      email, password,
      options: { data: { full_name: fullName, phone, region, experience } }
    });
    if (error) { showMessage($("formMessage"), error.message, true); return; }
    event.currentTarget.reset();
    if (data.session?.user) {
      activeUser = data.session.user;
      const { data: profile } = await sb.from("fied_profiles").select("*").eq("user_id", activeUser.id).single();
      activeProfile = profile;
      showMessage($("formMessage"), "Compte créé. Votre espace candidat s'ouvre…");
      await enterPortal();
    } else {
      showMessage($("formMessage"), "Compte créé. Vérifiez votre boîte e-mail pour confirmer l'adresse, puis connectez-vous depuis « Mon espace ». Votre dossier sera créé automatiquement.");
    }
  });

  async function enterPortal() {
    const sb = getClient();
    if (!sb || !activeUser) return;
    if (!activeProfile) {
      const { data } = await sb.from("fied_profiles").select("*").eq("user_id", activeUser.id).single();
      activeProfile = data;
    }
    if (!activeProfile) { openLogin(); showMessage($("loginMessage"), "Profil introuvable. Vérifiez le schéma Supabase.", true); return; }
    $("portalIdentity").textContent = activeProfile.full_name || activeUser.email || "Mon espace";
    $("portalRole").textContent = activeProfile.role === "admin" ? "Administration FIED PRO" : "Espace candidat";
    $("portalContent").innerHTML = '<div class="portal-empty">Chargement de votre espace…</div>';
    openPortal();
    if (activeProfile.role === "admin") await renderAdminDashboard();
    else await renderCandidateDashboard();
  }

  function portalHeader(kicker, title, subtitle = "") {
    return '<div class="portal-title-row"><div><div class="portal-kicker">' + escapeHtml(kicker) + '</div><h2>' + escapeHtml(title) + '</h2><p>' + escapeHtml(subtitle) + '</p></div><button class="portal-btn" data-action="logout">Se déconnecter ↗</button></div>';
  }

  async function renderAdminDashboard() {
    const sb = getClient();
    const root = $("portalContent");
    const [appsResult, coursesResult] = await Promise.all([
      sb.from("fied_candidate_applications").select("*").order("created_at", { ascending: false }),
      sb.from("fied_courses").select("id,slug,title,position,is_published").order("position")
    ]);
    if (appsResult.error || coursesResult.error) {
      root.innerHTML = '<div class="portal-empty">Impossible de charger le tableau de bord. ' + escapeHtml(appsResult.error?.message || coursesResult.error?.message) + '</div>';
      return;
    }
    const apps = appsResult.data || [];
    const courses = coursesResult.data || [];
    currentCandidateCourses = courses;
    const paid = apps.filter(a => a.payment_verified).length;
    const approved = apps.filter(a => a.status === "approved").length;
    const waiting = apps.filter(a => !a.payment_verified).length;
    const rows = apps.map((a) => '<tr><td><strong>' + escapeHtml(a.full_name) + '</strong><small>' + escapeHtml(a.email) + ' · ' + escapeHtml(a.phone) + '</small></td><td>' + escapeHtml(a.region) + '<small>' + escapeHtml(a.experience || "Expérience non précisée") + '</small></td><td>' + (a.payment_reference ? escapeHtml(a.payment_reference) : "—") + '</td><td><span class="status-pill ' + (a.payment_verified ? "good" : "") + '">' + (a.payment_verified ? "Paiement vérifié" : "À vérifier") + '</span><small>' + escapeHtml(formatStatus(a.status)) + '</small></td><td>' +
      (a.payment_reference && !a.payment_verified ? '<button class="portal-btn" data-action="confirm-payment" data-id="' + a.id + '">Confirmer paiement</button>' : '') +
      (a.status !== "approved" ? '<button class="portal-btn primary" data-action="approve-app" data-id="' + a.id + '">Valider</button>' : '<button class="portal-btn" data-action="issue-cert" data-user="' + a.user_id + '">Émettre attestation</button>') +
      (a.status !== "rejected" && a.status !== "approved" ? '<button class="portal-btn danger" data-action="reject-app" data-id="' + a.id + '">Rejeter</button>' : '') +
      '</td></tr>').join("");
    root.innerHTML = portalHeader("TABLEAU DE BORD ADMINISTRATEUR", "Suivi des candidatures", "Vérifiez les paiements, prenez les décisions et gérez les ressources pédagogiques.") +
      '<div class="portal-stats"><div class="portal-stat"><small>Total des candidatures</small><strong>' + apps.length + '</strong></div><div class="portal-stat"><small>Paiements vérifiés</small><strong>' + paid + '</strong></div><div class="portal-stat"><small>À examiner</small><strong>' + waiting + '</strong></div><div class="portal-stat"><small>Candidats validés</small><strong>' + approved + '</strong></div></div>' +
      '<section class="portal-card"><h3>Candidatures reçues</h3><p>Confirmez d\'abord la référence Wave, puis validez ou rejetez le dossier.</p><div class="portal-table-wrap"><table class="portal-table"><thead><tr><th>Candidat</th><th>Localisation</th><th>Référence paiement</th><th>État du dossier</th><th>Actions</th></tr></thead><tbody>' + (rows || '<tr><td colspan="5">Aucune candidature enregistrée.</td></tr>') + '</tbody></table></div><p id="adminActionMessage" class="portal-message" aria-live="polite"></p></section>' +
      '<section class="portal-card"><h3>Catalogue des cours</h3><p>10 cours initiaux et les évaluations associées sont chargés par le fichier seed.sql.</p><div class="portal-stats">' + courses.map(c => '<div class="portal-stat"><small>Cours ' + String(c.position).padStart(2,"0") + '</small><strong style="font-size:14px">' + escapeHtml(c.title) + '</strong><small>' + (c.is_published ? "Publié" : "Masqué") + '</small></div>').join("") + '</div><form id="addCourseForm"><div class="portal-form-grid"><label class="full">Ajouter un cours — titre<input name="title" required placeholder="Titre du nouveau cours"></label><label class="full">Résumé<input name="summary" required placeholder="Description courte du cours"></label><label>Durée (minutes)<input name="duration" type="number" min="15" value="120" required></label></div><div class="portal-actions"><button class="portal-btn primary" type="submit">Ajouter le cours</button></div><p class="portal-message" id="courseActionMessage"></p></form></section>' +
      '<section class="portal-card"><h3>Ajouter un support pédagogique</h3><p>Formats acceptés : PDF, Word, PowerPoint, image ou vidéo MP4 (20 Mo maximum). Vous pouvez aussi ajouter un lien externe.</p><form id="materialForm"><div class="portal-form-grid"><label>Cours<select name="course_id" required>' + courses.map(c => '<option value="' + c.id + '">' + escapeHtml(c.title) + '</option>').join("") + '</select></label><label>Titre du support<input name="title" required placeholder="Ex. : Guide pratique de l\'entretien"></label><label class="full">Description<textarea name="description" placeholder="Présentez brièvement le support"></textarea></label><label>Fichier<input type="file" name="file" accept=".pdf,.doc,.docx,.ppt,.pptx,.png,.jpg,.jpeg,.mp4"></label><label>Lien externe (facultatif)<input name="external_url" type="url" placeholder="https://..."></label></div><div class="portal-actions"><button class="portal-btn primary" type="submit">Ajouter le support</button></div><p class="portal-message" id="materialActionMessage"></p></form></section>' +
      '<section class="portal-card"><h3>Supports déjà déposés</h3><div id="adminMaterials"><div class="portal-empty">Chargement des supports…</div></div></section>';
    $("addCourseForm").addEventListener("submit", handleAddCourse);
    $("materialForm").addEventListener("submit", handleAddMaterial);
    await loadAdminMaterials();
  }

  async function loadAdminMaterials() {
    const sb = getClient();
    const box = $("adminMaterials");
    if (!box) return;
    const { data, error } = await sb.from("fied_course_materials").select("id,title,description,course_id,storage_path,external_url,file_name,created_at").order("created_at", { ascending: false });
    if (error) { box.innerHTML = '<p class="portal-error">' + escapeHtml(error.message) + '</p>'; return; }
    const courseNames = new Map(currentCandidateCourses.map(c => [c.id,c.title]));
    if (!data?.length) { box.innerHTML = '<div class="portal-empty">Aucun support ajouté pour le moment.</div>'; return; }
    const links = await Promise.all(data.map(async (m) => {
      if (m.external_url) return [m.id,m.external_url];
      const { data: signed } = await sb.storage.from(bucketName).createSignedUrl(m.storage_path, 3600);
      return [m.id,signed?.signedUrl || "#"];
    }));
    const urls = new Map(links);
    box.innerHTML = '<div class="portal-table-wrap"><table class="portal-table"><thead><tr><th>Support</th><th>Cours</th><th>Ajouté le</th><th>Action</th></tr></thead><tbody>' + data.map(m => '<tr><td><strong>' + escapeHtml(m.title) + '</strong><small>' + escapeHtml(m.file_name || m.description || m.external_url || "") + '</small></td><td>' + escapeHtml(courseNames.get(m.course_id) || "Cours") + '</td><td>' + readableDate(m.created_at) + '</td><td><a class="portal-btn" href="' + escapeHtml(urls.get(m.id) || "#") + '" target="_blank" rel="noopener">Ouvrir</a><button class="portal-btn danger" data-action="delete-material" data-id="' + m.id + '" data-path="' + escapeHtml(m.storage_path || "") + '">Supprimer</button></td></tr>').join("") + '</tbody></table></div>';
  }

  async function handleAddCourse(event) {
    event.preventDefault();
    const sb = getClient();
    const form = new FormData(event.currentTarget);
    const title = String(form.get("title") || "").trim();
    const summary = String(form.get("summary") || "").trim();
    const duration = Number(form.get("duration") || 120);
    const slugBase = title.normalize("NFD").replace(/[\u0300-\u036f]/g,"").toLowerCase().replace(/[^a-z0-9]+/g,"-").replace(/^-|-$/g,"");
    const slug = slugBase + "-" + Date.now().toString().slice(-5);
    const position = (currentCandidateCourses.length ? Math.max(...currentCandidateCourses.map(c => c.position || 0)) : 0) + 1;
    const { error } = await sb.from("fied_courses").insert({ slug,title,summary,duration_minutes:duration,level:"Complémentaire",objectives:[],lessons:[],position,is_published:true,created_by:activeUser.id });
    showMessage($("courseActionMessage"), error ? error.message : "Cours ajouté. Vous pourrez lui associer des supports ci-dessous.", !!error);
    if (!error) await renderAdminDashboard();
  }

  async function handleAddMaterial(event) {
    event.preventDefault();
    const sb = getClient();
    const form = new FormData(event.currentTarget);
    const courseId = form.get("course_id");
    const title = String(form.get("title") || "").trim();
    const description = String(form.get("description") || "").trim();
    const file = form.get("file");
    const externalUrl = String(form.get("external_url") || "").trim();
    const msg = $("materialActionMessage");
    if ((!file || !file.name) && !externalUrl) { showMessage(msg, "Choisissez un fichier ou saisissez un lien externe.", true); return; }
    let storagePath = null;
    let fileName = null;
    let mimeType = null;
    if (file && file.name) {
      if (file.size > 20 * 1024 * 1024) { showMessage(msg, "Le fichier dépasse la limite de 20 Mo.", true); return; }
      fileName = file.name;
      mimeType = file.type || "application/octet-stream";
      const safeName = file.name.normalize("NFD").replace(/[\u0300-\u036f]/g,"").replace(/[^a-zA-Z0-9._-]+/g,"-");
      storagePath = courseId + "/" + Date.now() + "-" + safeName;
      showMessage(msg, "Téléversement du fichier…");
      const { error: uploadError } = await sb.storage.from(bucketName).upload(storagePath,file,{ upsert:false,contentType:mimeType });
      if (uploadError) { showMessage(msg, uploadError.message, true); return; }
    }
    const row = { course_id:courseId,title,description:description || null,storage_path:storagePath,external_url:storagePath ? null : externalUrl,file_name:fileName,mime_type:mimeType,uploaded_by:activeUser.id };
    const { error } = await sb.from("fied_course_materials").insert(row);
    if (error) {
      if (storagePath) await sb.storage.from(bucketName).remove([storagePath]);
      showMessage(msg, error.message, true);
      return;
    }
    event.currentTarget.reset();
    showMessage(msg, "Support ajouté au cours.");
    await loadAdminMaterials();
  }

  async function renderCandidateDashboard() {
    const sb = getClient();
    const root = $("portalContent");
    const [appResult, certResult] = await Promise.all([
      sb.from("fied_candidate_applications").select("*").eq("user_id",activeUser.id).maybeSingle(),
      sb.from("fied_certifications").select("*").eq("user_id",activeUser.id).maybeSingle()
    ]);
    if (appResult.error) { root.innerHTML = '<div class="portal-empty">' + escapeHtml(appResult.error.message) + '</div>'; return; }
    currentCandidateApp = appResult.data;
    currentCertificate = certResult.data;
    const app = currentCandidateApp;
    if (!app) {
      root.innerHTML = portalHeader("ESPACE CANDIDAT","Votre dossier","Aucune candidature n'est encore associée à ce compte.") + '<div class="portal-empty">Votre compte existe mais le dossier n’a pas été créé. Contactez l’administrateur.</div>';
      return;
    }
    const approved = app.status === "approved" && app.payment_verified;
    const paymentBlock = '<section class="portal-card"><h3>Frais de dossier — 500 FCFA</h3><p>Effectuez le paiement par Wave, puis transmettez la référence de transaction ici. L’administrateur confirmera le paiement avant d’approuver votre dossier.</p><a class="portal-btn primary" href="' + escapeHtml(cfg.WAVE_PAYMENT_URL || "https://pay.wave.com/m/M_sn_z1g3MARbvwGb/c/sn/") + '" target="_blank" rel="noopener">Ouvrir Wave ↗</a><form id="paymentRefForm" style="margin-top:17px"><label>Référence de transaction<input name="reference" required minlength="4" placeholder="Référence reçue par SMS"></label><div class="portal-actions"><button type="submit" class="portal-btn primary">Transmettre la référence</button></div><p id="paymentRefMessage" class="portal-message"></p></form><p><span class="status-pill ' + (app.payment_verified ? "good" : "") + '">' + (app.payment_verified ? "Paiement vérifié" : (app.payment_reference ? "Référence transmise, en attente de vérification" : "Paiement non vérifié")) + '</span></p></section>';
    let certBlock = "";
    if (currentCertificate) {
      certBlock = '<section class="portal-card"><h3>Votre attestation</h3><div class="certificate-preview"><img src="assets/images/fied-pro-logo.svg" alt="FIED PRO SENEGAL"><div class="portal-kicker">Attestation officielle de qualification</div><h2>Certificat de réussite</h2><p>La plateforme FIED PRO SENEGAL atteste que</p><div class="cert-name">' + escapeHtml(currentCertificate.full_name_snapshot) + '</div><p>a suivi le parcours de formation et satisfait aux critères de réussite aux évaluations de qualification des enquêteurs de terrain.</p><p>Score moyen : <strong>' + escapeHtml(currentCertificate.score_average) + ' %</strong></p><p>Numéro : <strong>' + escapeHtml(currentCertificate.certificate_number) + '</strong></p><p>Délivrée le ' + readableDate(currentCertificate.issued_at) + '</p><div class="certificate-signature"><strong>FIED PRO SENEGAL</strong><small>Service de la certification</small></div></div><div class="portal-actions"><button class="portal-btn primary" data-action="print-certificate">Télécharger / Imprimer l\'attestation</button></div></section>';
    } else {
      certBlock = '<section class="portal-card"><h3>Modèle de votre attestation</h3><p>Voici un aperçu personnalisé avec le nom enregistré dans votre compte. Il ne constitue pas encore une attestation officielle : le numéro et la délivrance seront activés après réussite aux 10 évaluations et validation par l’administration.</p><div class="certificate-preview"><img src="assets/images/fied-pro-logo.svg" alt="FIED PRO SENEGAL"><div class="portal-kicker">APERÇU · NON DÉLIVRÉ</div><h2>Attestation de qualification</h2><p>FIED PRO SENEGAL présente ses compliments à</p><div class="cert-name">' + escapeHtml(app.full_name || activeProfile.full_name || "Nom du candidat") + '</div><p>pour sa participation au parcours de formation et d’évaluation des enquêteurs de terrain.</p><p>Numéro : <strong>Attribué après certification</strong></p><div class="certificate-signature"><strong>FIED PRO SENEGAL</strong><small>Service de la certification</small></div></div><span class="status-pill">Aperçu non officiel</span></section>';
    }
    root.innerHTML = portalHeader("ESPACE CANDIDAT","Bonjour " + (app.full_name || activeProfile.full_name || "candidat"),"Suivez votre dossier, vos cours, vos évaluations et votre attestation.") +
      '<div class="portal-stats"><div class="portal-stat"><small>État de candidature</small><strong style="font-size:16px">' + escapeHtml(formatStatus(app.status)) + '</strong></div><div class="portal-stat"><small>Paiement</small><strong style="font-size:16px">' + (app.payment_verified ? "Confirmé" : "En attente") + '</strong></div><div class="portal-stat"><small>Région</small><strong style="font-size:16px">' + escapeHtml(app.region) + '</strong></div><div class="portal-stat"><small>Attestation</small><strong style="font-size:16px">' + (currentCertificate ? "Disponible" : "À venir") + '</strong></div></div>' +
      paymentBlock +
      (approved ? await renderCourseCatalog() : '<section class="portal-card"><h3>Accès aux cours verrouillé</h3><p>Les 10 cours et leurs tests apparaîtront ici dès que l’administrateur aura vérifié le paiement et validé votre candidature.</p><span class="status-pill">Validation requise</span></section>') +
      certBlock;
    const paymentForm = $("paymentRefForm");
    if (paymentForm) paymentForm.addEventListener("submit", handlePaymentReference);
  }

  async function renderCourseCatalog() {
    const sb = getClient();
    const [coursesResult, attemptsResult] = await Promise.all([
      sb.from("fied_courses").select("id,title,summary,duration_minutes,position").eq("is_published",true).order("position"),
      sb.from("fied_test_attempts").select("test_id,score,passed,submitted_at").eq("user_id",activeUser.id).order("submitted_at",{ascending:false})
    ]);
    if (coursesResult.error) return '<section class="portal-card"><p class="portal-error">' + escapeHtml(coursesResult.error.message) + '</p></section>';
    currentCandidateCourses = coursesResult.data || [];
    const latestByTest = new Map();
    (attemptsResult.data || []).forEach(a => { if (!latestByTest.has(a.test_id)) latestByTest.set(a.test_id,a); });
    return '<section class="portal-card"><h3>Vos 10 cours de formation</h3><p>Chaque cours comprend des leçons détaillées, des supports téléchargeables et une évaluation. Le seuil de réussite par évaluation est de 70 %.</p><div class="course-grid">' +
      currentCandidateCourses.map((c,i) => '<article class="course-tile"><small>MODULE ' + String(c.position || i+1).padStart(2,"0") + ' · ' + Math.round(c.duration_minutes/60*10)/10 + ' H</small><h3>' + escapeHtml(c.title) + '</h3><p>' + escapeHtml(c.summary) + '</p><button class="portal-btn primary" data-course-open="' + c.id + '">Ouvrir le cours →</button></article>').join("") +
      '</div></section>';
  }

  async function handlePaymentReference(event) {
    event.preventDefault();
    const sb = getClient();
    const reference = String(new FormData(event.currentTarget).get("reference") || "").trim();
    const { error } = await sb.rpc("fied_submit_payment_reference",{p_reference:reference});
    showMessage($("paymentRefMessage"), error ? error.message : "Référence transmise. L'administrateur doit encore la vérifier.", !!error);
    if (!error) await renderCandidateDashboard();
  }

  async function openCourseDetail(courseId) {
    const sb = getClient();
    const root = $("portalContent");
    root.innerHTML = '<div class="portal-empty">Ouverture du cours…</div>';
    const [courseResult, materialResult, testResult] = await Promise.all([
      sb.from("fied_courses").select("*").eq("id",courseId).single(),
      sb.from("fied_course_materials").select("*").eq("course_id",courseId).order("created_at"),
      sb.from("fied_tests").select("id,title,instructions,pass_mark").eq("course_id",courseId).eq("is_published",true).maybeSingle()
    ]);
    if (courseResult.error) { root.innerHTML = '<div class="portal-empty">' + escapeHtml(courseResult.error.message) + '</div>'; return; }
    const course = courseResult.data;
    const lessons = Array.isArray(course.lessons) ? course.lessons : [];
    const materials = materialResult.data || [];
    const materialsWithLinks = await Promise.all(materials.map(async (m) => {
      if (m.external_url) return {...m,href:m.external_url};
      const { data } = await sb.storage.from(bucketName).createSignedUrl(m.storage_path,3600);
      return {...m,href:data?.signedUrl || "#"};
    }));
    const lessonHtml = lessons.map((lesson,i) => '<article class="lesson-panel"><small>LEÇON ' + (i+1) + '</small><h4>' + escapeHtml(lesson.title) + '</h4><p>' + escapeHtml(lesson.content) + '</p><p><strong>Exercice pratique :</strong> ' + escapeHtml(lesson.practice || "") + '</p><strong style="font-size:10px;color:#516258">À retenir</strong><ul>' + (lesson.checklist || []).map(item => '<li>' + escapeHtml(item) + '</li>').join("") + '</ul></article>').join("");
    const materialHtml = materialsWithLinks.length ? materialsWithLinks.map(m => '<p><a class="portal-btn" target="_blank" rel="noopener" href="' + escapeHtml(m.href) + '">Ouvrir le support : ' + escapeHtml(m.title) + ' ↗</a></p>').join("") : '<div class="portal-empty">Aucun support complémentaire n’a encore été déposé pour ce cours.</div>';
    root.innerHTML = '<button class="portal-btn" data-action="back-courses">← Retour aux cours</button><section class="portal-card"><div class="portal-kicker">FORMATION · ' + Math.round(course.duration_minutes/60*10)/10 + ' HEURES</div><h2 style="font:600 32px var(--serif);margin:8px 0;color:#173a30">' + escapeHtml(course.title) + '</h2><p>' + escapeHtml(course.summary) + '</p><h3>Objectifs pédagogiques</h3><ul>' + (course.objectives || []).map(o => '<li style="font-size:11px;color:#6d796f;margin:6px 0">' + escapeHtml(o) + '</li>').join("") + '</ul></section><section class="portal-card"><h3>Contenu détaillé du cours</h3>' + (lessonHtml || '<div class="portal-empty">Ce cours complémentaire ne contient pas encore de leçons structurées.</div>') + '</section><section class="portal-card"><h3>Supports de cours</h3>' + materialHtml + '</section>' +
      (testResult.data ? '<section class="portal-card"><h3>' + escapeHtml(testResult.data.title) + '</h3><p>' + escapeHtml(testResult.data.instructions) + ' Seuil de réussite : ' + testResult.data.pass_mark + ' %.</p><div id="quizMount" class="portal-empty">Chargement de l’évaluation…</div></section>' : '<section class="portal-card"><h3>Évaluation</h3><p>Aucune évaluation publiée pour le moment.</p></section>');
    if (testResult.data) await renderQuiz(testResult.data);
  }

  async function renderQuiz(test) {
    const sb = getClient();
    const mount = $("quizMount");
    const { data, error } = await sb.from("fied_test_questions").select("id,prompt,choices,position").eq("test_id",test.id).order("position");
    if (error) { mount.innerHTML = '<p class="portal-error">' + escapeHtml(error.message) + '</p>'; return; }
    if (!data?.length) { mount.innerHTML = '<div class="portal-empty">Les questions de cette évaluation ne sont pas encore ajoutées.</div>'; return; }
    mount.innerHTML = '<form id="quizForm" data-test-id="' + test.id + '">' + data.map((q,i) => '<fieldset class="quiz-question" data-question="' + q.id + '"><legend>' + (i+1) + '. ' + escapeHtml(q.prompt) + '</legend>' + (q.choices || []).map((choice,k) => '<label class="quiz-option"><input type="radio" name="q-' + q.id + '" value="' + k + '"> <span>' + escapeHtml(choice) + '</span></label>').join("") + '</fieldset>').join("") + '<button class="portal-btn primary" type="submit">Soumettre mes réponses</button><p class="portal-message" id="quizMessage" aria-live="polite"></p></form>';
    $("quizForm").addEventListener("submit", async (event) => {
      event.preventDefault();
      const fields = [...event.currentTarget.querySelectorAll(".quiz-question")];
      const answers = [];
      for (const field of fields) {
        const chosen = field.querySelector("input:checked");
        if (!chosen) { showMessage($("quizMessage"), "Répondez à toutes les questions avant de soumettre.", true); return; }
        answers.push({ question_id:field.dataset.question,selected_option:Number(chosen.value) });
      }
      showMessage($("quizMessage"), "Correction de votre évaluation…");
      const { data: result, error: submitError } = await sb.rpc("fied_submit_test",{p_test_id:test.id,p_answers:answers});
      if (submitError) { showMessage($("quizMessage"), submitError.message, true); return; }
      showMessage($("quizMessage"), "Résultat : " + result.score + " % (" + result.correct + "/" + result.total + "). " + (result.passed ? "Évaluation réussie." : "Seuil de réussite non atteint. Vous pouvez reprendre le test."));
    });
  }

  async function handlePortalAction(actionElement) {
    const sb = getClient();
    const action = actionElement.dataset.action;
    const id = actionElement.dataset.id;
    if (action === "logout") {
      await sb.auth.signOut();
      activeUser = null; activeProfile = null; closePortal(); openLogin();
      showMessage($("loginMessage"), "Vous êtes déconnecté.");
      return;
    }
    if (action === "confirm-payment") {
      const { error } = await sb.rpc("fied_admin_confirm_payment",{p_application_id:id});
      showMessage($("adminActionMessage"), error ? error.message : "Paiement confirmé.");
      if (!error) await renderAdminDashboard();
      return;
    }
    if (action === "approve-app" || action === "reject-app") {
      const decision = action === "approve-app" ? "approved" : "rejected";
      const { error } = await sb.rpc("fied_admin_review_application",{p_application_id:id,p_decision:decision,p_note:null});
      showMessage($("adminActionMessage"), error ? error.message : (decision === "approved" ? "Candidature validée. Accès aux cours activé." : "Candidature rejetée."));
      if (!error) await renderAdminDashboard();
      return;
    }
    if (action === "issue-cert") {
      const { data, error } = await sb.rpc("fied_admin_issue_certificate",{p_user_id:actionElement.dataset.user});
      showMessage($("adminActionMessage"), error ? error.message : "Attestation émise : " + data.certificate_number, !!error);
      if (!error) await renderAdminDashboard();
      return;
    }
    if (action === "delete-material") {
      if (!confirm("Supprimer ce support pédagogique ?")) return;
      const path = actionElement.dataset.path;
      if (path) {
        const { error: storageError } = await sb.storage.from(bucketName).remove([path]);
        if (storageError) { showMessage($("materialActionMessage"), storageError.message, true); return; }
      }
      const { error } = await sb.from("fied_course_materials").delete().eq("id",id);
      if (error) showMessage($("materialActionMessage"), error.message, true);
      else await loadAdminMaterials();
      return;
    }
    if (action === "back-courses") { await renderCandidateDashboard(); return; }
    if (action === "print-certificate") { printCertificate(currentCertificate); return; }
  }

  function printCertificate(cert) {
    if (!cert) return;
    const win = window.open("","_blank");
    if (!win) { alert("Autorisez les fenêtres contextuelles pour imprimer l'attestation."); return; }
    win.opener = null;
    const logo = new URL("assets/images/fied-pro-logo.svg",window.location.href).href;
    const fullName = escapeHtml(cert.full_name_snapshot);
    const certNo = escapeHtml(cert.certificate_number);
    const date = readableDate(cert.issued_at);
    const sig = escapeHtml(cert.signature_label || "FIED PRO SENEGAL — Service de la certification");
    const doc = '<!doctype html><html lang="fr"><head><meta charset="utf-8"><title>Attestation FIED PRO</title><style>body{margin:0;padding:35px;background:#f3f1e9;font-family:Georgia,serif;color:#192d24}.sheet{max-width:900px;margin:auto;background:#fff;border:10px double #c2a96b;padding:55px 65px;text-align:center;min-height:620px}.sheet img{width:250px;max-height:95px;object-fit:contain}.kicker{font:700 11px Arial;letter-spacing:4px;color:#0b6a55;margin-top:25px}.sheet h1{font-size:38px;font-weight:normal;margin:22px 0}.name{font-size:34px;font-weight:bold;border-bottom:1px solid #c2a96b;display:inline-block;padding:10px 35px;margin:20px}.text{font-size:17px;line-height:1.8}.meta{font:12px Arial;color:#66756b;margin-top:30px}.signature{margin:65px auto 0;padding-top:12px;border-top:1px solid #87958b;width:260px;color:#0b6a55;font-style:italic;font-size:22px}.signature small{display:block;font:10px Arial;letter-spacing:2px;color:#65746a;margin-top:6px}@media print{body{background:white;padding:0}.sheet{box-shadow:none;min-height:0;margin:0 auto}}</style></head><body><main class="sheet"><img src="' + logo + '" alt="Logo FIED PRO"><div class="kicker">ATTESTATION DE QUALIFICATION</div><h1>Certificat de réussite</h1><p class="text">FIED PRO SENEGAL atteste que</p><div class="name">' + fullName + '</div><p class="text">a suivi le parcours de formation et satisfait aux critères de réussite aux évaluations de qualification des enquêteurs de terrain.</p><p class="meta">Score moyen : ' + escapeHtml(cert.score_average) + ' % · Numéro : ' + certNo + '<br>Délivrée le ' + date + '</p><div class="signature">FIED PRO SENEGAL<small>SERVICE DE LA CERTIFICATION</small></div></main><script>window.onload=()=>window.print();<\/script></body></html>';
    win.document.open(); win.document.write(doc); win.document.close();
  }

  $("portalContent").addEventListener("click", async (event) => {
    const action = event.target.closest("[data-action]");
    const course = event.target.closest("[data-course-open]");
    if (action) { await handlePortalAction(action); return; }
    if (course) await openCourseDetail(course.dataset.courseOpen);
  });

  $("verifyForm").addEventListener("submit", async (event) => {
    event.preventDefault();
    const code = $("certificateCode").value.trim();
    if (!code) { showMessage($("verifyMessage"), "Veuillez saisir le numéro de l’attestation.", true); return; }
    const sb = getClient();
    if (!sb) { showMessage($("verifyMessage"), "Le registre sera disponible après configuration de la plateforme.", true); return; }
    const { data, error } = await sb.rpc("fied_verify_certificate",{p_certificate_number:code});
    if (error) { showMessage($("verifyMessage"), error.message, true); return; }
    if (!data?.valid) { showMessage($("verifyMessage"), "Aucune attestation valide ne correspond à ce numéro.", true); return; }
    showMessage($("verifyMessage"), "Attestation valide : " + data.full_name + " · délivrée le " + readableDate(data.issued_at) + " · " + data.signature_label);
  });
})();