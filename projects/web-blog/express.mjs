// Optional course-framework adapter. The dependency-free server remains available.
import express from 'express';
import {createHandler} from './app.mjs';
const app=express();app.disable('x-powered-by');
const handler=await createHandler({file:new URL('./data/items.json',import.meta.url)});
app.use((req,res,next)=>Promise.resolve(handler(req,res)).catch(next));
app.listen(Number(process.env.PORT||3000),'127.0.0.1',()=>console.log('Open http://127.0.0.1:3000'));
