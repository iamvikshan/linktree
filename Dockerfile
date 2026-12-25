FROM oven/bun:1.4.5-slim@sha256:b780593f3e10918cbdaec3d5a08d52224b9198069a65eb47812085c2ec007643

WORKDIR /app

# Copy package files first for better layer caching
COPY package.json bun.lock* ./

RUN bun install --frozen-lockfile --production

# Copy source files
COPY src/ ./src/

# Set non-root user for security
USER bun

EXPOSE 3000

CMD ["bun", "run", "src/index.ts"]