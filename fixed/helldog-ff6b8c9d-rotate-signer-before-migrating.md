---
id: helldog-ff6b8c9d-rotate-signer-before-migrating
format: 2
title: 'HellDog: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The collection is revealed and the sale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  name: HellDog
  code: verified
  code_url: https://etherscan.io/address/0xff6b8c9da56142d5ad8bc482a65a5143d613fcec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ab39dba75eaa8c30d2509267c615a83a839dd49'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPublicKeySignature before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  file: HellDog.sol
  line: 123
  has: address publicKey = prefixedHash.recover(_signature);
  says: Whitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  file: HellDog.sol
  line: 124
  has: require(publicKey == serverPublicKey, "publickey doesn't match original signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  file: HellDog.sol
  line: 92
  has: function setPublicKeySignature
  says: setPublicKeySignature changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  fn: serverPublicKey()(address)
  is: '0xe580bc6dd1ac3e6c86005e4cfacde6bb9c7820a5'
  says: The signer it keeps in storage is 0xe580bc6dd1ac3e6c86005e4cfacde6bb9c7820a5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe580bc6dd1ac3e6c86005e4cfacde6bb9c7820a5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  file: 'HellDog.sol'
  lines: [111, 112]
  has: 'require(!isRevealed); require(state >= contractState.PresaleActive, "Presale is not active");'
  says: 'Whitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  storage: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  slot: 13
  is: '0x000000000000000000000001e580bc6dd1ac3e6c86005e4cfacde6bb9c7820a5'
  says: 'slot 13 packs serverPublicKey with isRevealed = true (byte 20): Whitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  file: 'HellDog.sol'
  lines: [74, 76]
  has: 'function setReveal(bool _isRevealed) public onlyOwner { setSaleInactive(); isRevealed = _isRevealed;'
  says: 'the owner can unreveal and set the presale state with setReveal'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  fn: 'owner()(address)'
  is: '0x1ab39dba75eaa8c30d2509267c615a83a839dd49'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-state
  storage: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  slot: 15
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the sale state is Inactive'
  for: [what, notes]
- id: shut-setter-presale
  source: '0xff6b8c9da56142d5ad8bc482a65a5143d613fcec'
  file: 'HellDog.sol'
  lines: [100, 101]
  has: 'function setPresaleActive() public onlyOwner { state = contractState.PresaleActive;'
  says: 'the owner can set the presale state'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Whitelist (HellDog.sol:123-124) checks an ECDSA recovery against the stored serverPublicKey with no ERC-1271 path. setPublicKeySignature (line 92) lets the owner replace it. The signer 0xe580\u202620a5 has no code."
  claims: "8320407bfd5c6011c21bcbad6a2963ced1d8ba9b14fb11d04a60fee71cc51ffc"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whitelist is shut at the block (serverPublicKey() read; HellDog.sol:111); the owner can reopen it with setReveal (line 74); recovery against the signer, no 1271 selector."
  claims: "71d9dfaa8675646d8d28ac4c4ec2360b0e80da474a13bdaf1613f09a21fd7f37"
related: []
---

## What happens

HellDog's Whitelist checks the stored signer's ECDSA signature and is shut at the block: the collection is revealed and the sale state is Inactive. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [Whitelist](https://etherscan.io/address/0xff6b8c9da56142d5ad8bc482a65a5143d613fcec#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPublicKeySignature and setReveal](https://etherscan.io/address/0xff6b8c9da56142d5ad8bc482a65a5143d613fcec#code) change the signer and reopen Whitelist, which is shut at the block.
- The signer at the block is [0xe580…20a5](https://etherscan.io/address/0xe580bc6dd1ac3e6c86005e4cfacde6bb9c7820a5), an account without code.

## Reviewer notes

### Mechanism

Whitelist (HellDog.sol, line 110) recovers a signer on line 123 and tests it on line 124 against the signer it keeps in storage (serverPublicKey() returns 0xe580bc6dd1ac3e6c86005e4cfacde6bb9c7820a5). Neither isValidSignature selector is in the code, so that account is never asked. setPublicKeySignature (HellDog.sol, line 92) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isRevealed, packed in storage slot 13, is true and the sale state (slot 15) is Inactive, so Whitelist reverts at lines 111-112. The owner, an account without code that has sent transactions, can call setReveal(false) (line 74) and setPresaleActive (line 100); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
