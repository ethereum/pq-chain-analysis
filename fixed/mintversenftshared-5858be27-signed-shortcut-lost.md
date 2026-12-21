---
id: mintversenftshared-5858be27-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path is lost; the same functions stay open to the user's own call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5858be271118618f585ffd4022f9883646255492'
  name: MintverseNFTShared
  code: verified
  code_url: https://etherscan.io/address/0x5858be271118618f585ffd4022f9883646255492#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4242712f1b0bceae002196cc6850f2483329f7db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users to call the contract directly, not through executeMetaTransaction, before moving their account
  to real code.
evidence_level: source
checks:
- id: exec
  source: '0x5858be271118618f585ffd4022f9883646255492'
  file: MintverseNFTShared.sol
  line: 1323
  has: function executeMetaTransaction(
  says: a relayed call is run when the signature verifies
  for:
  - action
  - evidence-1
  - what
- id: viaself
  source: '0x5858be271118618f585ffd4022f9883646255492'
  file: MintverseNFTShared.sol
  line: 1353
  has: address(this).call(
  says: the call runs on the contract with the user's address appended
  for:
  - justification
  - what
- id: ecr
  source: '0x5858be271118618f585ffd4022f9883646255492'
  file: MintverseNFTShared.sol
  line: 1391
  has: ecrecover(
  says: the signature is recovered with ecrecover and compared with the user
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x5858be271118618f585ffd4022f9883646255492'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: good
  call: '0x5858be271118618f585ffd4022f9883646255492'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xa8049bB68181799124F98E467DD749e120abFA64'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x16a0c047e9b842e19dfaa6d565880e1732f19b0559bb54abdccebf0c330c1d3f'
  - '0x689d10b1f548d118769f682b0c1b3b4955837afb6bd2777eb1c0679a836d1f90'
  - 28
  is: 0x
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: wrongsig
  call: '0x5858be271118618f585ffd4022f9883646255492'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xa8049bB68181799124F98E467DD749e120abFA64'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x233e0e8f69c51356b1b65cecede8eaa37d2b2946c57de3e23a7f389799ecf0cd'
  - '0x09bd116c673cc75032cda8795d0683ddf8c91435cae94aa28bb4daffd1831baa'
  - 28
  reverts_with: Signer and signature do not match
  says: a signature by another key is refused
  for:
  - justification
  - what
- id: wrongsig1271
  call: '0x5858be271118618f585ffd4022f9883646255492'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xa8049bB68181799124F98E467DD749e120abFA64'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x233e0e8f69c51356b1b65cecede8eaa37d2b2946c57de3e23a7f389799ecf0cd'
  - '0x09bd116c673cc75032cda8795d0683ddf8c91435cae94aa28bb4daffd1831baa'
  - 28
  reverts_with: Signer and signature do not match
  override:
    '0xa8049bb68181799124f98e467dd749e120abfa64':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call is refused with ERC-1271-answering code at the user
  for:
  - justification
  - what
- id: direct
  call: '0x5858be271118618f585ffd4022f9883646255492'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - true
  from: '0xa8049bB68181799124F98E467DD749e120abFA64'
  says: the user's own call works
  is: []
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5858be27, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: a relayed meta-transaction accepts only an ecrecover match with the user,
    the user''s own call works; live (not paused, a valid signature accepted); refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (MintverseNFTShared.sol:1323) recovers via ecrecover (1391); paused() false, valid sig accepted, wrong sig reverts even with ERC-1271 code, direct call works."
  claims: "1b4b7ba9a05bdf1919a3a839504dfdfd8011e32c83910c5280e22f35afb9dd9e"
related: []
---

## What happens

The contract runs a user's call for a relayer when the user signed it, checked with ecrecover only. A user whose account takes real code can no longer sign this way: the check never asks the account. The path is live: not paused, and it accepts a valid signature. The user's own call still works.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x5858be271118618f585ffd4022f9883646255492#code) compares the recovered address with the user.

## Reviewer notes

### Mechanism

exec runs the relayed call on the contract itself with the user's address appended (viaself). ecr compares ecrecover's result with the user and has no other signature check. wrongsig and wrongsig1271 are the same call with a signature by another key; giving the user account code that answers the ERC-1271 magic value does not change the revert. good shows a valid signature is accepted and paused shows it is not paused; direct shows the user's own call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for users with code: wrongsig1271 reverts like wrongsig.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
