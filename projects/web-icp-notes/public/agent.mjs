import{Actor,HttpAgent}from'https://esm.sh/@dfinity/agent@2.4.1';import{AuthClient}from'https://esm.sh/@dfinity/auth-client@2.4.1';import{Principal}from'https://esm.sh/@dfinity/principal@2.4.1';import{idlFactory}from'./idl.mjs';
let config,client;export async function connect(){config=await(await fetch('./canister-config.json')).json();client=await AuthClient.create();return actor()}
async function actor(){const agent=new HttpAgent({host:config.host,identity:client.getIdentity()});if(config.network==='local')await agent.fetchRootKey();return Actor.createActor(idlFactory,{agent,canisterId:config.backend})}
export async function signIn(){await new Promise((resolve,reject)=>client.login({identityProvider:'https://identity.ic0.app',onSuccess:resolve,onError:reject}));return actor()}
export function principal(){return client.getIdentity().getPrincipal().toText()}
export function parsePrincipal(text){return Principal.fromText(text)}
