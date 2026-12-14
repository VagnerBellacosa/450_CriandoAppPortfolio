const normalize = s => String(s).normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().trim();
function filterSkills(skills, query='', category='Todas') {return skills.filter(s=>(category==='Todas'||s.category===category)&&normalize(s.name+' '+s.category).includes(normalize(query)));}
function validLink(url) {return typeof url==='string' && /^(https:\/\/[^\s]+|mailto:[^\s@]+@[^\s@]+)$/.test(url);}
function levelLabel(level){return ['','Iniciante','Em evolução','Intermediário','Avançado','Especialista'][level] || 'Não avaliado';}
module.exports={filterSkills,validLink,levelLabel};
