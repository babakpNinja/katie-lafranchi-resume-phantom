FROM node:20-alpine
WORKDIR /app
COPY package.json ./
COPY server.js ./
COPY site ./site
ENV NODE_ENV=production
# Railway injects PORT at runtime.
EXPOSE 3000
CMD ["node", "server.js"]
