import Time "mo:base/Time";
import Float "mo:base/Float";
actor Bank {
 stable var balance : Float = 300.0;
 stable var last : Int = Time.now();
 public query func readBalance() : async Float { balance };
 public func topUp(amount : Float) : async Bool { if (amount > 0.0 and amount <= 1_000_000_000.0) { balance += amount; true } else { false } };
 public func withdraw(amount : Float) : async Bool { if (amount > 0.0 and amount <= balance) { balance -= amount; true } else { false } };
 public func compound() : async Float {
  let now = Time.now();
  if (now > last) { let years = Float.fromInt(now - last) / 1_000_000_000.0 / (365.0 * 86400.0); balance *= Float.pow(1.05, years) };
  last := now; balance
 };
}
