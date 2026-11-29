import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { existsSync, readFileSync } from 'node:fs';
import { basename, dirname, resolve } from 'node:path';

const root = new URL('../', import.meta.url);
const read = (path) => readFileSync(new URL(path, root), 'utf8');
const readme = read('README.md');
const manifest = JSON.parse(read('.claude-plugin/plugin.json'));
const listed = execFileSync('bash', ['scripts/list-skills.sh'], {
  cwd: root,
  encoding: 'utf8',
}).trim().split('\n');

assert.ok(listed[0], 'The catalog is empty');
assert.deepEqual(
  manifest.skills.map((path) => path + '/SKILL.md').sort(),
  listed.map((path) => './' + path).sort(),
  'Plugin manifest and local installer must expose the same catalog',
);

const seen = new Set();
for (const path of listed) {
  const name = basename(dirname(path));
  const bucket = dirname(dirname(path));
  const match = /^---\n([\s\S]+?)\n---\n/.exec(read(path));
  assert.ok(match, path + ' requires frontmatter');
  const [, header] = match;
  assert.equal(/^name: (.+)$/m.exec(header)?.[1], name, path);
  assert.match(name, /^[a-z0-9]+(?:-[a-z0-9]+)*$/);
  assert.ok(!seen.has(name), 'Duplicate skill name ' + name);
  seen.add(name);
  assert.match(header, /^description: .+Use when .+$/m, path);
  assert.ok(readme.includes('](./' + path + ')'), 'Missing README entry for ' + name);
  assert.ok(read(bucket + '/README.md').includes('](./' + name + '/SKILL.md)'), 'Missing index entry for ' + name);
  if (bucket === 'skills/personal') {
    assert.match(header, /^disable-model-invocation: true$/m, path);
    assert.match(read(dirname(path) + '/agents/openai.yaml'), /^  allow_implicit_invocation: false$/m, path);
  }
}

for (const [, target] of readme.matchAll(/(?:\]\(|(?:href|src)=")([^ )"]+)/g)) {
  if (target.startsWith('#') || URL.canParse(target)) continue;
  assert.ok(existsSync(new URL(resolve('/', target).slice(1), root)), 'Missing README target ' + target);
}

console.log(seen.size + ' unique skills. Manifest, indexes and README assets agree.');
