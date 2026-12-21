---
id: dexc2c-bca0ed0f-rotate-signer-before-migrating
format: 2
title: 'DexC2C: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its gateway forwards elsewhere. If the owner sets a gateway, a signer with real code breaks signed escrows.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  name: DexC2C
  code: verified
  code_url: https://etherscan.io/address/0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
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
  source: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  file: DexC2CGateway.sol
  line: 878
  has: require(recoverAddress(_invitationHash, params.v, params.r, params.s) == signer, "Must be signer");
  says: doCreateEscrow recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  file: DexC2CGateway.sol
  line: 660
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  fn: signer()(address)
  is: '0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7'
  says: The signer it keeps in storage is 0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  file: 'DexC2CGateway.sol'
  line: 635
  has: 'require(msg.sender == gateway, "Must be gateway contract");'
  says: 'createEscrow, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  fn: 'gateway()(address)'
  is: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  says: 'At the block gateway() is 0xf2d4…f652, the only caller createEscrow accepts'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  file: 'DexC2CGateway.sol'
  lines:
  - 673
  - 675
  has: 'function setGateway(address _gateway) public auth returns(bool){'
  says: 'The owner can set a gateway with setGateway'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  fn: 'owner()(address)'
  is: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: gateway-target
  storage: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  slot: '0x2'
  is: '0x0000000000000000000000009a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  says: 'The gateway''s dexc2c (slot 2) is another contract, 0x9a00…ceaf'
  for:
  - what
  - evidence-2
  - notes
- id: auth-owner
  source: '0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6'
  file: 'DexC2CGateway.sol'
  line: 67
  has: '} else if (src == owner) {'
  says: 'auth admits the owner'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: doCreateEscrow (line 878) requires ecrecover == stored signer, no 1271 selector; setSigner (line 660) is auth and owner 0x3ac5\u2026f801 is a live EOA; signer 0x8e7d\u2026fea7 has no code."
  claims: "3c697affed283a3b729f18d865fb587fecac6552f8f19a6aad3282e667c8d8f2"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: createEscrow, the signed entry, reverts unless this guard holds; At the block gateway() is 0xf2d4\u2026f652, the only caller createEscrow accepts; The owner can set a gateway with setGateway; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "bcf7fe50f6088b58549c61a94005828ebf6022779af17da929a1287bd61cb574"
related: []
---

## What happens

DexC2C checks the signer's ECDSA signature for escrows, but createEscrow accepts only its gateway, which now forwards to another escrow contract. The owner can set a gateway; then a signer that takes real code breaks escrows. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [doCreateEscrow](https://etherscan.io/address/0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setGateway](https://etherscan.io/address/0xbca0ed0f632aac6d0943baf1d4e83abe3005c9d6#code) change the signer and set a gateway; the current one forwards elsewhere; a role holder and the owner can call them.
- The signer at the block is [0x8e7d…fea7](https://etherscan.io/address/0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7), an account without code.

## Reviewer notes

### Mechanism

doCreateEscrow (DexC2CGateway.sol, line 868) recovers a signer on line 878 and tests it on line 878 against the signer it keeps in storage (signer() returns 0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (DexC2CGateway.sol, line 660) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: createEscrow accepts only gateway() (onlyGateway, line 635), 0xf2d4…f652, whose storage slot 2 now holds another DexC2C, 0x9a00…ceaf, so nothing reaches this contract. The owner, an account without code that has sent transactions, can set a gateway with setGateway (line 673; auth admits the owner, line 67); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
