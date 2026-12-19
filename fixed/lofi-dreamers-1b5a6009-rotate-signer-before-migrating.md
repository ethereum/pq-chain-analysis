---
id: lofi-dreamers-1b5a6009-rotate-signer-before-migrating
format: 2
title: 'LOFI_DREAMERS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  name: LOFI_DREAMERS
  code: verified
  code_url: https://etherscan.io/address/0x1b5a60090a77dd47f450b27630c23f6fa54a55f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ce313dd14620c8a107eeaeff460ee0a218bb933'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  file: LOFI_DREAMERS.sol
  line: 1942
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  file: LOFI_DREAMERS.sol
  line: 1978
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  fn: signerAddress()(address)
  is: '0x54dae0b61781f3f6d292579dd74291e7be0e503d'
  says: The signer it keeps in storage is 0x54dae0b61781f3f6d292579dd74291e7be0e503d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x54dae0b61781f3f6d292579dd74291e7be0e503d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  file: LOFI_DREAMERS.sol
  lines:
  - 1913
  - 1914
  has: require(!paused, "The contract is paused!"); require(isValidData(msg.sender, sig) == true, "User is not whitelisted!");
  says: mintFree, the caller of isValidData, runs only while the contract is not paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused
  call: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  fn: paused()(bool)
  is: true
  says: The contract is paused at the block
  for:
  - what
  - evidence-3
  - notes
- id: pause-setter
  source: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  file: LOFI_DREAMERS.sol
  lines:
  - 2011
  - 2012
  has: function setPaused(bool _state) public onlyOwner { paused = _state;
  says: The owner can unpause the contract
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  fn: owner()(address)
  is: '0x3ce313dd14620c8a107eeaeff460ee0a218bb933'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - notes
- id: shut-condition
  source: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  file: 'LOFI_DREAMERS.sol'
  line: 1913
  has: 'require(!paused, "The contract is paused!");'
  says: 'mintFree reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mintFree is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  file: 'LOFI_DREAMERS.sol'
  lines: [2011, 2012]
  has: 'function setPaused(bool _state) public onlyOwner { paused = _state;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1b5a60090a77dd47f450b27630c23f6fa54a55f0'
  fn: 'owner()(address)'
  is: '0x3ce313dd14620c8a107eeaeff460ee0a218bb933'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidData (line 1942) compares ecrecover with stored signerAddress, no 1271 selector; setSigner onlyOwner (line 1978), live EOA owner; signer 0x54da\u2026503d has no code"
  claims: "7c75bfdb5391dbca36de1745b22ff75e69f78a211550304145fb6bc61cc1ff9b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFree needs !paused (LOFI_DREAMERS.sol:1913) and paused() is true; the owner can unpause with setPaused (line 2011)."
  claims: "e02dc5b56d233a64b51b07d224514e14add972d509389baffe79c1a14b2718dd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFree is shut at the block (paused() read; LOFI_DREAMERS.sol:1913); the owner can reopen it with setPaused (line 2011); recovery against the signer, no 1271 selector."
  claims: "bbf11f172471cecb551ab0f8ab7bc7722f6a2ae09c652ebdbd78f6a62f11ece7"
related: []
---

## What happens

LOFI_DREAMERS's mintFree checks the stored signer's ECDSA signature, and at the block mintFree is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mintFree. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintFree](https://etherscan.io/address/0x1b5a60090a77dd47f450b27630c23f6fa54a55f0#code) runs only while the contract is not paused, then checks the signature in isValidData by ECDSA recovery against the stored signer.
- At the block the contract is paused; the owner can unpause it with [setPaused](https://etherscan.io/address/0x1b5a60090a77dd47f450b27630c23f6fa54a55f0#code).
- The contract is paused. The signer is [0x54da…503d](https://etherscan.io/address/0x54dae0b61781f3f6d292579dd74291e7be0e503d), an account without code.

## Reviewer notes

### Mechanism

isValidData (LOFI_DREAMERS.sol, line 1940) recovers a signer on line 1942 and tests it on line 1942 against the signer it keeps in storage (signerAddress() returns 0x54dae0b61781f3f6d292579dd74291e7be0e503d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (LOFI_DREAMERS.sol, line 1978) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true and mintFree requires it false (line 1913). The owner, an account without code that has sent transactions, can unpause with setPaused (line 2011); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: paused() is true at the block, so mintFree reverts (line 1913). The owner, an account without code that has sent transactions, can unpause it with setPaused (line 2011); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused contract and the owner's way to unpause it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
