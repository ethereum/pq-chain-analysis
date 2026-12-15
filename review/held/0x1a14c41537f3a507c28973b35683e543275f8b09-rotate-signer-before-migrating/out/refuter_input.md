# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sales721 purchases stop if the server key it trusts moves to real code

Contract: Sales721 0x1a14c41537f3a507c28973b35683e543275f8b09
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code)

Why this severity: Breaks only if the server key's account takes real code; the owner can replace the key first.

What happens: Sales721 sells NFTs in flash sales; each purchase needs a signature it recovers with ECDSA and compares with a stored server key. Here the key is unset and no sale exists yet; the owner can set the key. If the key's account takes real code, purchases stop; an EIP-7702 delegation keeps working.

What the team can do: Replace the server key with setServerAddress before moving that key's account to real code.

Evidence:
- [purchase](https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code) requires ecrecover of the signed hash to equal serverAddress.
- [setServerAddress](https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code) lets the owner replace the server key at any time.

# Sentences of What happens

- what-1: Sales721 sells NFTs in flash sales; each purchase needs a signature it recovers with ECDSA and compares with a stored server key.  (checks: ecdsa, salelookup)
- what-2: Here the key is unset and no sale exists yet; the owner can set the key.  (checks: unset, counter, setter, owner, ownerlive)
- what-3: If the key's account takes real code, purchases stop; an EIP-7702 delegation keeps working.  (checks: ecdsa)

# Other parts and their checks

- evidence-1: checks ecdsa
- evidence-2: checks setter, onlyowner
- justification: checks ecdsa, setter, onlyowner, owner, ownerlive
- action: checks setter, onlyowner, owner, ownerlive
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: purchase recovers the signature with ECDSA and compares it with the stored server key
    {"source": "0x1a14c41537f3a507c28973b35683e543275f8b09", "file": "contracts/Sales721.sol", "line": 414, "has": "require(ecrecover(hash, v, r, s) == serverAddress,\"verify server sign failed\") ;"}
    found: contracts/Sales721.sol lines 414-414: require(ecrecover(hash, v, r, s) == serverAddress,"verify server sign failed") ;
- [ok] salelookup: purchase buys from a flash sale
    {"source": "0x1a14c41537f3a507c28973b35683e543275f8b09", "file": "contracts/Sales721.sol", "lines": [419, 442], "has": "FlashSale memory flashSale = _getFlashSaleByID(_saleID);"}
    found: contracts/Sales721.sol lines 419-442: FlashSale memory flashSale = _getFlashSaleByID(_saleID); // check the validity require(_amount > 0, "amount should be > 
- [ok] setter: the owner replaces the stored server key
    {"source": "0x1a14c41537f3a507c28973b35683e543275f8b09", "file": "contracts/Sales721.sol", "lines": [403, 405], "has": "function setServerAddress(address targetAddress) public onlyOwner{"}
    found: contracts/Sales721.sol lines 403-405: function setServerAddress(address targetAddress) public onlyOwner{ serverAddress = targetAddress; }
- [ok] onlyowner: onlyOwner compares the caller with the owner, with no signature
    {"source": "0x1a14c41537f3a507c28973b35683e543275f8b09", "file": "contracts/Dependencies/Ownable.sol", "line": 43, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: contracts/Dependencies/Ownable.sol lines 43-43: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] unset: the server key is unset at the block
    {"call": "0x1a14c41537f3a507c28973b35683e543275f8b09", "fn": "serverAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] counter: no flash sale or auction has been created
    {"call": "0x1a14c41537f3a507c28973b35683e543275f8b09", "fn": "getCurrentSaleID()(uint256)", "is": "0"}
    found: 0
- [ok] owner: the owner is this account
    {"call": "0x1a14c41537f3a507c28973b35683e543275f8b09", "fn": "owner()(address)", "is": "0x81fc6f6e44a2313743bcaa060681d24597adbdfb"}
    found: 0x81fc6f6e44a2313743bcaa060681d24597adbdfb
- [ok] ownerlive: the owner account has sent 648 transactions and is live
    {"nonce": "0x81fc6f6e44a2313743bcaa060681d24597adbdfb", "min": 648}
    found: 648
