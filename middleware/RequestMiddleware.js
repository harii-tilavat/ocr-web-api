const { BaseException, AuthException } = require("../exceptions");
const jwt = require('jsonwebtoken');
const signingKey = require('../config/signingKey');

module.exports = async (req, res, next) => {
    try {
        if (req.originalUrl.includes('/login') || req.originalUrl.includes('/register') || req.originalUrl.includes('/download')) {
            return next();
        }
        if (!req.headers.authorization) {
            throw new AuthException();
        }
        const token = req.headers.authorization;
        const jwtSecret = signingKey();
        jwt.verify(token, jwtSecret, (err, decoded) => {
            if (err) {
                return next(err);
            }
            next();
        });

    } catch (error) {
        next(error);
    }

}