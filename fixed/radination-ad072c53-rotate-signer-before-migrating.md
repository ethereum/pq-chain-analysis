---
id: radination-ad072c53-rotate-signer-before-migrating
format: 2
title: 'RadiNation: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every wave ended by March 2023. If the owner sets a new wave, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  name: RadiNation
  code: verified
  code_url: https://etherscan.io/address/0xad072c53e190364fb17957a4ffdadfee57a74877#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90e29381dee5efa975caf61b89fb6689fc29d2a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setVoucherSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  file: RadiNation.sol
  line: 2772
  has: ).toEthSignedMessageHash().recover(signature);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  file: RadiNation.sol
  line: 2774
  has: require(s_voucherSignerInfo[signer] == true, "Invalid signer");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  file: RadiNation.sol
  line: 2868
  has: function setVoucherSigner
  says: setVoucherSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  file: 'RadiNation.sol'
  lines:
  - 2945
  - 2946
  has: 'require(block.timestamp >= wave.startAt, "Not yet started");'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  fn: 's_waveInfo(uint256)(uint256,uint256,uint256,uint256,uint256,bool,uint256)'
  args:
  - '3'
  is:
  - 1677551400
  - 1679884199
  - 200000000000000000
  - 0
  - 5000
  - false
  - 1679905800
  says: 'At the block wave 3, the last, ended at 1679884199, in March 2023'
  for:
  - what
  - evidence-3
  - notes
- id: guard-setter
  source: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  file: 'RadiNation.sol'
  lines:
  - 2844
  - 2866
  has: 'function setWaveInfo('
  says: 'The owner can set a new wave with setWaveInfo'
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  fn: 'owner()(address)'
  is: '0x90e29381dee5efa975caf61b89fb6689fc29d2a2'
  says: 'The owner is an account without code that can set a new wave'
  for:
  - what
  - evidence-3
  - notes
- id: total-wave
  call: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  fn: 's_totalWave()(uint256)'
  is: 3
  says: 'There are three waves'
  for:
  - what
  - evidence-3
  - notes
- id: wave-1
  call: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  fn: 's_waveInfo(uint256)(uint256,uint256,uint256,uint256,uint256,bool,uint256)'
  args:
  - '1'
  is:
  - 1672194600
  - 1674786599
  - 50000000000000000
  - 50
  - 2000
  - true
  - 1674808200
  says: 'Wave 1 ended at 1674786599'
  for:
  - what
  - evidence-3
  - notes
- id: wave-2
  call: '0xad072c53e190364fb17957a4ffdadfee57a74877'
  fn: 's_waveInfo(uint256)(uint256,uint256,uint256,uint256,uint256,bool,uint256)'
  args:
  - '2'
  is:
  - 1674873000
  - 1677464999
  - 100000000000000000
  - 0
  - 3000
  - true
  - 1677486600
  says: 'Wave 2 ended at 1677464999'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x90e29381dee5efa975caf61b89fb6689fc29d2a2'
  is: 0
  says: 'The owner has never sent a transaction'
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x90e29381dee5efa975caf61b89fb6689fc29d2a2'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - what
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistMint recovers by ECDSA only (line 2772) against s_voucherSignerInfo (line 2774), no 1271 selector; owner-only setVoucherSigner (line 2868) rotates, and the owner is a live EOA"
  claims: "0ef28492cd3332f3f12583dc82ffa48912d7386cae9b6e7c0ceeab0b3bbc8d90"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: whitelistMint, the signed entry, reverts unless this guard holds; At the block wave 3, the last, ended at 1679884199, in March 2023; The owner can set a new wave with setWaveInfo; The owner is an account without code that can set a new wave. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "5b48db8d2c4d170ec28648fe0f01fd85cf0921df9dafa766c7ebd6978c9286ee"
related: []
---

## What happens

RadiNation checks the signer's ECDSA signature for whitelist mints, but every wave ended by March 2023. The owner can set a new wave; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xad072c53e190364fb17957a4ffdadfee57a74877#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setVoucherSigner](https://etherscan.io/address/0xad072c53e190364fb17957a4ffdadfee57a74877#code) changes who may sign; only the owner can call it.
- [setWaveInfo](https://etherscan.io/address/0xad072c53e190364fb17957a4ffdadfee57a74877#code) can set a new wave; every wave ended by March 2023; only the owner can call it.

## Reviewer notes

### Mechanism

whitelistMint (RadiNation.sol, line 2759) recovers a signer on line 2772 and tests it on line 2774 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setVoucherSigner (RadiNation.sol, line 2868) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: s_totalWave is 3 and the three waves ended by March 2023, so whitelistMint, the signed entry, reverts in _validate at lines 2945-2946. The owner, an account without code that has never sent a transaction (presumed live), can set a new wave with setWaveInfo (line 2844); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
