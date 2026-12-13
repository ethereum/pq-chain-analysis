---
id: waves-ac9adb3e-rotate-signer-before-migrating
format: 2
title: "Snapshot stores stop if the attestor's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the attestor's account takes real code; the owner can set another attestor."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xac9adb3e859ee5c554368ec1c5a8519c8ad5aef4"
  name: "Waves"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac9adb3e859ee5c554368ec1c5a8519c8ad5aef4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe8e01e71d18f838b13e8f6fa250ee0e4bed6b877"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh attestor with setAttestor before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xac9adb3e859ee5c554368ec1c5a8519c8ad5aef4"
  file: "src/Waves.sol"
  lines: [362, 365]
  has: "ECDSA.recover(_hashTypedDataV4(structHash), s.signature) == attestor"
  says: "a snapshot voucher must recover to the stored attestor"
  for: [what, evidence-1]
- id: setter
  source: "0xac9adb3e859ee5c554368ec1c5a8519c8ad5aef4"
  file: "src/Waves.sol"
  lines: [618, 621]
  has: "function setAttestor(address _attestor) external onlyOwner {"
  says: "the owner replaces the attestor"
  for: [justification, action]
- id: attestor
  call: "0xac9adb3e859ee5c554368ec1c5a8519c8ad5aef4"
  fn: "attestor()(address)"
  is: "0x42e182706eacf67408cc2b76061b28e44888935d"
  says: "the attestor is 0x42e1...935d"
  for: [evidence-2]
- id: attestor-code
  code: "0x42e182706eacf67408cc2b76061b28e44888935d"
  is: "empty"
  says: "the attestor is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSnapshot (Waves.sol:400) calls _checkVoucher, which requires ECDSA.recover == attestor (362-365); setAttestor (618) is onlyOwner and no voucher-free store path exists."
  claims: "4ca9ba04264d074b5726613d859644dbe1768543f3f05e88c0c4e81977323a3a"
related: []
---

## What happens

This capture-recording contract accepts a store snapshot only with a voucher signed by its attestor, recovered with ECDSA. If the attestor's account takes real code, storing stops until the owner sets another attestor.

## Evidence

- [_checkVoucher](https://etherscan.io/address/0xac9adb3e859ee5c554368ec1c5a8519c8ad5aef4#code) recovers the voucher and requires the stored attestor.
- [setAttestor](https://etherscan.io/address/0xac9adb3e859ee5c554368ec1c5a8519c8ad5aef4#code) is the owner's.

## Reviewer notes

### Mechanism

_checkVoucher (342-366) builds the EIP-712 digest of the snapshot and requires ECDSA.recover(...) == attestor (362-365). setAttestor (618-622) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 56 of the post-snapshot rows (#465, task #1436).
- The attestor is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
