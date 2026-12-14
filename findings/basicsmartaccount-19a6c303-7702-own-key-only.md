---
id: basicsmartaccount-19a6c303-7702-own-key-only
format: 2
title: Account logic accepts only its own key, so its holder must prepare to migrate
status: confirmed
severity: INFORMATIONAL
justification: Signed batches run only when the signature recovers to the account itself; a migration notice for
  its key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19a6c30398c5276466bf13af2ba568ef75026b86'
  name: BasicSmartAccount
  code: verified
  code_url: https://etherscan.io/address/0x19a6c30398c5276466bf13af2ba568ef75026b86#code
  copies: 2
  family: c830ec4c011112270766465b6dfb3ef8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move the account's key to another signer before the account takes real code instead of this delegation.
evidence_level: source
checks:
- id: name
  source: '0x19a6c30398c5276466bf13af2ba568ef75026b86'
  file: BasicSmartAccount.sol
  line: 9
  has: contract BasicSmartAccount {
  says: the contract is named BasicSmartAccount
  for:
  - name
- id: intent
  source: '0x19a6c30398c5276466bf13af2ba568ef75026b86'
  file: BasicSmartAccount.sol
  line: 7
  has: The contract is intended to be used with EIP-7702
  says: its author says it is meant for EIP-7702 delegation
  for:
  - what
- id: cmp
  source: '0x19a6c30398c5276466bf13af2ba568ef75026b86'
  file: BasicSmartAccount.sol
  line: 110
  has: address(this) ==
  says: the recovered address is compared with the contract's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x19a6c30398c5276466bf13af2ba568ef75026b86'
  file: BasicSmartAccount.sol
  line: 111
  has: ecrecover(hash, uint8(v), bytes32(r), bytes32(s));
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ok
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: handleOps(bytes,uint256,uint256)()
  args:
  - 0x
  - '0xd3ca6d9bd9bef6a8a638167391e2e905de50a703a8718291098c0e4ae2d49fb3'
  - '0xcfb3d24ded3d86f40b32442d64daa53aa7d64525fdf65f93cd27ff3ed5923ba1'
  is: []
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef010019a6c30398c5276466bf13af2ba568ef75026b86'
  says: an account given the delegation to this code accepts a batch signed by its own key
  for:
  - justification
  - what
- id: bad
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: handleOps(bytes,uint256,uint256)()
  args:
  - 0x
  - '0x8c6d02de4af0ddcef59897a0e3c82ed61558c4a48174bd8becccf2a57b695002'
  - '0xd717a23f835009da1cdbdfd47fdd09c2d479f4de8f92ce229aaed015c8cba0c6'
  reverts_with: '0x8baa579f'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef010019a6c30398c5276466bf13af2ba568ef75026b86'
  says: the same call signed by another key reverts with InvalidSignature
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x19a6c303, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential); refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: handleOps only runs if ecrecover equals address(this) (BasicSmartAccount.sol:110-111); ok/bad differentials on a delegated account accept own key and revert InvalidSignature for another"
  claims: "2dbcca25bc36252f82038b61656cde42c0af3ab98a5525b9e033745eb1194872"
related: []
---

## What happens

This account logic is meant for an EOA that delegates to it. handleOps runs its calls only if the signature recovers to the account's own address.

## Evidence

- [handleOps](https://etherscan.io/address/0x19a6c30398c5276466bf13af2ba568ef75026b86#code) compares the recovered signer with its own address.

## Reviewer notes

### Mechanism

cmp and rec show the recovered address is compared with the account itself. ok and bad give a throwaway account the delegation to this code: its own signature is accepted, another key's is refused with the error that name declares.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: rec cites the line that recovers the signer; no check here reads an ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
