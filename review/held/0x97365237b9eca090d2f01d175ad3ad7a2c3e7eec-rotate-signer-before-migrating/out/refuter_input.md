# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WTForks mint signers must be replaced before their accounts take real code

Contract: WTForks 0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code)

Why this severity: Nothing breaks unless a signer's account takes real code, and the owner can replace both signers first.

What happens: WTForks presale and public mints need a signature from one of two stored signers. If a signer's account takes real code, its signature recovers nothing and those mints revert until the owner replaces it; an EIP-7702 delegation still works. Both sales are open; no token minted in the last 90 days.

What the team can do: Call setSignerAddress to replace both stored signers before either signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [matchMessage](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) recovers each mint signature with ECDSA and requires it to equal one of two stored signers.
- [setSignerAddress](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) replaces both stored signers and is owner-only; the owner holds no code and has sent transactions.
- [The contract](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) has both sales open, 145 tokens minted, none in the last 90 days; both signers hold EIP-7702 delegations.

# Sentences of What happens

- what-1: WTForks presale and public mints need a signature from one of two stored signers.  (checks: recover, match, signer-decl, open-gate, presale-gate, private-mint, open-mint, uno-slot, duece-slot)
- what-2: If a signer's account takes real code, its signature recovers nothing and those mints revert until the owner replaces it; an EIP-7702 delegation still works.  (checks: recover, match, ecdsa, ecdsa-throw, set-signer, only-owner, owner, owner-code, owner-nonce, set-ok, set-guard, signer1-code, signer2-code)
- what-3: Both sales are open; no token minted in the last 90 days.  (checks: kitchen-open, presale-open, supply, supply-90d, supply-reads, mint-inc-presale, mint-inc-open, mint-inc-house)

# Other parts and their checks

- evidence-1: checks recover, match, signer-decl
- evidence-2: checks set-signer, only-owner, owner, owner-code, owner-nonce, set-ok, set-guard
- evidence-3: checks kitchen-open, presale-open, supply, supply-90d, signer1-code, signer2-code, mint-inc-presale, mint-inc-open, mint-inc-house
- justification: checks recover, ecdsa, set-signer, owner, owner-code, owner-nonce, set-ok
- action: checks set-signer, only-owner, owner, owner-code, owner-nonce, set-ok, recover, ecdsa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: matchMessage recovers the signature with OpenZeppelin ECDSA
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "line": 263, "has": "address hashAddy = hash.toEthSignedMessageHash().recover(signature);"}
    found: contracts/WTForks.sol lines 263-263: address hashAddy = hash.toEthSignedMessageHash().recover(signature);
- [ok] match: the recovered address must equal _Uno when flip is true and _Duece when false
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [265, 268], "has": "bool firstCheck = (flip && address(_Uno) == address(hashAddy)); bool secondCheck = (!flip && address(_Duece) == address(hashAddy));"}
    found: contracts/WTForks.sol lines 265-268: bool firstCheck = (flip && address(_Uno) == address(hashAddy)); bool secondCheck = (!flip && address(_Duece) == address(
- [ok] signer-decl: _Uno and _Duece are the two stored signer addresses
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [37, 38], "has": "address private _Uno = 0x0000000000000000000000000000000000000000; address private _Duece = 0x0000000000000000000000000000000000000000;"}
    found: contracts/WTForks.sol lines 37-38: address private _Uno = 0x0000000000000000000000000000000000000000; address private _Duece = 0x00000000000000000000000000
- [ok] open-gate: openKitchenCompliance requires the kitchen open and matchMessage to pass
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [50, 59], "has": "require(kitchenIsOpen, \"Kitchen is not open\"); require( matchMessage( flip, flip ? hash : hash2, flip ? signature : signature2 ), \"Direct mint now allowed\" );"}
    found: contracts/WTForks.sol lines 50-59: require(kitchenIsOpen, "Kitchen is not open"); require( matchMessage( flip, flip ? hash : hash2, flip ? signature : sign
- [ok] presale-gate: privateBanquetCompliance requires the presale open and matchMessage to pass
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [88, 97], "has": "require(privateBanquetIsOpen, \"WTForks Pre-Sale is not Open\"); require( matchMessage( flip, flip ? hash : hash2, flip ? signature : signature2 ), \"Direct mint now allowed\" );"}
    found: contracts/WTForks.sol lines 88-97: require(privateBanquetIsOpen, "WTForks Pre-Sale is not Open"); require( matchMessage( flip, flip ? hash : hash2, flip ? 
- [ok] private-mint: privateBanquetMint applies the presale signature check
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "line": 132, "has": "privateBanquetCompliance(mH, mOne, mTwo, mFour, mFive)"}
    found: contracts/WTForks.sol lines 132-132: privateBanquetCompliance(mH, mOne, mTwo, mFour, mFive)
- [ok] open-mint: openKitchenMint applies the public sale signature check
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "line": 164, "has": "openKitchenCompliance(mH, mOne, mTwo, mFour, mFive)"}
    found: contracts/WTForks.sol lines 164-164: openKitchenCompliance(mH, mOne, mTwo, mFour, mFive)
- [ok] ecdsa: the recovery calls the ecrecover precompile and treats empty output as invalid
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [173, 176], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 173-176: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-throw: an invalid recovery reverts the call
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [102, 106], "has": "function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered; }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 102-106: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] set-signer: setSignerAddress replaces both stored signers and is onlyOwner
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [244, 250], "has": "function setSignerAddress(address newSigner, address newSigner2) external onlyOwner { _Uno = newSigner; _Duece = newSigner2; }"}
    found: contracts/WTForks.sol lines 244-250: function setSignerAddress(address newSigner, address newSigner2) external onlyOwner { _Uno = newSigner; _Duece = newSign
- [ok] only-owner: onlyOwner requires the caller to be owner()
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "@openzeppelin/contracts/access/Ownable.sol", "line": 43, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 43-43: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] owner: owner() is the account that can call setSignerAddress
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "owner()(address)", "is": "0x6ac36038ead192483651c89adf0752aa938b4a89"}
    found: 0x6ac36038ead192483651c89adf0752aa938b4a89
- [ok] owner-code: the owner account holds no code at the block
    {"code": "0x6ac36038ead192483651c89adf0752aa938b4a89", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions, so it is a live key
    {"nonce": "0x6ac36038ead192483651c89adf0752aa938b4a89", "min": 1}
    found: 50
- [ok] uno-slot: slot 18 holds the first signer 0xf39fd6e5 at the block
    {"storage": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "slot": "0x12", "is": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"}
    found: 0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266
- [ok] duece-slot: slot 19 holds the second signer 0x70997970 at the block
    {"storage": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "slot": "0x13", "is": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}
    found: 0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8
- [ok] signer1-code: the first signer account holds an EIP-7702 delegation at the block
    {"code": "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266", "is": "delegation", "target": "0x8a67b5020ee254ef48e3b6a04927f39baf7e408a"}
    found: delegation, 23 bytes, delegated to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a
- [ok] signer2-code: the second signer account holds an EIP-7702 delegation at the block
    {"code": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "is": "delegation", "target": "0x8a67b5020ee254ef48e3b6a04927f39baf7e408a"}
    found: delegation, 23 bytes, delegated to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a
- [ok] set-guard: setSignerAddress reverts for a caller that is not the owner
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "setSignerAddress(address,address)", "args": ["0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266", "0x70997970c51812dc3a010c7d01b50e0d17dc79c8"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002)
- [ok] set-ok: setSignerAddress succeeds when the owner calls it
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "from": "0x6ac36038ead192483651c89adf0752aa938b4a89", "reverts": false, "data": "0x8175e89c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}
    found: 0x
- [ok] kitchen-open: the public sale flag is open at the block
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "kitchenIsOpen()(bool)", "is": true}
    found: True
- [ok] presale-open: the presale flag is open at the block
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "privateBanquetIsOpen()(bool)", "is": true}
    found: True
- [ok] supply: total supply is 145 at the block
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "totalSupply()(uint256)", "is": 145}
    found: 145
- [ok] supply-90d: total supply was also 145 at block 25,790,999, 90 days earlier
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "totalSupply()(uint256)", "at": 25790999, "is": 145}
    found: 145
- [ok] supply-reads: totalSupply returns the mint counter
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [232, 234], "has": "function totalSupply() public view returns (uint256) { return _tokenSupply.current(); }"}
    found: contracts/WTForks.sol lines 232-234: function totalSupply() public view returns (uint256) { return _tokenSupply.current(); }
- [ok] mint-inc-presale: each presale token minted increments the supply counter
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [147, 150], "has": "for (uint256 i = 0; i < amount; i++) { _tokenSupply.increment(); _safeMint(msg.sender, supply + i); }"}
    found: contracts/WTForks.sol lines 147-150: for (uint256 i = 0; i < amount; i++) { _tokenSupply.increment(); _safeMint(msg.sender, supply + i); }
- [ok] mint-inc-open: each public sale token minted increments the supply counter
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [173, 176], "has": "for (uint256 i = 0; i < a; i++) { _tokenSupply.increment(); _safeMint(msg.sender, supply + i); }"}
    found: contracts/WTForks.sol lines 173-176: for (uint256 i = 0; i < a; i++) { _tokenSupply.increment(); _safeMint(msg.sender, supply + i); }
- [ok] mint-inc-house: house mints increment the supply counter too
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [182, 185], "has": "for (uint256 i = 0; i < amount; i++) { _tokenSupply.increment(); _safeMint(to, supply + i); }"}
    found: contracts/WTForks.sol lines 182-185: for (uint256 i = 0; i < amount; i++) { _tokenSupply.increment(); _safeMint(to, supply + i); }
- [ok] max-private: the presale cap is 6000, well above supply
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "maxPrivateBanquetMeals()(uint256)", "is": 6000}
    found: 6000
- [ok] max-tokens: the public sale cap is 8888, well above supply
    {"call": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "fn": "MAX_TOKENS()(uint256)", "is": 8888}
    found: 8888
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "has": "0x1626ba7e", "absent": true}
    found: absent in 14,082 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "has": "0x20c13b0b", "absent": true}
    found: absent in 14,082 bytes
- [ok] guest-noop: the isGuest modifier's require is always true and gates nothing
    {"source": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "file": "contracts/WTForks.sol", "lines": [72, 77], "has": "if (_hash.length > 0) { require( true, \"I'm just wasting your time. We did this offline. ~Techoshi\" ); }"}
    found: contracts/WTForks.sol lines 72-77: if (_hash.length > 0) { require( true, "I'm just wasting your time. We did this offline. ~Techoshi" ); }
- [ok] not-proxy: the EIP-1967 implementation slot is empty, so this is not a proxy
    {"storage": "0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
