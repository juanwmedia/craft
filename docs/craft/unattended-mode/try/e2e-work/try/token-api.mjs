import { createToken, revokeToken, isTokenRevoked } from '../../../../src/token.js';
const a = createToken('a@b.c');
const b = createToken('a@b.c');
console.log('before', isTokenRevoked(a));
revokeToken(a);
console.log('after', isTokenRevoked(a), 'by value only', isTokenRevoked({ value: a.value }), 'other token', isTokenRevoked(b));
