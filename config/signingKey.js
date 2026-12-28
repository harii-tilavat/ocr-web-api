const fs = require('node:fs');

module.exports = function signingKey() {
    const keyPath = process.env.JWT_KEY_PATH;
    if (!keyPath) throw new Error('JWT_KEY_PATH must point to a private signing key file');
    const value = fs.readFileSync(keyPath, 'utf8');
    if (!value.trim()) throw new Error('The signing key file is empty');
    return value;
};
