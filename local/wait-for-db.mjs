// Waits for PostgreSQL to accept connections, so a database that is still starting does not fail the deploy.
import pg from "pg";

const connectionString = process.env.DATABASE_URL;
if (!connectionString) {
  console.error("DATABASE_URL is empty. Add a PostgreSQL service and set DATABASE_URL=${{Postgres.DATABASE_URL}} on this service.");
  process.exit(1);
}

const deadline = Date.now() + 90_000;
for (;;) {
  const client = new pg.Client({ connectionString, connectionTimeoutMillis: 5000 });
  try {
    await client.connect();
    await client.end();
    break;
  } catch (error) {
    if (Date.now() > deadline) {
      console.error(`Could not connect to PostgreSQL: ${error.message || error.code}`);
      process.exit(1);
    }
    console.log(`Waiting for PostgreSQL: ${error.message || error.code}`);
    await new Promise((resolve) => setTimeout(resolve, 3000));
  }
}
