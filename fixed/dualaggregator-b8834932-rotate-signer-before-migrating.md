---
id: dualaggregator-b8834932-rotate-signer-before-migrating
format: 2
title: Price feed stops updating if its oracle signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until signers move their accounts to real code; the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  name: DualAggregator
  code: verified
  code_url: https://etherscan.io/address/0xb88349328bcb41219b15e7d56c9d64692c8356af#code
  copies: 46
  family: 7b414d740c2aac525d7d3d9dfb968b17
  upgradeable: 'no'
  admin: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 76
impact: liveness
action: Replace a signer's key with setConfig before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  file: src/DualAggregator.sol
  lines:
  - 842
  - 846
  has: address signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each report signature is recovered with ecrecover and must map to an active signer in the stored set, else
    the report reverts
  for:
  - evidence-1
  - justification
  - what
- id: active
  source: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  file: src/DualAggregator.sol
  lines:
  - 842
  - 846
  has: revert SignatureError();
  says: a recovered address that is not an active stored signer makes the transmission revert
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  file: src/DualAggregator.sol
  lines:
  - 812
  - 814
  has: if (rsLength != s_hotVars.f + 1) {
  says: a report carries exactly f + 1 signatures
  for:
  - what
- id: dup
  source: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  file: src/DualAggregator.sol
  lines:
  - 853
  - 856
  has: revert DuplicateSigner();
  says: the f + 1 signatures must come from distinct signers
  for:
  - what
- id: f
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0xd'
  is: '0x00000000000000000000000000000000000000000000000000420000c50a0405'
  says: 'hot variables: f = 5 (lowest byte), latest round 66 (0x42)'
  for:
  - what
- id: nsigners
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: the stored signer list has 16 entries
  for:
  - what
- id: setconfig
  source: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  file: src/DualAggregator.sol
  lines:
  - 178
  - 185
  has: function setConfig(
  says: setConfig takes a new signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  file: src/DualAggregator.sol
  line: 185
  has: ) external override onlyOwner {
  says: setConfig is callable by the owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replace
  source: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  file: src/DualAggregator.sol
  lines:
  - 213
  - 235
  has: s_signersList = args.signers;
  says: setConfig deletes the old signers and installs the new list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  fn: owner()(address)
  is: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: threshold
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner is a Safe with a threshold of 4
  for:
  - evidence-2
  - what
- id: safever
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: VERSION()(string)
  is: 1.1.1
  says: the owner is a Safe 1.1.1
  for:
  - notes
- id: desc
  call: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  fn: description()(string)
  is: BILon-USD (Calculated)
  says: the feed's description
  for:
  - what
- id: round
  call: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  fn: latestRound()(uint256)
  is: '66'
  says: 66 rounds reported by the block
  for:
  - notes
- id: s0
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0'
  is: '0x000000000000000000000000c9e37628e76f02f84091d8e5a8db1053c6cac1cb'
  says: signer 0 of the stored list
  for:
  - notes
- id: c0
  code: '0xc9e37628e76f02f84091d8e5a8db1053c6cac1cb'
  is: empty
  says: signer 0 has no code
  for:
  - notes
- id: s1
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db1'
  is: '0x000000000000000000000000679316feef30712f240c1903f92751b5ec14548b'
  says: signer 1 of the stored list
  for:
  - notes
- id: c1
  code: '0x679316feef30712f240c1903f92751b5ec14548b'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: s2
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db2'
  is: '0x0000000000000000000000002105394ce5f045c4d2f33fd35cc0472b689998cc'
  says: signer 2 of the stored list
  for:
  - notes
- id: c2
  code: '0x2105394ce5f045c4d2f33fd35cc0472b689998cc'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: s3
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db3'
  is: '0x0000000000000000000000009630a8fea21c69de3790fde207c4465e67966f2c'
  says: signer 3 of the stored list
  for:
  - notes
- id: c3
  code: '0x9630a8fea21c69de3790fde207c4465e67966f2c'
  is: empty
  says: signer 3 has no code
  for:
  - notes
- id: s4
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db4'
  is: '0x00000000000000000000000005fd2a0ce04700375e475a12d2708f1632992d32'
  says: signer 4 of the stored list
  for:
  - notes
- id: c4
  code: '0x05fd2a0ce04700375e475a12d2708f1632992d32'
  is: empty
  says: signer 4 has no code
  for:
  - notes
- id: s5
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db5'
  is: '0x00000000000000000000000015e79c766b9df3f8b3b60425f3122b2b61fd4212'
  says: signer 5 of the stored list
  for:
  - notes
- id: c5
  code: '0x15e79c766b9df3f8b3b60425f3122b2b61fd4212'
  is: empty
  says: signer 5 has no code
  for:
  - notes
- id: s6
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db6'
  is: '0x000000000000000000000000c90e040d0c2c07f166474891a7219da494b6ed62'
  says: signer 6 of the stored list
  for:
  - notes
- id: c6
  code: '0xc90e040d0c2c07f166474891a7219da494b6ed62'
  is: empty
  says: signer 6 has no code
  for:
  - notes
- id: s7
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db7'
  is: '0x0000000000000000000000008f5e4d8e77f69edfcabbfdc3a3ea8550025e206d'
  says: signer 7 of the stored list
  for:
  - notes
- id: c7
  code: '0x8f5e4d8e77f69edfcabbfdc3a3ea8550025e206d'
  is: empty
  says: signer 7 has no code
  for:
  - notes
- id: s8
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db8'
  is: '0x000000000000000000000000f4b2220effc3955b627e52389673418324f5d1ca'
  says: signer 8 of the stored list
  for:
  - notes
- id: c8
  code: '0xf4b2220effc3955b627e52389673418324f5d1ca'
  is: empty
  says: signer 8 has no code
  for:
  - notes
- id: s9
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db9'
  is: '0x000000000000000000000000f18939ede35203f5361ff19c2ba65b5aefc985c2'
  says: signer 9 of the stored list
  for:
  - notes
- id: c9
  code: '0xf18939ede35203f5361ff19c2ba65b5aefc985c2'
  is: empty
  says: signer 9 has no code
  for:
  - notes
- id: s10
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dba'
  is: '0x000000000000000000000000c83ffb4282e3c4deef834a10b82800e7b484fbc9'
  says: signer 10 of the stored list
  for:
  - notes
- id: c10
  code: '0xc83ffb4282e3c4deef834a10b82800e7b484fbc9'
  is: empty
  says: signer 10 has no code
  for:
  - notes
- id: s11
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dbb'
  is: '0x0000000000000000000000005213f6f0f0bc40b8db5fe9124984b82ce00d6004'
  says: signer 11 of the stored list
  for:
  - notes
- id: c11
  code: '0x5213f6f0f0bc40b8db5fe9124984b82ce00d6004'
  is: empty
  says: signer 11 has no code
  for:
  - notes
- id: s12
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dbc'
  is: '0x000000000000000000000000845e553567c9f2221a238605db7c044c672455e4'
  says: signer 12 of the stored list
  for:
  - notes
- id: c12
  code: '0x845e553567c9f2221a238605db7c044c672455e4'
  is: empty
  says: signer 12 has no code
  for:
  - notes
- id: s13
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dbd'
  is: '0x0000000000000000000000009e51fa73404dfa9a38063e63bb8daa796095aa09'
  says: signer 13 of the stored list
  for:
  - notes
- id: c13
  code: '0x9e51fa73404dfa9a38063e63bb8daa796095aa09'
  is: empty
  says: signer 13 has no code
  for:
  - notes
- id: s14
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dbe'
  is: '0x00000000000000000000000097590710d86ba7d34965229700652ed4e6b6e6b7'
  says: signer 14 of the stored list
  for:
  - notes
- id: c14
  code: '0x97590710d86ba7d34965229700652ed4e6b6e6b7'
  is: empty
  says: signer 14 has no code
  for:
  - notes
- id: s15
  storage: '0xb88349328bcb41219b15e7d56c9d64692c8356af'
  slot: '0x36b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3dbf'
  is: '0x00000000000000000000000088e66a3d292d4b7b4913a28333658a9f43772991'
  says: signer 15 of the stored list
  for:
  - notes
- id: c15
  code: '0x88e66a3d292d4b7b4913a28333658a9f43772991'
  is: empty
  says: signer 15 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8834932, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A DualAggregator price feed (BILon-USD) that accepts a report only with ECDSA signatures from 6 distinct
    signers of its 16 stored ones (f = 5); its owner, a 4-of-9 Safe, replaces signer keys with setConfig. Kept as
    an INFORMATIONAL PQ-17 migration notice; all 16 signers have no code at the block. A signature from a signer
    with code reverts the whole report, so the sender must leave it out, which is what the card''s ''stops counting''
    means; no correction. The refuter agreed; project left empty (Chainlink imports do not show who runs this feed).'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All claims settled: source shows ecrecover to s_signers with SignatureError and onlyOwner setConfig replacing signers; node confirms f=5, 16 codeless signers, Safe owner, round 66."
  claims: "a2a799ad3327461bf72fd89bd4637df719dd755562525b043d676a8ed80a8b25"
related: []
---

## What happens

This BILon-USD price feed accepts a report only with ECDSA signatures from 6 distinct signers of its stored 16. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. If 11 move, updates stop until the owner, a Safe, installs new keys.

## Evidence

- The [verified source](https://etherscan.io/address/0xb88349328bcb41219b15e7d56c9d64692c8356af#code) recovers each report signature with ecrecover and reverts unless it is an active stored signer.
- setConfig, callable only by the [owner](https://etherscan.io/address/0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca), a 4-of-9 Safe, replaces the signer list.

## Reviewer notes

### Mechanism

transmit and transmitSecondary call _transmit. _validateReport requires an active transmitter, the current config digest and exactly f + 1 signatures (lines 812-814). _verifySignatures (lines 828-857) recovers each signature with ecrecover over keccak(keccak(report), reportContext), looks the address up in s_signers, reverts SignatureError if it is not active, and reverts DuplicateSigner if two signatures share a signer. At block 26,438,999 f is 5 (slot 13, lowest byte), so a report needs 6 distinct signers of the 16 stored (slot 5 length; all 16 have no code). If more than 10 signers take real code, fewer than 6 can sign and new rounds stop. setConfig (lines 178-240, onlyOwner) deletes the old signers and transmitters and installs new ones; the owner is a Safe 1.1.1 with threshold 4 of 9 owners. The feed is in use: latestRound is 66 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 46 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch for signers with code: _verifySignatures has none (lines 828-857).
- Ruled out: A path that sets the answer without signatures: transmitSecondary with an existing report only copies a round id already reported and pays the transmitter; a new answer always goes through _verifySignatures.
- Ruled out: Signers already with code or unset: all 16 stored signers have no code at the block.
- Ruled out: Breaks by itself: the family's replays (on copies 0xad88fc1a… and 0xdc715c75…, not this address) succeed under EIP-8151 alone and fail only with code at a signer; ecrecover is called with all gas by Solidity, no fixed amount. Those replays are not cited here because they are other addresses.
- Ruled out: Fixed signer: setConfig replaces the set and the owner Safe is a live contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
