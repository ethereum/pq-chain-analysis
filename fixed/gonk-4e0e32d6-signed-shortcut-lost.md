---
id: gonk-4e0e32d6-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the signed path; its own transactions
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066'
  name: Gonk
  code: verified
  code_url: https://etherscan.io/address/0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7749399a75eb87926764bb4a840d11f5adce334f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Send approvals from the holder's own account instead of a signed relayed call before moving that account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: verify compares the signer with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: the relayed call is made by the contract to itself
  for:
  - justification
  - what
- id: sig-ok
  call: '0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xac44ad77ef58c0473c2d7fc2b50ad6340e625c5f1527306be4957d95fa16dbd6'
  - '0x1befc968540f70367e3ebbb23b7c7b3894d55bd2a04f00dc0ee99793da1c270d'
  - 28
  is: 0x
  says: a valid signature by the named key is accepted
  for:
  - what
- id: sig-bad
  call: '0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xa108efa715c24977155cac06654145276fea68a1963958304681a653137e8380'
  - '0x3cfa23d41396ad2a2fc1d20fc51a96df595eee0f43dfaa90830a32f32fc9f791'
  - 27
  reverts_with: Signer and signature do not match
  says: the same call signed by another key is refused
  for:
  - what
- id: direct
  call: '0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0xC99744851fc3F2820d3d0268dfeA0Bb2844d70A0'
  is: []
  says: a holder's own call goes through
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
- who: r-0x4e0e32d6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: a relayed call is accepted when the recovered ECDSA signer equals the holder,
    the holder''s own call works; live (a valid signature accepted, tokens exist); refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction compares signer to ecrecover (NativeMetaTransaction.sol:99); sig-ok accepted, sig-bad reverted, direct call ok, so the path is live; no other signature check in source."
  claims: "aeb17b794f5ef3d37206d7d0335330cc7e7896cd0c83f5a8b442850cc8d382c3"
related: []
---

## What happens

The contract runs a holder's call for a relayer when a recovered ECDSA signature equals the named holder. A signature of another key is refused, so the path is live. A holder whose account takes real code stops matching it; the holder's own call still works. An EIP-7702 delegation keeps recovering.

## Evidence

- [verify](https://etherscan.io/address/0x4e0e32d644bdfdfcc65c83fc74f718210cf4c066#code) compares the signer with ecrecover and has no other signature check.

## Reviewer notes

### Mechanism

recover: the signer is compared with an ecrecover result. relay: the relayed call re-enters the contract. sig-ok and sig-bad: a signature by the named key is accepted and one by another key is refused. direct: the holder's own call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: recover shows the comparison uses ecrecover alone, with no other signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
