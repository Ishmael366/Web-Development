import HashMap "mo:base/HashMap";
import Principal "mo:base/Principal";
import Iter "mo:base/Iter";
import Array "mo:base/Array";
shared ({caller=creator}) actor class Token() {
 stable var treasury : Principal=creator;
 stable var entries : [(Principal,Nat)]=[(creator,1_000_000)];
 stable var claimed : [Principal]=[];
 var balances=HashMap.fromIter<Principal,Nat>(entries.vals(),10,Principal.equal,Principal.hash);
 func balance(p:Principal):Nat { switch(balances.get(p)){case(?n)n;case null 0} };
 public query func balanceOf(p:Principal):async Nat { balance(p) };
 public query func symbol():async Text { "PAPER" };
 public shared({caller}) func transfer(to:Principal,amount:Nat):async Bool {
  if(Principal.isAnonymous(caller) or Principal.isAnonymous(to) or amount==0 or Principal.equal(caller,to) or balance(caller) < amount){return false};
  balances.put(caller,balance(caller)-amount);balances.put(to,balance(to)+amount);true
 };
 public shared({caller}) func faucet():async Bool {
  if(Principal.isAnonymous(caller) or Principal.equal(caller,treasury) or balance(treasury) < 10){return false};
  for(p in claimed.vals()){if(Principal.equal(p,caller)){return false}};
  balances.put(treasury,balance(treasury)-10);balances.put(caller,balance(caller)+10);claimed:=Array.append(claimed,[caller]);true
 };
 system func preupgrade(){entries:=Iter.toArray(balances.entries())};
 system func postupgrade(){entries:=[]};
}
