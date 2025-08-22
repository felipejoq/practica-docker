FROM node:22-alpine

ENV NODE_ENV=production
ENV PORT=3000

# usuario no-root (opcional pero recomendado)
RUN addgroup -S app && adduser -S app -G app
WORKDIR /usr/src/app

COPY package*.json ./
RUN if [ -f package-lock.json ]; then npm ci --omit=dev; else npm install --omit=dev; fi

COPY . .
RUN chown -R app:app /usr/src/app
USER app

EXPOSE 3000
CMD ["node", "index.js"]
