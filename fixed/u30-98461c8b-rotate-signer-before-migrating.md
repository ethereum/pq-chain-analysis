---
id: u30-98461c8b-rotate-signer-before-migrating
format: 2
title: 'U30: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed purchase is shut at the block (no per-tx limit set). The owner can set one; then an owner with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  name: U30
  code: verified
  code_url: https://etherscan.io/address/0x98461c8b3a3b59523fd0563aec26b61568f9c6a1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7909b2c97c657f548d467a74fad5c1de48e2da95'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  file: contracts/U30.sol
  line: 76
  has: address signerOwner = _signatureWallet(msg.sender, tokenId, amount, _timestamp, _signature);
  says: signedPurchase recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  file: contracts/U30.sol
  line: 77
  has: require(signerOwner == owner(),             "Not authorized to mint");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  fn: owner()(address)
  is: '0x7909b2c97c657f548d467a74fad5c1de48e2da95'
  says: Its owner is 0x7909b2c97c657f548d467a74fad5c1de48e2da95 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7909b2c97c657f548d467a74fad5c1de48e2da95'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
  - notes
- id: limit-condition
  source: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  file: contracts/U30.sol
  line: 97
  has: 'require(amount > 0 && amount <= maxPerTx[tokenId], "Purchase: amount prohibited");'
  says: a purchase reverts unless the amount is positive and within the token id's maxPerTx
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signed-calls-purchase
  source: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  file: contracts/U30.sol
  line: 79
  has: _purchase(tokenId, amount);
  says: signedPurchase goes through _purchase and its limits
  for:
  - what
  - evidence-1
  - notes
- id: limit-now
  call: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  fn: maxPerTx(uint256)(uint64)
  args:
  - 1001
  is: 0
  says: the per-transaction limit of token id 1001, the only id ever minted, is 0 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-now
  call: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  fn: maxSupply(uint256)(uint256)
  args:
  - 1001
  is: 0
  says: the purchase cap of token id 1001 is 0 at the block
  for:
  - what
  - evidence-3
  - notes
- id: limit-setter
  source: '0x98461c8b3a3b59523fd0563aec26b61568f9c6a1'
  file: contracts/U30.sol
  line: 51
  has: function setParams(uint256 tokenId, uint256 _maxSupply, uint256 _mintPrice, uint64 _maxPerTx, uint64 _maxPerWallet, bool _isActive) external onlyOwner {
  says: only the owner can set a token id's supply cap and per-transaction limit
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-live
  nonce: '0x7909b2c97c657f548d467a74fad5c1de48e2da95'
  min: 1
  says: the owner's account has sent transactions, so it can set a limit
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: signedPurchase recovers via ECDSA and requires owner() (U30.sol:76-77), no 1271 selector, transferOwnership exists, owner 0x7909\u2026da95 has no code at the block."
  claims: "5993f6da3179cf19aefcb8dd59f687df122c0b3233c3876a0493482d45d56ea7"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedPurchase requires ECDSA recovery equal to owner() (U30.sol:76-77), no 1271 selector; owner 0x7909\u2026da95 has no code; maxPerTx 0, setParams onlyOwner (line 51) never called"
  claims: "5e68f5e13563d97179f900cff2f8f5fe711b30d8b03ea35ca92eac1031083400"
related: []
---

## What happens

U30 checks its owner's ECDSA signature in signedPurchase, but the path is shut at the block: no token id has a per-transaction limit, so every amount is refused. The owner can set one with setParams; then an owner that takes real code breaks it. EIP-7702 delegations still work.

## Evidence

- [signedPurchase](https://etherscan.io/address/0x98461c8b3a3b59523fd0563aec26b61568f9c6a1#code) accepts only its owner's ECDSA signature, then requires the amount to be positive and within the token id's maxPerTx.
- [setParams and transferOwnership](https://etherscan.io/address/0x98461c8b3a3b59523fd0563aec26b61568f9c6a1#code) set a token id's limits and replace the owner, who is the signer; only the owner can call them.
- maxPerTx of the minted token id is 0 at the block; the owner is [0x7909…da95](https://etherscan.io/address/0x7909b2c97c657f548d467a74fad5c1de48e2da95), an account without code.

## Reviewer notes

### Mechanism

signedPurchase (contracts/U30.sol, line 75) recovers a signer on line 76 and tests it on line 77 against its owner (owner() returns 0x7909b2c97c657f548d467a74fad5c1de48e2da95). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: signedPurchase (line 79) calls _purchase, which requires 0 < amount <= maxPerTx[tokenId] (line 97). maxPerTx and maxSupply of token id 1001, the only id ever minted (by ownerMint), are 0 at the block, and the Etherscan lists of the contract's and its owner's transactions to the block hold no setParams call, so every id's limit is 0. The owner, an account without code that has sent 40 transactions, can set a limit with setParams (line 51); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the per-transaction limit of 0 on every token id and the owner's way to set one; migration notice and rating stand.
