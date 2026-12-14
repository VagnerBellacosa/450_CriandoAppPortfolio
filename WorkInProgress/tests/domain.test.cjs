const test=require('node:test');const assert=require('node:assert/strict');const {filterSkills,validLink,levelLabel}=require('../src/domain.cjs');const p=require('../src/profile.cjs');
test('busca sem acentos',()=>assert.equal(filterSkills(p.skills,'agentes de ia').length,1));
test('categoria IBM Z',()=>assert.ok(filterSkills(p.skills,'','IBM Z').every(s=>s.category==='IBM Z')));
test('busca inexistente',()=>assert.deepEqual(filterSkills(p.skills,'xyzxyz'),[]));
test('combina filtros',()=>assert.equal(filterSkills(p.skills,'COBOL','Mobile').length,0));
test('links permitidos',()=>{assert.ok(validLink('https://example.org'));assert.ok(validLink('mailto:a@example.org'));assert.ok(!validLink('javascript:alert(1)'));assert.ok(!validLink(''));});
test('níveis válidos',()=>{assert.ok(p.skills.every(s=>s.level>=1&&s.level<=5));assert.equal(levelLabel(5),'Especialista');});
