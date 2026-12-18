---
id: misphitsstore-78e6ceb9-rotate-signer-before-migrating
format: 2
title: 'MisphitsStore: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint rounds 1 to 3 ended and rounds 0 and 4 are unset. An admin can open one; then a coded signer breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  name: MisphitsStore
  code: verified
  code_url: https://etherscan.io/address/0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d#code
  copies: 1
  admin: '0xb57ec8045795357d32c6b435c5d526c807a0ac33'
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
  source: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  file: MisphitsStore.sol
  line: 1604
  has: require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender, whitelistID)), signature) == _signer, "Misphits
    S
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  file: MisphitsStore.sol
  line: 1645
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: _signer()(address)
  is: '0x000001f8c875855924396aa82f1d0493e8870112'
  says: The signer it keeps in storage is 0x000001f8c875855924396aa82f1d0493e8870112 at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x000001f8c875855924396aa82f1d0493e8870112'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: window-condition
  source: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  file: MisphitsStore.sol
  line: 1601
  has: 'require(block.timestamp < _whitelistIds[whitelistID].endsAt, "Misphits Store: Whitelist ended");'
  says: mint reverts once the chosen whitelist's end has passed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-1
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: getWhitelist(uint8)(uint8,uint16,uint16,uint32,uint256)
  args:
  - 1
  is:
  - 2
  - 2222
  - 211
  - 1666360800
  - 40000000000000000
  says: whitelist 1 ended at 1666360800, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-2
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: getWhitelist(uint8)(uint8,uint16,uint16,uint32,uint256)
  args:
  - 2
  is:
  - 2
  - 2222
  - 462
  - 1666380000
  - 49000000000000000
  says: whitelist 2 ended at 1666380000, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-3
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: getWhitelist(uint8)(uint8,uint16,uint16,uint32,uint256)
  args:
  - 3
  is:
  - 2
  - 2222
  - 0
  - 1697918400
  - 59000000000000000
  says: whitelist 3 ended at 1697918400, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-0-empty
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: getWhitelist(uint8)(uint8,uint16,uint16,uint32,uint256)
  args:
  - 0
  is:
  - 0
  - 0
  - 0
  - 0
  - 0
  says: whitelist 0 is not set (end 0)
  for:
  - what
  - notes
- id: round-4-empty
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: getWhitelist(uint8)(uint8,uint16,uint16,uint32,uint256)
  args:
  - 4
  is:
  - 0
  - 0
  - 0
  - 0
  - 0
  says: whitelist 4 is not set (end 0)
  for:
  - what
  - notes
- id: window-setter
  source: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  file: MisphitsStore.sol
  line: 1629
  has: function createWhitelist (uint8 id, uint8 maxMint, uint16 maxSupply, uint32 endsAt, uint256 price) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin can open a whitelist round with a new end
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: owner()(address)
  is: '0xb57ec8045795357d32c6b435c5d526c807a0ac33'
  says: the owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-admin
  call: '0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb57ec8045795357d32c6b435c5d526c807a0ac33'
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE, so it can call createWhitelist
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xb57ec8045795357d32c6b435c5d526c807a0ac33'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xb57ec8045795357d32c6b435c5d526c807a0ac33'
  min: 1
  says: the owner's account has sent transactions, so it can open a round
  for:
  - what
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (MisphitsStore.sol:1604) checks only ECDSA.recover against _signer, with no 1271 selector; setSigner is callable by live EOA admin 0xb57e\u2026ac33 (hasRole true); signer has no code"
  claims: "00486662640bdd3477b328ff6c0420293d33e4bab0625231d4cc0b2b0662bb15"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok: mint recovers ECDSA against stored _signer (MisphitsStore.sol:1604), no 1271 selector, setSigner/createWhitelist admin-only, rounds 1-3 ended, live codeless admin can reopen."
  claims: "4087331ffaac89690c3ce535e3971e6293c63b878efea400885f7171650be8bd"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: mint (MisphitsStore.sol:1604) recovers ECDSA against stored _signer with no 1271 selector; setSigner/createWhitelist admin-only for live codeless owner, signer codeless \u2014 PQ-17 notice holds"
  claims: "c0cd2477038e22916e7e6a93a89f3664831c1f186b7c8ad8c596e49fa067b5d5"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: mint recovers ECDSA against stored _signer (MisphitsStore.sol:1604) with no 1271 selector; setSigner/createWhitelist admin-only for live codeless owner; rounds 1-3 ended, 0/4 unset"
  claims: "16f7978c22a17da61c3cc3cfa817c83dd45dc99a534bb08fb4d842f0a4201cb2"
related: []
---

## What happens

MisphitsStore checks the stored signer's ECDSA signature for mints, but its whitelist rounds 1 to 3 ended in 2022 and 2023, and rounds 0 and 4 are unset. An admin can open a new round; then a signer with real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d#code) reverts once the chosen whitelist has ended, then recovers the signature with ECDSA against the stored signer.
- [createWhitelist and setSigner](https://etherscan.io/address/0x78e6ceb9f8bf870c0f1c784baa99d982255dea0d#code) open a round and replace the signer; only an admin can call them.
- Rounds 1 to 3 ended at 1666360800, 1666380000 and 1697918400; the owner and admin is [0xb57e…ac33](https://etherscan.io/address/0xb57ec8045795357d32c6b435c5d526c807a0ac33), an account without code.

## Reviewer notes

### Mechanism

mint (MisphitsStore.sol, line 1599) recovers a signer on line 1604 and tests it on line 1604 against the signer it keeps in storage (_signer() returns 0x000001f8c875855924396aa82f1d0493e8870112). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (MisphitsStore.sol, line 1645) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires block.timestamp < _whitelistIds[id].endsAt for the whitelist the caller picks (line 1601). Rounds 1 to 3 ended at 1666360800, 1666380000 and 1697918400 (getWhitelist). An admin (DEFAULT_ADMIN_ROLE, held by the owner, an account without code that has sent transactions) can open a round under any ID with createWhitelist (line 1629); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the ended whitelist rounds and the admin's way to open a new one; migration notice and rating stand.
