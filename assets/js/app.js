document.getElementById('year').textContent=new Date().getFullYear();
const modal=document.getElementById('loginModal');
const openModal=()=>{modal.classList.add('open');modal.setAttribute('aria-hidden','false');};
const closeModal=()=>{modal.classList.remove('open');modal.setAttribute('aria-hidden','true');};
document.getElementById('openLogin').addEventListener('click',openModal);
document.getElementById('openLoginIcon').addEventListener('click',openModal);
document.getElementById('closeLogin').addEventListener('click',closeModal);
modal.addEventListener('click',e=>{if(e.target===modal)closeModal();});
document.addEventListener('keydown',e=>{if(e.key==='Escape')closeModal();});
let selectedRole='candidate';
document.querySelectorAll('.role-tab').forEach(tab=>tab.addEventListener('click',()=>{
 document.querySelectorAll('.role-tab').forEach(t=>t.classList.remove('active'));
 tab.classList.add('active');selectedRole=tab.dataset.role;
 document.getElementById('loginIdLabel').textContent=selectedRole==='admin'?'Identifiant administrateur':'Adresse e-mail';
 document.getElementById('loginId').placeholder=selectedRole==='admin'?'Votre identifiant administrateur':'votre@email.com';
 document.getElementById('loginMessage').textContent='La connexion sécurisée sera activée après configuration de Supabase.';
}));
document.getElementById('loginForm').addEventListener('submit',e=>{
 e.preventDefault();
 document.getElementById('loginMessage').textContent='La connexion réelle n’est pas encore activée. N’utilisez pas encore vos identifiants habituels sur cette maquette.';
});
document.getElementById('applicationForm').addEventListener('submit',e=>{
 e.preventDefault();
 document.getElementById('formMessage').textContent='Merci. Le formulaire sera connecté à votre espace candidat lors de la mise en service. Aucune donnée n’a été enregistrée pour le moment.';
});
document.getElementById('verifyForm').addEventListener('submit',e=>{
 e.preventDefault();
 const code=document.getElementById('certificateCode').value.trim();
 document.getElementById('verifyMessage').textContent=code?'Le registre de vérification sera disponible après activation de la base de données.':'Veuillez saisir le numéro de l’attestation.';
});
document.getElementById('wavePay').addEventListener('click',()=>{});
