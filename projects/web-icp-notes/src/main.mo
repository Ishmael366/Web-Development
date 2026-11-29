import Array "mo:base/Array";
import Principal "mo:base/Principal";
import Text "mo:base/Text";
actor Notes {
 type Note = { id : Nat; owner : Principal; title : Text; body : Text };
 stable var notes : [Note] = [];
 stable var next : Nat = 0;
 public shared ({caller}) func createNote(title : Text, body : Text) : async ?Nat {
  if (Principal.isAnonymous(caller) or Text.size(title) == 0 or Text.size(title) > 120 or Text.size(body) == 0 or Text.size(body) > 10000) { return null };
  let id = next; next += 1; notes := Array.append(notes, [{id=id;owner=caller;title=title;body=body}]); ?id
 };
 public shared query ({caller}) func readNotes() : async [Note] { Array.filter<Note>(notes, func(n) { Principal.equal(n.owner,caller) }) };
 public shared ({caller}) func updateNote(id : Nat, title : Text, body : Text) : async Bool {
  if (Text.size(title)==0 or Text.size(title) > 120 or Text.size(body)==0 or Text.size(body) > 10000) { return false };
  var found=false;notes := Array.map<Note,Note>(notes,func(n) { if(n.id==id and Principal.equal(n.owner,caller)) { found:=true;{id=n.id;owner=n.owner;title=title;body=body} } else { n } });found
 };
 public shared ({caller}) func deleteNote(id : Nat) : async Bool {
  let before=notes.size();notes:=Array.filter<Note>(notes,func(n){not(n.id==id and Principal.equal(n.owner,caller))});notes.size() < before
 };
}
