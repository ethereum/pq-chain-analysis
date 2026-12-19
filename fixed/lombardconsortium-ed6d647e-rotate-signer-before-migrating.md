---
id: lombardconsortium-ed6d647e-rotate-signer-before-migrating
format: 2
title: The stored signer address must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: The stored address is matched against an ECDSA recovery; a function replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed6d647e2f81e5262101aff72c4a7bcdcfd780e0'
  name: LombardConsortium
  code: verified
  code_url: https://etherscan.io/address/0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b#code
  proxy_of: '0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa212db18f8aec6ef2f08ce42d7b447f9a405cd24'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b'
  file: contracts/consortium/LombardConsortium.sol
  line: 14
  has: contract LombardConsortium is Ownable2StepUpgradeable, IERC1271 {
  says: the contract declaration
  for:
  - name
- id: impl
  storage: '0xed6d647e2f81e5262101aff72c4a7bcdcfd780e0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000067927d7ea19f9a1053f4f5bbdf827ed9870f1a1b'
  says: the implementation slot holds the verified implementation
  for:
  - proxy_of
- id: isvalid
  source: '0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b'
  file: contracts/consortium/LombardConsortium.sol
  line: 71
  has: function isValidSignature(
  says: the function header
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b'
  file: contracts/consortium/LombardConsortium.sol
  line: 78
  has: if (ECDSA.recover(_hash, _signature) != $.thresholdAddr) {
  says: the recovered address is compared with the stored threshold address
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-fn
  source: '0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b'
  file: contracts/consortium/LombardConsortium.sol
  lines:
  - 71
  - 83
  has: return EIP1271SignatureUtils.EIP1271_MAGICVALUE;
  says: 'the whole function body: after the comparison it returns the magic value'
  for:
  - what
- id: setter
  source: '0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b'
  file: contracts/consortium/LombardConsortium.sol
  line: 56
  has: function changeThresholdAddr(address newVal) external onlyOwner {
  says: the setter and its guard
  for:
  - justification
  - what
- id: thr
  call: '0xed6d647e2f81e5262101aff72c4a7bcdcfd780e0'
  fn: thresholdAddr()(address)
  is: '0x676957f04c49b1c27e433729edc7f7c9054aaadf'
  says: the stored threshold address
  for:
  - what
- id: thrcode
  code: '0x676957f04c49b1c27e433729edc7f7c9054aaadf'
  is: empty
  says: the stored address has no code
  for:
  - what
- id: thrnonce
  nonce: '0x676957f04c49b1c27e433729edc7f7c9054aaadf'
  is: 0
  says: the stored address has sent no transaction
  for:
  - what
- id: owner
  call: '0xed6d647e2f81e5262101aff72c4a7bcdcfd780e0'
  fn: owner()(address)
  is: '0x055e84e7fe8955e2781010b866f10ef6e1e77e59'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x055e84e7fe8955e2781010b866f10ef6e1e77e59'
  is: contract
  says: the owner account holds code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xed6d647e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored address is matched against an ECDSA recovery; a function replaces
    it. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (LombardConsortium.sol:71-83) is an unguarded view that compares ECDSA.recover with thresholdAddr, which has no code and nonce 0; changeThresholdAddr is onlyOwner (line 56)."
  claims: "72715ef903bc1f11852c25e93fae1bb00f0af5a75de4650fdf2e1345f5626b8d"
related: []
---

## What happens

isValidSignature returns the magic value when ECDSA recovery gives the stored threshold address. That address reads as shown, has no code and has sent no transaction. changeThresholdAddr carries the onlyOwner modifier.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x67927d7ea19f9a1053f4f5bbdf827ed9870f1a1b#code) compares the recovered address with the stored threshold address.

## Reviewer notes

### Mechanism

isvalid and cmp: isValidSignature recovers an address with ECDSA and compares it with the stored threshold address. setter: changeThresholdAddr is onlyOwner. thr, thrcode, thrnonce: the stored address, its code and its nonce. owner, ownercode: the owner read through this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ecdsa-fn: the whole body of isValidSignature, lines 71 to 83.

### Questions

- How the owner account reaches changeThresholdAddr is not read here; the owner address holds code (ownercode).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
