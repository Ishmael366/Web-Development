import pg from'pg';import{readFile}from'node:fs/promises';import{createApp}from'./app.mjs';
if(!process.env.DATABASE_URL)throw new Error('Set DATABASE_URL to your PostgreSQL database connection string.');
const pool=new pg.Pool({connectionString:process.env.DATABASE_URL});await pool.query(await readFile(new URL('./schema.sql',import.meta.url),'utf8'));const server=createApp(pool).listen(Number(process.env.PORT||3000),'127.0.0.1',()=>console.log('Open http://127.0.0.1:3000'));async function stop(){server.close(async()=>{await pool.end()})}process.on('SIGINT',stop);process.on('SIGTERM',stop);
