import {createServer} from 'node:http';
import {fileURLToPath} from 'node:url';
import {resolve} from 'node:path';
import {createHandler} from './app.mjs';
export async function start({port=0,host='127.0.0.1',file=null}={}){const handler=await createHandler({file});const server=createServer((req,res)=>{Promise.resolve(handler(req,res)).catch(()=>{if(!res.headersSent)res.writeHead(500);res.end('Server error')})});await new Promise((ok,no)=>{server.once('error',no);server.listen(port,host,ok)});return server}
if(globalThis.process?.argv[1]&&resolve(process.argv[1])===fileURLToPath(import.meta.url)){const server=await start({port:Number(process.env.PORT||3000),file:new URL('./data/items.json',import.meta.url)});console.log(`Open http://127.0.0.1:${server.address().port}`)}
