const { createProxyMiddleware } = require('http-proxy-middleware');

module.exports = {
  inventory: createProxyMiddleware({
    target: 'http://localhost:8081',
    changeOrigin: true
  }),
  billing: createProxyMiddleware({
    target: 'http://localhost:8082',
    changeOrigin: true
  })
};
