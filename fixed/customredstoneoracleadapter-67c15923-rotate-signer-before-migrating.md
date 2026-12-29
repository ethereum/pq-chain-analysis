---
id: customredstoneoracleadapter-67c15923-rotate-signer-before-migrating
format: 2
title: Stored payload signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A stored signer whose account takes real code stops being recovered; a function replaces the list.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  name: CustomRedStoneOracleAdapter
  code: verified
  code_url: https://etherscan.io/address/0x67c15923248baf96fb3944a2a326a237b4c21030#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a stored signer with registerAuthorizedSigners, held by ORACLE_MANAGER, before the signer's
  account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  file: src/oracles/providers/CustomRedStoneOracleAdapter.sol
  line: 27
  has: contract CustomRedStoneOracleAdapter is
  says: the contract declaration
  for:
  - name
- id: recover
  source: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  file: lib/redstone-evm-connector/packages/evm-connector/contracts/libs/SignatureLib.sol
  lines:
  - 9
  - 26
  has: return ecrecover(signedHash, v, r, s);
  says: the signer address is recovered with ecrecover from the payload signature
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  file: lib/redstone-evm-connector/packages/evm-connector/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 233
  - 237
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is passed to the signer lookup
  for:
  - evidence-1
  - justification
  - what
- id: index
  source: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  file: src/oracles/providers/CustomRedStoneOracleAdapter.sol
  lines:
  - 190
  - 198
  has: signerAddressToIndex[signerAddress]
  says: the lookup reads the stored signer mapping and reverts when the address is not in it
  for:
  - what
- id: rotate
  source: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  file: src/oracles/providers/CustomRedStoneOracleAdapter.sol
  lines:
  - 174
  - 185
  has: function registerAuthorizedSigners(
  says: a function overrides the stored signers; its guard line checks a role
  for:
  - justification
  - what
- id: ac
  call: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  fn: accessController()(address)
  is: '0x37767cbff88cb623e9404e959560984f7d742df6'
  says: the central access controller registerAuthorizedSigners asks
  for:
  - action
  - justification
- id: role-count
  call: '0x37767cbff88cb623e9404e959560984f7d742df6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xced6982f480260bdd8ad5cb18ff2854f0306d78d904ad6cc107e8f3a0f526c18'
  is: 4
  says: four accounts hold ORACLE_MANAGER_ROLE on the access controller
  for:
  - action
  - justification
- id: role-m3
  call: '0x37767cbff88cb623e9404e959560984f7d742df6'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xced6982f480260bdd8ad5cb18ff2854f0306d78d904ad6cc107e8f3a0f526c18'
  - 3
  is: '0x123cc4afa59160c6328c0152cf333343f510e5a3'
  says: one of the four role holders
  for:
  - action
  - justification
- id: role-m3-nonce
  nonce: '0x123cc4afa59160c6328c0152cf333343f510e5a3'
  is: 4065
  says: that holder is live
  for:
  - action
  - justification
- id: signers
  call: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  fn: authorizedSigners()(address[])
  args: []
  is:
  - '0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774'
  - '0xdEB22f54738d54976C4c0fe5ce6d408E40d88499'
  - '0x51Ce04Be4b3E32572C4Ec9135221d0691Ba7d202'
  - '0xDD682daEC5A90dD295d14DA4b0bec9281017b5bE'
  - '0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de'
  says: the stored signer list
  for:
  - what
- id: thr
  call: '0x67c15923248baf96fb3944a2a326a237b4c21030'
  fn: getUniqueSignersThreshold()(uint8)
  args: []
  is: 3
  says: the unique signers threshold reads 3
  for:
  - what
- id: code0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: stored signer 1 has no code
  for:
  - what
- id: nonce0
  nonce: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: 0
  says: stored signer 1 has sent no transaction
  for:
  - what
- id: code1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: stored signer 2 has no code
  for:
  - what
- id: nonce1
  nonce: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: 0
  says: stored signer 2 has sent no transaction
  for:
  - what
- id: code2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: stored signer 3 has no code
  for:
  - what
- id: nonce2
  nonce: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: 0
  says: stored signer 3 has sent no transaction
  for:
  - what
- id: code3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: stored signer 4 has no code
  for:
  - what
- id: nonce3
  nonce: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: 0
  says: stored signer 4 has sent no transaction
  for:
  - what
- id: code4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: stored signer 5 has no code
  for:
  - what
- id: nonce4
  nonce: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: 0
  says: stored signer 5 has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x67c15923, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored signer whose account takes real code stops being recovered; a function
    replaces the list. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check: ecrecover recovery, lookup, revert on unlisted signer, role-guarded registerAuthorizedSigners that overrides the list, five signers with no code and nonce 0, threshold 3."
  claims: "518b15455e539bf5833d603c828577ed1e702803b2c8fca346167fff02d49918"
related: []
---

## What happens

The adapter recovers each payload signer with ecrecover and looks the address up in its stored signer list. The five listed signers have no code and have sent no transaction; the threshold reads 3. registerAuthorizedSigners replaces the list.

## Evidence

- [The recovery](https://etherscan.io/address/0x67c15923248baf96fb3944a2a326a237b4c21030#code) hands the recovered address to the stored signer lookup.

## Reviewer notes

### Mechanism

recover shows ecrecover on the payload signature; lookup passes the address to the stored list; index shows the stored mapping read; rotate shows the function that overrides the list.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Resolved: four live accounts hold ORACLE_MANAGER_ROLE on the access controller 0x37767cbf, which guards registerAuthorizedSigners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: resolved the open question by reading the Tokemak-style SecurityBase guard
  (accessController().hasRole) and querying it directly; 4 live accounts hold ORACLE_MANAGER_ROLE. The replacing
  setter is gated and reachable. Holds.
- 2026-12-28: fixed per parithosh:01a25a43-beea: role-m3's "live (nonce 4065)" had no backing check; added one.
