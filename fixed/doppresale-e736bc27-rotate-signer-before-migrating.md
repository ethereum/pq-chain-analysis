---
id: doppresale-e736bc27-rotate-signer-before-migrating
format: 2
title: 'DopPreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Buying is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  name: DopPreSale
  code: verified
  code_url: https://etherscan.io/address/0xe736bc2739ec724d6cb2be39c4723776a97c26af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5bf645e7672746d7757539ba0d06f60dd7d34dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  file: contracts/Dop.sol
  line: 231
  has: require(signerWallet == ecrecover(getSignedHash(encodedMessageHash), v, r, s), "Invalid Sign");
  says: verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  file: contracts/Dop.sol
  line: 71
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  fn: signerWallet()(address)
  is: '0xc2de2ce0938e3fb70f3d63ad3a5078c36bb7ec9b'
  says: The signer it keeps in storage is 0xc2de2ce0938e3fb70f3d63ad3a5078c36bb7ec9b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc2de2ce0938e3fb70f3d63ad3a5078c36bb7ec9b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  file: 'Dop.sol'
  line: 101
  has: 'require(buyEnable, "Wait for buy enable");'
  says: 'purchaseWithEth reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  fn: 'buyEnable()(bool)'
  is: false
  says: 'buyEnable at the block: purchaseWithEth is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  file: 'Dop.sol'
  lines: [63, 64]
  has: 'function toggleBuyEnable() public onlyOwner { buyEnable = !buyEnable;'
  says: 'the owner can turn it on with toggleBuyEnable'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  fn: 'owner()(address)'
  is: '0xf5bf645e7672746d7757539ba0d06f60dd7d34dd'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xe736bc2739ec724d6cb2be39c4723776a97c26af'
  file: 'Dop.sol'
  line: 153
  has: 'require(buyEnable, "Wait for buy Enable");'
  says: 'purchaseWithUsdt, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Dop.sol:231 compares ecrecover only with the stored signerWallet (0xc2de\u2026ec9b, no code); onlyOwner changeSigner at line 71 replaces it; no 1271 selector is in the bytecode."
  claims: "e08ac2549003059eb391c18e43017a682be22eb6b7278aecdf152899f4d8d215"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseWithEth is shut at the block (buyEnable() read; Dop.sol:101); the owner can reopen it with toggleBuyEnable (line 63); recovery against the signer, no 1271 selector."
  claims: "e59860001e3f20f46ac6a97421207bc9fc1c803d1ffe21acb10b11d0c5dae059"
related: []
---

## What happens

DopPreSale's purchaseWithEth checks the stored signer's ECDSA signature, and at the block purchaseWithEth is shut: buying is off. The owner can turn it on; then a signer that takes real code breaks purchaseWithEth. The signer can be replaced first.

## Evidence

- [verifySign](https://etherscan.io/address/0xe736bc2739ec724d6cb2be39c4723776a97c26af#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and toggleBuyEnable](https://etherscan.io/address/0xe736bc2739ec724d6cb2be39c4723776a97c26af#code) change the signer and reopen purchaseWithEth, which is shut at the block.
- The signer at the block is [0xc2de…ec9b](https://etherscan.io/address/0xc2de2ce0938e3fb70f3d63ad3a5078c36bb7ec9b), an account without code.

## Reviewer notes

### Mechanism

verifySign (contracts/Dop.sol, line 214) recovers a signer on line 231 and tests it on line 231 against the signer it keeps in storage (signerWallet() returns 0xc2de2ce0938e3fb70f3d63ad3a5078c36bb7ec9b). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Dop.sol, line 71) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buyEnable() is false, so purchaseWithEth and purchaseWithUsdt revert at lines 101 and 153. The owner, an account without code that has sent transactions, can turn it on with toggleBuyEnable (line 63); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
