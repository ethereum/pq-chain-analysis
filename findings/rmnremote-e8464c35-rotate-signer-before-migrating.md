---
id: rmnremote-e8464c35-rotate-signer-before-migrating
format: 2
title: RMNRemote signer keys must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A listed signer that takes real code stops counting; the owner can replace the signer set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8464c353210cc398a45db2454fbc5bcd25fff20'
  name: RMNRemote
  code: verified
  code_url: https://etherscan.io/address/0xe8464c353210cc398a45db2454fbc5bcd25fff20#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6608920e3f6b591ec3cf15ca1ddf66fbe117f56a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Replace any signer with setConfig before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe8464c353210cc398a45db2454fbc5bcd25fff20'
  file: contracts/rmn/RMNRemote.sol
  line: 123
  has: signerAddress = ecrecover(digest, ECDSA_RECOVERY_V, signatures[i].r, signatures[i].s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xe8464c353210cc398a45db2454fbc5bcd25fff20'
  file: contracts/rmn/RMNRemote.sol
  line: 126
  has: if (!s_signers[signerAddress]) revert UnexpectedSigner();
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - what
- id: thresh
  source: '0xe8464c353210cc398a45db2454fbc5bcd25fff20'
  file: contracts/rmn/RMNRemote.sol
  line: 104
  has: if (signatures.length < s_config.fSign + 1) revert ThresholdNotMet();
  says: the threshold is fSign plus one signatures
  for:
  - what
- id: setconfig
  source: '0xe8464c353210cc398a45db2454fbc5bcd25fff20'
  file: contracts/rmn/RMNRemote.sol
  lines:
  - 138
  - 140
  has: function setConfig(
  says: setConfig is onlyOwner and replaces the signer set
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xe8464c353210cc398a45db2454fbc5bcd25fff20'
  fn: owner()(address)
  is: '0x6608920e3F6b591EC3Cf15CA1DDf66fBE117F56A'
  says: the owner is a contract account
  for:
  - action
  - justification
  - what
- id: config
  call: '0xe8464c353210cc398a45db2454fbc5bcd25fff20'
  data: '0x1add205f'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000b606aed917bf65c4bbdce1a5b061c49e0135e624bdb29182928d11b2d991900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: config version 1 lists one signer 0x0100...0000 (nodeIndex 0) and fSign 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8464c35, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (RMNRemote.sol:123-126) ecrecovers and requires s_signers; setConfig (138-140) is onlyOwner; no ERC-1271 path; config call shows one signer, fSign 0."
  claims: "5960a6e71fcc6a8cf00bb5e944db9e2ce99980893ee96ef1d87c9ebd68a9df68"
related: []
---

## What happens

RMNRemote accepts a CCIP report when its signatures recover with ECDSA to stored signer addresses. Its current config has one signer entry, 0x0100...0000, and needs one signature. Only the owner sets signers; one that moves to real code would stop counting.

## Evidence

- [verify](https://etherscan.io/address/0xe8464c353210cc398a45db2454fbc5bcd25fff20#code) recovers each signature with ecrecover and requires the address to be a stored signer.

## Reviewer notes

### Mechanism

verify (RMNRemote.sol lines 96-130) hashes the report, recovers every signature with ecrecover and requires each recovered address to be in s_signers, in ascending order. There is no ERC-1271 path. setConfig (onlyOwner) clears and rewrites the signer set. At the block the config has one signer entry (0x0100...0000) and fSign 0, so one signature is the threshold.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 122-127).
- Ruled out: a direct owner path that does the same act as a signed report: none; the owner only changes config, curse and uncurse.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
