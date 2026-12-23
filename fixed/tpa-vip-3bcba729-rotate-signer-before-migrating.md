---
id: tpa-vip-3bcba729-rotate-signer-before-migrating
format: 2
title: 'TPA_VIP: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The VIP mint ended in 2023. If the owner extends it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  name: TPA_VIP
  code: verified
  code_url: https://etherscan.io/address/0x3bcba729eee9e4a065c2acb0184073b464e8a7a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5732801675e33891255132b0c999a308280b8744'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changePrivateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  file: TPA_VIP.sol
  line: 2455
  has: return PRIVATE_SIGNER == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  file: TPA_VIP.sol
  line: 2476
  has: function changePrivateSigner
  says: changePrivateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dormant-condition
  source: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  file: TPA_VIP.sol
  line: 2459
  has: 'require(mintEndTime > block.timestamp && mintStartTime < block.timestamp, "VIP_MINT_CLOSED");'
  says: 'VIP_MINT needs the block before mintEndTime, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state-1
  call: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  fn: 'mintEndTime()(uint256)'
  is: 1703894400
  says: 'mintEndTime is 1,703,894,400 (2023-12-30) at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-state-2
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getCurrentBlockTimestamp()(uint256)'
  is: 1794969479
  says: 'The block time is 1,794,969,479 (2026-11-18), after mintEndTime'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  file: TPA_VIP.sol
  line: 2480
  has: 'function changeEndTime(uint256 newEndTime) external onlyOwner {'
  says: 'changeEndTime reopens it; only the owner can call it'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x3bcba729eee9e4a065c2acb0184073b464e8a7a6'
  fn: 'owner()(address)'
  is: '0x5732801675e33891255132b0c999a308280b8744'
  says: 'The owner can call changeEndTime and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x5732801675e33891255132b0c999a308280b8744'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x5732801675e33891255132b0c999a308280b8744'
  min: 1
  says: 'The owner has sent transactions, so its key can still call changeEndTime'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (TPA_VIP.sol:2455) compares an ECDSA recovery to stored PRIVATE_SIGNER, no 1271 selector; onlyOwner changePrivateSigner (2476) rotates it; owner is a live EOA"
  claims: "02c97b79b5865c1074bf4b608633c7459ef5708c7b33116e5b4adda14bc4c0cb"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VIP_MINT ended 2023 (mintEndTime); owner's changeEndTime reopens, changePrivateSigner rotates; no 1271"
  claims: "e14e6af8cb4a7dcdd74f9eb8edf9e0cd62a70f7d46aa840b401b4db4f0be25d8"
related: []
---

## What happens

TPA_VIP's VIP_MINT is dormant: mintEndTime passed in 2023. The owner can move it with changeEndTime; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [VIP_MINT](https://etherscan.io/address/0x3bcba729eee9e4a065c2acb0184073b464e8a7a6#code) needs the block before mintEndTime, then checks an ECDSA signature against the stored signer.
- [changeEndTime](https://etherscan.io/address/0x3bcba729eee9e4a065c2acb0184073b464e8a7a6#code) moves mintEndTime; only the owner can call it.
- mintEndTime is 1,703,894,400 (2023-12-30); the owner is [0x5732…8744](https://etherscan.io/address/0x5732801675e33891255132b0c999a308280b8744), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

matchAddresSigner (TPA_VIP.sol, line 2453) recovers a signer on line 2455 and tests it on line 2455 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changePrivateSigner (TPA_VIP.sol, line 2476) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: VIP_MINT (line 2459) needs the block before mintEndTime, which is 1,703,894,400 at the block. The owner, an account without code that has sent transactions, can move it with changeEndTime (line 2480); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states mintEndTime, passed in 2023, and how it reopens; migration notice and rating stand.
