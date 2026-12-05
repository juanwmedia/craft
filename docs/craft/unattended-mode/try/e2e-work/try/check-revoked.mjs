import { isTokenRevoked } from '../../../../src/token.js';
console.log('revoked in this process', isTokenRevoked({ value: process.argv[2] }));
