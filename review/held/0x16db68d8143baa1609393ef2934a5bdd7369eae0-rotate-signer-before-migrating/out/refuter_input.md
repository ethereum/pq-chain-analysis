# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant FundRequestContract stops paying claims if its signer takes real code

Contract: FundRequestContract 0x16db68d8143baa1609393ef2934a5bdd7369eae0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code)

Why this severity: Claims stop if the signer moves to real code; the owner can set a new signer first. No signer is set today.

What happens: FundRequestContract pays a funded request's tokens to a solver when one stored claim signer signs the claim with ECDSA. It is dormant: no signer is set, it holds no FND or ETH, and its repositories do not list it as a caller. A signer whose account later takes real code stops counting.

What the team can do: Replace the claim signer with setClaimSignerAddress before its account moves to real code, if claims are restarted.

Evidence:
- [validClaim](https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code) recovers the claim signature with ecrecover and compares it with the stored claimSignerAddress.
- [setClaimSignerAddress](https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code) lets the owner, an account without real code that has sent 530 transactions, replace the signer.

# Sentences of What happens

- what-1: FundRequestContract pays a funded request's tokens to a solver when one stored claim signer signs the claim with ECDSA.  (checks: ecdsa, compare, pay)
- what-2: It is dormant: no signer is set, it holds no FND or ETH, and its repositories do not list it as a caller.  (checks: signer, fnd, eth, callers-fund, callers-claim)
- what-3: A signer whose account later takes real code stops counting.  (checks: ecdsa, compare)

# Other parts and their checks

- evidence-1: checks ecdsa, compare
- evidence-2: checks rotate, owner, ownercode, ownernonce
- justification: checks ecdsa, compare, rotate, owner, signer
- action: checks rotate, owner, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the claim signature is recovered with ecrecover
    {"source": "0x16db68d8143baa1609393ef2934a5bdd7369eae0", "file": "FundRequestContract.sol", "line": 1736, "has": "address signerAddress = ecrecover(h, v, r, s);"}
    found: FundRequestContract.sol lines 1736-1736: address signerAddress = ecrecover(h, v, r, s);
- [ok] compare: the recovered address must equal the stored claim signer
    {"source": "0x16db68d8143baa1609393ef2934a5bdd7369eae0", "file": "FundRequestContract.sol", "line": 1737, "has": "return claimSignerAddress == signerAddress;"}
    found: FundRequestContract.sol lines 1737-1737: return claimSignerAddress == signerAddress;
- [ok] pay: a valid claim transfers the request's token balance to the solver
    {"source": "0x16db68d8143baa1609393ef2934a5bdd7369eae0", "file": "FundRequestContract.sol", "lines": [1725, 1728], "has": "require(token.transfer(solverAddress, requestBalance));"}
    found: FundRequestContract.sol lines 1725-1728: function claim(bytes32 platform, string platformId, string solver, address solverAddress, bytes32 r, bytes32 s, uint8 v)
- [ok] rotate: setClaimSignerAddress, onlyOwner, replaces the claim signer
    {"source": "0x16db68d8143baa1609393ef2934a5bdd7369eae0", "file": "FundRequestContract.sol", "lines": [1765, 1766], "has": "claimSignerAddress = _claimSignerAddress;"}
    found: FundRequestContract.sol lines 1765-1766: function setClaimSignerAddress(address _claimSignerAddress) addressNotNull(_claimSignerAddress) public onlyOwner { claim
- [ok] owner: the owner who can set the signer
    {"call": "0x16db68d8143baa1609393ef2934a5bdd7369eae0", "fn": "owner()(address)", "is": "0x0020d8f4052358ee01ef8d4164e5c97c95744235"}
    found: 0x0020d8f4052358ee01ef8d4164e5c97c95744235
- [ok] ownercode: the owner is an account without code
    {"code": "0x0020d8f4052358ee01ef8d4164e5c97c95744235", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 530 transactions
    {"nonce": "0x0020d8f4052358ee01ef8d4164e5c97c95744235", "is": 530}
    found: 530
- [ok] signer: no claim signer is set at the block
    {"call": "0x16db68d8143baa1609393ef2934a5bdd7369eae0", "fn": "claimSignerAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] fnd: the contract holds no FND tokens
    {"call": "0x4df47b4969b2911c966506e3592c41389493953b", "fn": "balanceOf(address)(uint256)", "args": ["0x16db68d8143baa1609393ef2934a5bdd7369eae0"], "is": "0"}
    found: 0
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x16db68d8143baa1609393ef2934a5bdd7369eae0"], "is": "0"}
    found: 0
- [ok] callers-fund: the fund repository does not list this contract as a caller
    {"call": "0xda3493c713c99737c684e4ee5a97654a1aa80922", "fn": "callers(address)(bool)", "args": ["0x16db68d8143baa1609393ef2934a5bdd7369eae0"], "is": false}
    found: False
- [ok] callers-claim: the claim repository does not list this contract as a caller
    {"call": "0xe305312618fa07a8a95643f3d79e5950d0b865fd", "fn": "callers(address)(bool)", "args": ["0x16db68d8143baa1609393ef2934a5bdd7369eae0"], "is": false}
    found: False
