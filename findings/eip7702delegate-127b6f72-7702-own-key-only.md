---
id: eip7702delegate-127b6f72-7702-own-key-only
format: 2
title: Delegated account accepts only its own key's signatures
status: confirmed
severity: INFORMATIONAL
justification: The logic accepts a signature only when it recovers to the account itself; a notice for its key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x127b6f722e7c4f73028a44b982bc893fb48b16f0'
  name: EIP7702Delegate
  code: verified
  code_url: https://etherscan.io/address/0x704abfe3429c888bcb8c9a5256f3a8a61331acfa#code
  copies: 2
  family: '0x6839ac381f11e064f7522f36e91300ba243368d15f9d4631d31d939a615addd5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Keep this account on its EIP-7702 delegation instead of moving it to real code that runs this logic.
evidence_level: source
checks:
- id: deleg
  code: '0x127b6f722e7c4f73028a44b982bc893fb48b16f0'
  is: delegation
  target: '0x704abfe3429c888bcb8c9a5256f3a8a61331acfa'
  says: the account's code is an EIP-7702 delegation to the delegate
  for:
  - action
  - what
- id: name
  source: '0x704abfe3429c888bcb8c9a5256f3a8a61331acfa'
  file: contracts/EIP7702Delegate.sol
  line: 24
  has: contract EIP7702Delegate {
  says: the delegate contract is named EIP7702Delegate
  for:
  - name
  - what
- id: isvalid
  source: '0x704abfe3429c888bcb8c9a5256f3a8a61331acfa'
  file: contracts/EIP7702Delegate.sol
  lines:
  - 97
  - 98
  has: if (recovered == _executionAuthority()) {
  says: the recovered address is compared with the execution authority
  for:
  - action
  - evidence-1
  - justification
  - what
- id: authority
  source: '0x704abfe3429c888bcb8c9a5256f3a8a61331acfa'
  file: contracts/EIP7702Delegate.sol
  line: 266
  has: return address(this);
  says: the execution authority is the account running the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: okown
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100704abfe3429c888bcb8c9a5256f3a8a61331acfa'
  is: '0x1626ba7e'
  says: an account given the delegation accepts a signature made by its own key
  for:
  - evidence-1
  - justification
  - what
- id: badother
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100704abfe3429c888bcb8c9a5256f3a8a61331acfa'
  is: '0xffffffff'
  says: the same account refuses a signature made by another key
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x127b6f72, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: an EIP-7702 delegation to a verified contract that accepts a signature only
    when ECDSA recovers the account itself (differentials on a throwaway account given the delegation; nothing about
    this account''s use); refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (EIP7702Delegate.sol:97-98) returns 0x1626ba7e only when recovered == _executionAuthority() (= address(this), :266); okown/badother confirm own key accepted, other key refused."
  claims: "1e7592efd5835902e8d2ccdc02ae9b2093250e3fb1e417d3094311adf629a23c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks re-run; source checks not (only Blockscout has it, no answer). Copies is now 2, each account read on the node."
  claims: "9b1574ea8b80ee4479aaf7118722825bffcfc9cf2f6f5dfdfae60de179cd37c9"
related: []
---

## What happens

This account is an EIP-7702 delegation to a contract named EIP7702Delegate. That contract accepts a signature only when ECDSA recovers the account itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x704abfe3429c888bcb8c9a5256f3a8a61331acfa#code) returns the ERC-1271 value only if the recovered address is the account.

## Reviewer notes

### Mechanism

isvalid and authority: the check compares the ECDSA recovery with the account's own address. okown and badother differ only in the signer: the account's own key gets the ERC-1271 value, another key gets the failure value.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: an ERC-1271 path through another account: authority shows the compare target is the account itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
