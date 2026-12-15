---
id: officialguardian-030f85f9-rotate-signer-before-migrating
format: 2
title: Guardian manager keys must be rotated before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signature query matches an ECDSA-recovered address to the manager list; the owner can replace
  a manager.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  name: OfficialGuardian
  code: verified
  code_url: https://etherscan.io/address/0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbbdec9bd33324b960195d9ff951377d41a35980'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a manager with addManager and removeManager before that manager's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  file: OfficialGuardian.sol
  line: 1205
  has: contract OfficialGuardian is OwnerManagable, ERC1271
  says: the contract is named OfficialGuardian
  for:
  - name
- id: ecdsa
  source: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  file: OfficialGuardian.sol
  line: 1224
  has: address signer = hash.recoverECDSASigner(_signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  file: OfficialGuardian.sol
  line: 1225
  has: if (isManager(signer)) {
  says: the recovered address is tested against the managers
  for:
  - evidence-1
  - justification
  - what
- id: magic
  source: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  file: OfficialGuardian.sol
  line: 1226
  has: return MAGICVALUE;
  says: a manager match returns the magic value
  for:
  - what
- id: add
  source: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  file: OfficialGuardian.sol
  lines:
  - 886
  - 888
  has: function addManager(address manager)
  says: addManager is guarded by onlyOwner
  for:
  - action
  - justification
- id: remove
  source: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  file: OfficialGuardian.sol
  lines:
  - 895
  - 898
  has: onlyOwner
  says: removeManager is guarded by onlyOwner
  for:
  - action
  - justification
- id: owner
  call: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  fn: owner()(address)
  is: '0xfbbDEc9BD33324B960195d9Ff951377D41A35980'
  says: the owner at the block
  for:
  - action
  - justification
- id: managers
  call: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  fn: managers()(address[])
  is:
  - '0x4124109608be3d401edcd85e8947e8388b0a1257'
  says: the manager list read
  for:
  - what
- id: mgrcode
  code: '0x4124109608be3d401edcd85e8947e8388b0a1257'
  is: delegation
  says: the manager's account holds an EIP-7702 delegation
  for:
  - what
- id: mgrnonce
  nonce: '0x4124109608be3d401edcd85e8947e8388b0a1257'
  min: 1
  says: the manager's account has sent transactions
  for:
  - notes
- id: body
  source: '0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5'
  file: OfficialGuardian.sol
  lines:
  - 1209
  - 1231
  has: address signer = hash.recoverECDSASigner(_signature);
  says: the whole isValidSignature body recovers the signer with ECDSA, tests it with isManager and returns the
    magic value or 0
  for:
  - evidence-1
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
- who: r-0x030f85f9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature query matches an ECDSA-recovered address to the manager list;
    the owner can replace a manager.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (OfficialGuardian.sol:1224-1226) recovers via ECDSA and tests isManager only; addManager/removeManager are onlyOwner (886-898); manager list and 7702 delegation read."
  claims: "5d53e63024d3db11403d87588b8a49d6128876a3d71a69bf4b03d84826b472b3"
related: []
---

## What happens

The contract answers a signature query by recovering an address with ECDSA and returning the magic value if that address is a manager. With no ERC-1271 branch, a manager whose account takes real code stops matching. The manager list read has one address; its account holds an EIP-7702 delegation.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5#code) recovers the signer with ECDSA and checks it with isManager.

## Reviewer notes

### Mechanism

body: the whole function recovers the address, tests it with isManager and returns the magic value or 0. ecdsa and match: the recovery and test lines. magic: a match returns the magic value. add and remove: the manager list is changed by owner-only functions; owner reads the owner. managers and mgrcode: the list read has one address; its code is an EIP-7702 delegation; mgrnonce reads its transaction count.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for managers with code: body shows the whole function recovers the signer with ECDSA and tests it with isManager.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
