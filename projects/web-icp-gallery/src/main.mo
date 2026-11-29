import Array "mo:base/Array";
import Principal "mo:base/Principal";
import HashMap "mo:base/HashMap";
import Iter "mo:base/Iter";
import Blob "mo:base/Blob";
import Text "mo:base/Text";
actor Market {
 type Item={id:Nat;owner:Principal;title:Text;mime:Text;data:Blob;price:?Nat};
 type Meta={id:Nat;owner:Principal;title:Text;mime:Text;price:?Nat};
 stable var items:[Item]=[];stable var next:Nat=0;stable var claims:[Principal]=[];stable var entries:[(Principal,Nat)]=[];
 var balances=HashMap.fromIter<Principal,Nat>(entries.vals(),10,Principal.equal,Principal.hash);
 func balance(p:Principal):Nat {switch(balances.get(p)){case(?n)n;case null 0}};
 public query func balanceOf(p:Principal):async Nat {balance(p)};
 public shared({caller}) func faucet():async Bool {
  if(Principal.isAnonymous(caller)){return false};for(p in claims.vals()){if(Principal.equal(p,caller)){return false}};claims:=Array.append(claims,[caller]);balances.put(caller,balance(caller)+1000);true
 };
 public shared({caller}) func mint(title:Text,mime:Text,data:Blob):async ?Nat {
  if(Principal.isAnonymous(caller) or Text.size(title)==0 or Text.size(title) > 100 or data.size()==0 or data.size() > 500000 or items.size() >= 1000 or not(mime=="image/png" or mime=="image/jpeg" or mime=="image/webp")){return null};
  let id=next;next+=1;items:=Array.append(items,[{id=id;owner=caller;title=title;mime=mime;data=data;price=null}]);?id
 };
 public query func gallery():async [Meta] {Array.map<Item,Meta>(items,func(n){{id=n.id;owner=n.owner;title=n.title;mime=n.mime;price=n.price}})};
 public query func image(id:Nat):async ?Blob {switch(Array.find<Item>(items,func(n){n.id==id})){case(?n)?n.data;case null null}};
 public shared({caller}) func listForSale(id:Nat,price:Nat):async Bool {
  if(price==0){return false};var changed=false;items:=Array.map<Item,Item>(items,func(n){if(n.id==id and Principal.equal(n.owner,caller)){changed:=true;{id=n.id;owner=n.owner;title=n.title;mime=n.mime;data=n.data;price=?price}}else{n}});changed
 };
 public shared({caller}) func unlist(id:Nat):async Bool {var changed=false;items:=Array.map<Item,Item>(items,func(n){if(n.id==id and Principal.equal(n.owner,caller)){changed:=true;{id=n.id;owner=n.owner;title=n.title;mime=n.mime;data=n.data;price=null}}else{n}});changed};
 public shared({caller}) func buy(id:Nat):async Bool {
  if(Principal.isAnonymous(caller)){return false};let item=Array.find<Item>(items,func(n){n.id==id});switch(item){case null false;case(?n){switch(n.price){case null false;case(?price){if(Principal.equal(caller,n.owner) or balance(caller) < price){return false};balances.put(caller,balance(caller)-price);balances.put(n.owner,balance(n.owner)+price);items:=Array.map<Item,Item>(items,func(x){if(x.id==id){{id=x.id;owner=caller;title=x.title;mime=x.mime;data=x.data;price=null}}else{x}});true}}}}
 };
 system func preupgrade(){entries:=Iter.toArray(balances.entries())};system func postupgrade(){entries:=[]};
}
