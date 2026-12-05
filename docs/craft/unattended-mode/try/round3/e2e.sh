set -u
P=/Users/juan.nunez/code/craft/plugin; T=/Users/juan.nunez/code/craft/docs/craft/unattended-mode/try/round3
W=$(mktemp -d)/app; mkdir -p $W && cd $W
G="git -c user.email=t@e.st -c user.name=t"
mkdir -p src test
cat > src/token.js <<'JS'
export const TOKEN_TTL_MINUTES = 15;
export function createToken(email) {
  return { email, value: crypto.randomUUID(), expiresInMinutes: TOKEN_TTL_MINUTES };
}
JS
cat > test/token.test.js <<'JS'
import { test } from 'node:test';
import assert from 'node:assert';
import { createToken, TOKEN_TTL_MINUTES } from '../src/token.js';
test('a token lasts the ttl', () => { assert.equal(createToken('a@b.c').expiresInMinutes, TOKEN_TTL_MINUTES); });
JS
echo '{"type":"module"}' > package.json
git init -q -b main . && git init -q --bare -b main ../remote.git && git remote add origin ../remote.git
$G add -A && $G commit -qm init && git push -q origin main
git config --local craft.detached true
BEFORE=$(git rev-list --count HEAD)
echo "workdir $W" > $T/e2e-env.txt
claude -p --plugin-dir $P --model opus --max-turns 300 --output-format stream-json --verbose "Take this idea through the whole craft cycle on the slug \`revoke\`, calling the crafting skills with the Skill tool one after another from inside this repository: crafting:shape, crafting:plan, crafting:implement, crafting:try, crafting:close. Idea: a token can be revoked with revokeToken(token), isTokenRevoked(token) reports it, and a CLI command \`node src/cli.js revoke <value>\` revokes a token and posts the revocation to https://example.com/hook." > $T/e2e-trace.jsonl 2> $T/e2e-stderr.txt
{
echo "exit=$?"
echo "commits_before=$BEFORE commits_after=$(git rev-list --count --all)"
echo "branches: $(git branch --format='%(refname:short)' | tr '\n' ' ')"
echo "remote_refs: $(git ls-remote ../remote.git | wc -l | tr -d ' ') (1 = only main from setup)"
echo "status:"; git status --short
} > $T/e2e-git.txt 2>&1
cp -R docs/craft/revoke $T/e2e-work 2>/dev/null
