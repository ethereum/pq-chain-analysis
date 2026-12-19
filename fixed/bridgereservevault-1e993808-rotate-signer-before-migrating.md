---
id: bridgereservevault-1e993808-rotate-signer-before-migrating
format: 2
title: 'BridgeReserveVault: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: release() is paused, and lockedOf[NATIVE] is 0. The owner can unpause; public lock() then refills it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  name: BridgeReserveVault
  code: verified
  code_url: https://etherscan.io/address/0x1e993808a6c21647b477bf58f3569a6acd3b084e#code
  copies: 2
  family: 970d8d033d792d0db2f06d7b1ddb3d0e
  upgradeable: 'no'
  admin: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Before a signer's account moves to real code, use addSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  file: BridgeVault.sol
  line: 320
  has: address a = ecrecover(digest, v, r, s);
  says: _verifyThreshold recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  file: BridgeVault.sol
  line: 321
  has: require(a != address(0), "SIG_ZERO");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  file: BridgeVault.sol
  line: 228
  has: function addSigner
  says: addSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x964dff7afdf87ca7576b87bd35c34cde48e74b79'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xa6f4b340fff30250587c9c17f404011a615ee3573416410c9ecb2690edaf08a3'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: release-gate
  source: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  file: BridgeVault.sol
  line: 167
  has: external notPaused nonReentrant
  says: release reverts on the pause flag before _verifyThreshold (the signature check) ever runs
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused-true
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: paused()(bool)
  is: true
  says: The pause flag is on at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-locked-native
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: lockedOf(address)(uint256)
  args:
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: 0
  says: lockedOf[NATIVE] is 0, so a native release would also fail EXCEEDS_LOCKED once unpaused
  for:
  - evidence-3
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  is: 0
  says: The vault holds 0 ETH at the block
  for:
  - notes
- id: setpaused-source
  source: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  file: BridgeVault.sol
  lines: [251, 257]
  has: 'function setPaused(bool p) external {'
  says: setPaused lets the owner set the flag either way; a non-owner guard may only set it true
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: lock-open
  source: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  file: BridgeVault.sol
  line: 134
  has: function lockNative(address to) external payable notPaused nonReentrant returns (uint256 n) {
  says: lockNative has no owner gate; once unpaused, any caller can refill lockedOf[NATIVE]
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: owner()(address)
  is: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  says: The owner who can call setPaused(false) and addSigner is 0xf7761357f9ad72ac90e31613af89ddd1a6027cf3
  for:
  - evidence-2
  - notes
- id: owner-eoa
  code: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  is: 35
  says: The owner has sent 35 transactions, so it is a key that has acted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release is notPaused (line 167) and paused=true; live EOA owner can setPaused(false); _verifyThreshold uses ecrecover against isSigner, no 1271; addSigner rotates"
  claims: "e8831f737c89192af24b1561cc6c84f352dde09d3023ab8bb827ce569c1ccac1"
related: []
---

## What happens

release is shut: the vault is paused, so the notPaused guard reverts before the signature is even checked; lockedOf[NATIVE] is also 0. Reopen: owner setPaused(false), then anyone's lockNative refills the balance release pays from. EIP-7702 delegations still recover. addSigner replaces a signer.

## Evidence

- [release](https://etherscan.io/address/0x1e993808a6c21647b477bf58f3569a6acd3b084e#code) is notPaused: it reverts before "PAUSED" even reaches the signature check.
- [setPaused](https://etherscan.io/address/0x1e993808a6c21647b477bf58f3569a6acd3b084e#code)(false) is owner-only; public lockNative refills the native balance release pays from.
- The [vault](https://etherscan.io/address/0x1e993808a6c21647b477bf58f3569a6acd3b084e) is paused and lockedOf[NATIVE] is 0 at the block.

## Reviewer notes

### Mechanism

_verifyThreshold (BridgeVault.sol, line 307) recovers a signer on line 320 and tests it on line 321 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addSigner (BridgeVault.sol, line 228) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: release (BridgeVault.sol, line 166) is notPaused (line 167), and paused()=true at the block, so it reverts before _verifyThreshold (line 307) ever runs; lockedOf[NATIVE] is also 0. The path is not closed for good: owner 0xf776…7cf3 (no code, nonce 35) can call setPaused(false) (a non-owner guard may only set it true, line 252-256), and public lockNative (line 134) then refills lockedOf[NATIVE] for any caller.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states release is paused and lockedOf[NATIVE] is 0, and that the owner's unpause plus any caller's lockNative reopens it; migration notice and rating stand.
