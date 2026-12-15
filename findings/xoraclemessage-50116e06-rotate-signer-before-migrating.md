---
id: xoraclemessage-50116e06-rotate-signer-before-migrating
format: 2
title: Signer keys must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer takes real code; setSigner, guarded by onlyOwner, can replace signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  name: XOracleMessage
  code: verified
  code_url: https://etherscan.io/address/0xf24dad70542b47cf9bc94433b1512dd3f4315c74#code
  proxy_of: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  copies: 2
  family: aba466dff91665d1cc079a79ee9856a3
  upgradeable: 'yes'
  admin: '0xddd982ea649d6aeebf2cc68fe4c2eb953330363f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: rec
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  lines:
  - 183
  - 184
  has: ECDSAUpgradeable.recover(digest, _signature);
  says: each signature is recovered with ECDSA and the address is looked up in the signers mapping
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 184
  has: return (signers[recoveredSigner], recoveredSigner);
  says: the recovered address is looked up in the signers mapping
  for:
  - evidence-1
  - what
- id: ver
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 138
  has: verifySignatures(messageHash, _signatures);
  says: fulfillMessage verifies the signatures
  for:
  - what
- id: fm
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 114
  has: function fulfillMessage(
  says: the function that fulfills messages
  for:
  - what
- id: setsig
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 205
  has: function setSigner(address _signer, bool _flag) external onlyOwner
  says: setSigner is guarded by onlyOwner
  for:
  - justification
  - what
- id: setline
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 216
  has: signers[_signer] = _flag;
  says: setSigner writes the signers mapping
  for:
  - what
- id: total
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: totalSigner()(uint256)
  is: '3'
  says: totalSigner reads 3
  for:
  - what
- id: thr
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: threshold()(uint256)
  is: '3'
  says: threshold reads 3
  for:
  - what
- id: paused
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: paused()(bool)
  is: 'false'
  says: paused() reads false
  for:
  - notes
- id: fcount
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: fulfillCount()(uint256)
  is: '0'
  says: fulfillCount reads 0
  for:
  - notes
- id: owner
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: owner()(address)
  is: '0x6CC5420189D84866970ef2476Eaaf59Df76cf14b'
  says: owner() reads this address
  for:
  - notes
- id: log1
  logs: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  topic: '0x5fcbb78b58c04f459e28fba113b7b7248255a48fc71eca69650310daea630451'
  from: 20158764
  to: 20158764
  has: 8ae234f7d0fdcd3e8d1af2cc4bdc8ba218b498a7
  says: a SetSigner log at block 20158764 names this address
  for:
  - what
- id: is1
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: signers(address)(bool)
  args:
  - '0x8ae234f7d0fdcd3e8d1af2cc4bdc8ba218b498a7'
  is: 'true'
  says: signers() reads true for this address
  for:
  - what
- id: code1
  code: '0x8ae234f7d0fdcd3e8d1af2cc4bdc8ba218b498a7'
  is: empty
  says: this address holds no code
  for:
  - what
- id: nonce1
  nonce: '0x8ae234f7d0fdcd3e8d1af2cc4bdc8ba218b498a7'
  is: '0'
  says: this address has sent no transaction
  for:
  - what
- id: log2
  logs: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  topic: '0x5fcbb78b58c04f459e28fba113b7b7248255a48fc71eca69650310daea630451'
  from: 20158770
  to: 20158770
  has: 93857fd9d5b549316558d344d55be01108d81f33
  says: a SetSigner log at block 20158770 names this address
  for:
  - what
- id: is2
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: signers(address)(bool)
  args:
  - '0x93857fd9d5b549316558d344d55be01108d81f33'
  is: 'true'
  says: signers() reads true for this address
  for:
  - what
- id: code2
  code: '0x93857fd9d5b549316558d344d55be01108d81f33'
  is: empty
  says: this address holds no code
  for:
  - what
- id: nonce2
  nonce: '0x93857fd9d5b549316558d344d55be01108d81f33'
  is: '0'
  says: this address has sent no transaction
  for:
  - what
- id: log3
  logs: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  topic: '0x5fcbb78b58c04f459e28fba113b7b7248255a48fc71eca69650310daea630451'
  from: 20158772
  to: 20158772
  has: 3cb7932d92125b2b3542bec14829dcd962cf38a0
  says: a SetSigner log at block 20158772 names this address
  for:
  - what
- id: is3
  call: '0x50116e06aa816741f212cd92b8dfdc2faaaf8202'
  fn: signers(address)(bool)
  args:
  - '0x3cb7932d92125b2b3542bec14829dcd962cf38a0'
  is: 'true'
  says: signers() reads true for this address
  for:
  - what
- id: code3
  code: '0x3cb7932d92125b2b3542bec14829dcd962cf38a0'
  is: empty
  says: this address holds no code
  for:
  - what
- id: nonce3
  nonce: '0x3cb7932d92125b2b3542bec14829dcd962cf38a0'
  is: '0'
  says: this address has sent no transaction
  for:
  - what
- id: vs
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 161
  has: validateSigner(_messageHash, _signatures[i]);
  says: the verify loop calls validateSigner for each signature
  for:
  - what
- id: vsh
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 181
  has: function validateSigner(
  says: the header of validateSigner
  for:
  - evidence-1
  - what
- id: cnt
  source: '0xf24dad70542b47cf9bc94433b1512dd3f4315c74'
  file: contracts/xOracleMessage.sol
  line: 176
  has: if (validSigner < threshold) {
  says: the count of valid signers is compared with threshold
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
- who: r-0x50116e06, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording (minor): fulfillMessage is onlyController and fulfillCount is 0; card states no live/dormant
    claim, which is acceptable for a candidate; wording (minor): ''three signers'' rests on three SetSigner logs;
    later SetSigner logs not read, card does not claim completeness'
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until a signer takes real code; setSigner, guarded by onlyOwner, can
    replace signers. (candidate); the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: wording (minor): fulfillMessage is onlyController and fulfillCount is 0; card states no live/dormant
    claim, which is acceptable for a candidate; wording (minor): ''three signers'' rests on three SetSigner logs;
    later SetSigner logs not read, card does not claim .'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: validateSigner (xOracleMessage.sol:183-184) recovers and looks up signers, setSigner (205, 216) is onlyOwner, totalSigner/threshold read 3, three signers have no code and nonce 0."
  claims: "6e73f4c5266526108c88c1296d02bd002e4280d99ec7d2b55e2ca288adde95dd"
related: []
---

## What happens

fulfillMessage checks signatures: validateSigner recovers each with ECDSA and looks it up in signers; the count is compared with threshold. setSigner, guarded by onlyOwner, adds or removes signers. totalSigner and threshold read 3; three signers hold no code and have nonce 0.

## Evidence

- [validateSigner](https://etherscan.io/address/0xf24dad70542b47cf9bc94433b1512dd3f4315c74#code) recovers the signer with ECDSA and looks the address up in signers.

## Reviewer notes

### Mechanism

rec and lookup show the recovered address is looked up in signers; ver and fm show fulfillMessage verifies signatures; setsig and setline show setSigner writes the mapping under onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The three signers read are those named by the SetSigner logs read at three blocks; later logs were not read, so the list is not claimed complete.

### Questions

- Are there signers beyond the three read? Later SetSigner logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
