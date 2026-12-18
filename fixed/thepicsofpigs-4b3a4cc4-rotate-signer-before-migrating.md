---
id: thepicsofpigs-4b3a4cc4-rotate-signer-before-migrating
format: 2
title: 'ThePicsOfPigs: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window closed in 2022. If the owner moves it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  name: ThePicsOfPigs
  code: verified
  code_url: https://etherscan.io/address/0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf58869d5d816adb968a86a17d0cf4cefee64ba28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  file: contracts/ThePicsOfPigs.sol
  line: 84
  has: require(recoverSignerAddress(_msgSender(), signature) == authorizedSigner, "You have not access to presale");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  file: contracts/ThePicsOfPigs.sol
  line: 47
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  fn: authorizedSigner()(address)
  is: '0x2d75f4563dec2bda23b50815c0b9779287407b50'
  says: The signer it keeps in storage is 0x2d75f4563dec2bda23b50815c0b9779287407b50 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2d75f4563dec2bda23b50815c0b9779287407b50'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  file: contracts/ThePicsOfPigs.sol
  line: 83
  has: 'require(block.timestamp >= presaleStartTimestamp && block.timestamp <= presaleStartTimestamp + 2 days, "Presale minting is not available");'
  says: 'A signed mint must fall within two days of presaleStartTimestamp, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state-1
  call: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  fn: 'presaleStartTimestamp()(uint256)'
  is: 1643144400
  says: 'presaleStartTimestamp is 1,643,144,400 (2022-01-25) at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-state-2
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getCurrentBlockTimestamp()(uint256)'
  is: 1794969479
  says: 'The block time is 1,794,969,479 (2026-11-18), long past the two-day window'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  file: contracts/ThePicsOfPigs.sol
  line: 58
  has: 'presaleStartTimestamp = _presaleStartTimestamp;'
  says: 'configure reopens it; only the owner can call it'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  fn: 'owner()(address)'
  is: '0xf58869d5d816adb968a86a17d0cf4cefee64ba28'
  says: 'The owner can call configure and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xf58869d5d816adb968a86a17d0cf4cefee64ba28'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xf58869d5d816adb968a86a17d0cf4cefee64ba28'
  min: 1
  says: 'The owner has sent transactions, so its key can still call configure'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (ThePicsOfPigs.sol:84) checks an ECDSA recovery against stored authorizedSigner with no 1271 path; owner-only configure (line 60) replaces it; signer has no code."
  claims: "4d9d906f8a74ea52eb9f22ed2b9821d4153f710a0fdcf8b5a217d9b65b2993bb"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint window (line 83) closed in 2022; owner's configure resets presaleStartTimestamp and the signer; signer 0x2d75 has no code; no 1271"
  claims: "0915f95ca68b9848b259179cca77f8571bc9d265ac4a1604fe07f95c5769095c"
related: []
---

## What happens

ThePicsOfPigs' signed presale mint is dormant: its two-day window closed in 2022. The owner can move it with configure; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143#code) with a signature needs the block within two days of presaleStartTimestamp, then checks an ECDSA signature against the stored signer.
- [configure](https://etherscan.io/address/0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143#code) sets presaleStartTimestamp and the signer; only the owner can call it.
- The window opened at 1,643,144,400 (2022-01-25); the owner is [0xf588…ba28](https://etherscan.io/address/0xf58869d5d816adb968a86a17d0cf4cefee64ba28), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

mint (contracts/ThePicsOfPigs.sol, line 78) recovers a signer on line 84 and tests it on line 84 against the signer it keeps in storage (authorizedSigner() returns 0x2d75f4563dec2bda23b50815c0b9779287407b50). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/ThePicsOfPigs.sol, line 47) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the signed branch of mint (line 83) needs the block within two days of presaleStartTimestamp, which is 1,643,144,400 at the block. The owner, an account without code that has sent transactions, can move it with configure (line 58); the path is not closed for good. The unsigned branch charges price, not presalePrice, so it is a different act.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale window that closed in 2022 and how it reopens; migration notice and rating stand.
