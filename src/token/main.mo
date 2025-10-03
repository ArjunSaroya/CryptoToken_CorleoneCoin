import Principal "mo:base/Principal";
import HashMap "mo:base/HashMap";
import Debug "mo:base/Debug";

actor token {
    let owner: Principal = Principal.fromText("xj6vc-fsn7i-cadex-fupwa-m54rd-akpxk-iqt6p-ay57z-xuugm-ddq5l-yqe");
    let totalSupply: Nat = 1_000_000_000;
    let symbol: Text = "COR";

    private stable var balanceEntries: [(Principal, Nat)] = [];
    private var balances = HashMap.HashMap<Principal, Nat>(1, Principal.equal, Principal.hash);
    if(balances.size() < 1){
        balances.put(owner, totalSupply);
    };

    // Give all tokens to owner at start
    balances.put(owner, totalSupply);

    // ✅ Fixed balanceOf function
    public query func balanceOf(who: Principal): async Nat {
        switch (balances.get(who)) {
            case null { 0 };         // If no balance, return 0
            case (?result) { result }; // Otherwise return balance
        }
    };
    public query func getSymbol(): async Text {
        return symbol;
    };

    public shared(msg) func payOut() : async Text{
       // Debug.print(debug_show(msg.caller));
       if (balances.get(msg.caller) == null)
       {
       let amount = 10000;
        let result = await transfer(msg.caller, amount);
        return result;
       }
       else{
        return "Already claimed";
       }
    };
    public shared(msg) func transfer(to: Principal, amount: Nat): async Text{
       let fromBalance = await balanceOf(msg.caller);
       if(fromBalance > amount) {
        let newFromBalance: Nat = fromBalance - amount;
        balances.put(msg.caller, newFromBalance);

        let toBalance = await balanceOf(to);
        let newToBalance = toBalance + amount;
        balances.put(to, newToBalance);
        return "Success";
       }
       else{
        return "insufficent funds";
       } 
    }
    system func preupgrade(){
        balanceEntries := Iter.toArray(balances.entries());

    };

    system func postupgrade(){
        balances:= HashMap.fromIter<Principal, Nat>(balanceEntries.vals(), 1, Principal.equal, Principal.hash);
       
    };
};
