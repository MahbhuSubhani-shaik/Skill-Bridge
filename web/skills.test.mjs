import test from 'node:test';
import assert from 'node:assert/strict';
import { filterSkills, starterSkills } from './skills.mjs';

test('filters skills by category', () => {
  const result = filterSkills(starterSkills, { category: 'Technology' });
  assert.equal(result.length, 2);
  assert.ok(result.every((skill) => skill.category === 'Technology'));
});

test('searches titles, descriptions, teachers, and categories without case sensitivity', () => {
  assert.equal(filterSkills(starterSkills, { query: 'MAYA' }).length, 1);
  assert.equal(filterSkills(starterSkills, { query: 'breathing' }).length, 1);
  assert.equal(filterSkills(starterSkills, { query: 'language' }).length, 1);
});

test('combines search and category filters and ignores surrounding spaces', () => {
  assert.equal(filterSkills(starterSkills, { query: '  website  ', category: 'Technology' }).length, 1);
  assert.equal(filterSkills(starterSkills, { query: 'website', category: 'Creative' }).length, 0);
});
