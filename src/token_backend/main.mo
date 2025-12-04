import Principal "mo:base/Principal";
import Nat "mo:base/Nat";
import Text "mo:base/Text";
import HashMap "mo:base/HashMap";
import TrieMap "mo:base/TrieMap";
import Trie "mo:base/Trie";
import Iter "mo:base/Iter";

persistent actor Token {
  var owner : Principal = Principal.fromText("k75jk-hqpyo-qlgpx-4yxbf-3oinm-66vwf-spgwp-w74ky-6ykwg-up7vg-uqe");
  var totalSupply : Nat = 1000000000;
  var symbol : Text = "SLK";

  transient var balances = HashMap.HashMap<Principal, Nat>(1, Principal.equal, Principal.hash);
  var savedBalances : [(Principal, Nat)] = []; // implicitly stable

  // Initialize owner balance only on first deployment
  if (savedBalances.size() == 0) {
    balances.put(owner, totalSupply);
  };

  system func preupgrade() {
    savedBalances := Iter.toArray(balances.entries());
  };

  system func postupgrade() {
    balances := HashMap.fromIter<Principal, Nat>(savedBalances.vals(), 1, Principal.equal, Principal.hash);
    savedBalances := [];
  };

  public query func balanceOf(who : Principal) : async Nat {
    let balance : Nat = switch (balances.get(who)) {
      case null 0;
      case (?result) result;
    };
    return balance;
  };
};
