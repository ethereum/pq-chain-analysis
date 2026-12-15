# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Billionaire Bears: set a signer and replace it before it takes real code

Contract: BEAR 0xe67b39f92844ce0fea3958198e64db8f58f141cd
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe67b39f92844ce0fea3958198e64db8f58f141cd#code)

Why this severity: Nothing breaks unless the signer moves to real code; the owner can set or replace the key first.

What happens: In the whitelist phase the mint accepts only a pass signed by one stored key, which the owner replaces. At this block the sale is off, no bear was ever minted and the signer is unset; the owner can set both. A signer whose account takes real code is refused, so whitelist mints fail until replaced.

What the team can do: Set a whitelist signer whose account has no real code, and replace it with changeSigner before it takes real code.

Evidence:
- [mintBEAR](https://repo.sourcify.dev/contracts/full_match/1/0xe67b39f92844ce0fea3958198e64db8f58f141cd/) recovers the pass with ecrecover and accepts only the stored signer.
- [changeSigner](https://repo.sourcify.dev/contracts/full_match/1/0xe67b39f92844ce0fea3958198e64db8f58f141cd/) replaces that key; the owner that calls it is an account with no code.
- The [contract](https://etherscan.io/address/0xe67b39f92844ce0fea3958198e64db8f58f141cd#readContract) reports the sale off and a total supply of zero at this block.

# Sentences of What happens

- what-1: In the whitelist phase the mint accepts only a pass signed by one stored key, which the owner replaces.  (checks: recover, phase, setter)
- what-2: At this block the sale is off, no bear was ever minted and the signer is unset; the owner can set both.  (checks: sale, supply, whitelist, slot10, slot16, flip, setter, owner, owner-nonce)
- what-3: A signer whose account takes real code is refused, so whitelist mints fail until replaced.  (checks: recover)

# Other parts and their checks

- evidence-1: checks recover, phase
- evidence-2: checks setter, owner, owner-code
- evidence-3: checks sale, supply
- justification: checks recover, setter, owner, owner-code
- action: checks setter, owner, owner-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the recovered address must equal the stored signer
    {"source": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "file": "BEAR.sol", "line": 1938, "has": "require(signatureContract == ecrecover("}
    found: BEAR.sol lines 1938-1938: require(signatureContract == ecrecover(getSignedHash(keccak256(abi.encodePacked(this, msg.sender , deadline))), v, r, s)
- [ok] phase: the signature is checked only in the whitelist phase
    {"source": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "file": "BEAR.sol", "line": 1936, "has": "if(whitelistedPhase){"}
    found: BEAR.sol lines 1936-1936: if(whitelistedPhase){
- [ok] setter: the owner replaces the stored signer
    {"source": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "file": "BEAR.sol", "lines": [1837, 1839], "has": "function changeSigner(address signer) public onlyOwner {"}
    found: BEAR.sol lines 1837-1839: function changeSigner(address signer) public onlyOwner { signatureContract = signer; }
- [ok] flip: the owner can open the sale
    {"source": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "file": "BEAR.sol", "lines": [1914, 1915], "has": "function flipSaleState() public onlyOwner {"}
    found: BEAR.sol lines 1914-1915: function flipSaleState() public onlyOwner { saleIsActive = !saleIsActive;
- [ok] owner: the owner at the block
    {"call": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "fn": "owner()(address)", "is": "0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee"}
    found: 0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee
- [ok] owner-code: the owner is an account with no code
    {"code": "0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent one transaction
    {"nonce": "0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee", "is": 1}
    found: 1
- [ok] sale: the sale is off at the block
    {"call": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "fn": "saleIsActive()(bool)", "is": false}
    found: False
- [ok] supply: no token was ever minted
    {"call": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] whitelist: the whitelist phase is on
    {"call": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "fn": "whitelistedPhase()(bool)", "is": true}
    found: True
- [ok] slot10: slot 10 holds the owner, which fixes the storage layout
    {"storage": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "slot": "0xa", "is": "0x000000000000000000000000c314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee"}
    found: 0x000000000000000000000000c314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee
- [ok] slot16: whitelistedPhase is on and the signer packed beside it is zero
    {"storage": "0xe67b39f92844ce0fea3958198e64db8f58f141cd", "slot": "0x10", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
