---
id: contract-2f2f36a8-rotate-signer-before-migrating
format: 2
title: Bridge validators must be replaced before their accounts take real code
status: confirmed
severity: CRITICAL
justification: Only validator signatures change the set; no owner or upgrade exists, so two migrated validators lock
  users' funds.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  label: 'deployed by Vortex Bridged KOIN: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7688
  whose: users
  basis: held
activity:
  txs_90d: 354
impact: funds-locked
unfixed: third-party
action: Replace a validator's key with addValidator and removeValidator before that validator's account moves to
  real code.
evidence_level: executed
checks:
- id: quorum-bc
  bytecode: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  has: 60045460099061248b90600561324c565b61249690600a61328f565b6124a09190613632565b82511015
  says: the signature count must be at least (validators.length x 5 + 10) / 9 (slot 4 is the validator list)
  for:
  - evidence-1
  - what
- id: approve-bc
  bytecode: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  has: 60a01b0381165f9081526005602052604090205490915060ff16801561259d57506001600160a01b0381165f9081526006602052604090205460ff16155b15
  says: each recovered address must be a validator not yet counted, else the approval flag is cleared
  for:
  - evidence-1
  - what
- id: ecrecover-bc
  bytecode: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - what
- id: vlen
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: getValidatorsLength()(uint256)
  is: 3
  says: three validators at the block
  for:
  - evidence-1
  - what
- id: add-one
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: addValidator(bytes[],address,uint256)()
  args:
  - - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x000000000000000000000000000000000000dEaD'
  - '100000000000000000000'
  reverts_with: quorum not met
  says: one signature is below the quorum
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: add-two
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: addValidator(bytes[],address,uint256)()
  args:
  - - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
    - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x000000000000000000000000000000000000dEaD'
  - '100000000000000000000'
  reverts_with: invalid signatures
  says: two signatures meet the quorum; signers that are not validators are rejected
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: remove-two
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: removeValidator(bytes[],address,uint256)()
  args:
  - - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
    - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x69270b2d2a2cd2d2dc272b5c723b82e9f698ee7e'
  - '100000000000000000000'
  reverts_with: invalid signatures
  says: removing a validator is gated by the same validator signatures
  for:
  - action
  - evidence-3
- id: sel-add
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: addValidator(bytes[],address,uint256)
  says: addValidator is in the code
  for:
  - action
  - evidence-3
  - justification
- id: sel-remove
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: removeValidator(bytes[],address,uint256)
  says: removeValidator is in the code
  for:
  - action
  - evidence-3
  - justification
- id: no-owner
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: owner()
  absent: true
  says: the bytecode has no owner() selector
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-admin
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: admin()
  absent: true
  says: the bytecode has no admin() selector
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-owner-set
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: transferOwnership(address)
  absent: true
  says: the bytecode has no transferOwnership selector
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-upgrade
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: upgradeTo(address)
  absent: true
  says: the bytecode has no upgradeTo selector
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: tx
  tx: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  to: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  ok: true
  says: a real completeTransfer with three validator signatures that paid out to its recipient
  for:
  - evidence-2
  - whose
- id: r-today
  replay: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  run: eip8151
  ok: true
  says: under EIP-8151 with nobody migrating the transfer still succeeds
  for:
  - evidence-2
  - justification
- id: r-code
  replay: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  run: eip8151_signer_code
  ok: false
  says: with real code at signer 0x69270b2d the transfer reverts
  for:
  - evidence-2
  - justification
  - what
- id: r-delegated
  replay: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that signer the transfer succeeds
  for:
  - evidence-2
  - what
- id: claim-other
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  data: '0x8392e88b00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000a50ad3a559a10f384a5bb2e27516f63e0b937b1a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000546fe2ac876d37fc42145916595171a1840764fc0000000000000000000000000000000000000000000000000000007581d27b63000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000001a1d6ac5a5c00000000000000000000000000000000000000000000000000000000000000221220c3615efe8ce15699fd139ec7efb8d45fdf33a6afdf49ed4baa33aee9da68b77a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041b61f9981284235218c1b5ee2dc76955c4bffb091f3ea44747daad1e2095e8f7e01bf4c37ea5c2ada013cac2a3a51f5ba96a0f3bccaef5d33947e3c2db42e67e31b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004192a157b211b90ed731664ad668019c0ffe68f94704e1eb8a360682cdc2a9d1873af3f91238eac7df5ac28c52afab82fa582e01a84e263fdb548068f35c3aa0d11c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413e2926d4835cfac17ba6d864dd6484b892ebb7443ad254f5cdce0f15f2b3bf3f0ee9d9a7fe12b9495b081b8b43187b8d32b7618c0e0f661a79aa25bca7fb52941c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  at: 26408260
  reverts_with: tokens can only be claimed by the recipient or relayer
  says: the real transfer's completeTransfer, replayed from an unrelated address the block before it ran, reverts
  for:
  - notes
- id: claim-sender
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  data: '0x8392e88b00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000a50ad3a559a10f384a5bb2e27516f63e0b937b1a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000546fe2ac876d37fc42145916595171a1840764fc0000000000000000000000000000000000000000000000000000007581d27b63000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000001a1d6ac5a5c00000000000000000000000000000000000000000000000000000000000000221220c3615efe8ce15699fd139ec7efb8d45fdf33a6afdf49ed4baa33aee9da68b77a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041b61f9981284235218c1b5ee2dc76955c4bffb091f3ea44747daad1e2095e8f7e01bf4c37ea5c2ada013cac2a3a51f5ba96a0f3bccaef5d33947e3c2db42e67e31b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004192a157b211b90ed731664ad668019c0ffe68f94704e1eb8a360682cdc2a9d1873af3f91238eac7df5ac28c52afab82fa582e01a84e263fdb548068f35c3aa0d11c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413e2926d4835cfac17ba6d864dd6484b892ebb7443ad254f5cdce0f15f2b3bf3f0ee9d9a7fe12b9495b081b8b43187b8d32b7618c0e0f661a79aa25bca7fb52941c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x546fe2ac876d37fc42145916595171a1840764fc'
  at: 26408260
  is: '0x'
  says: the same call from the transfer's own sender succeeds
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  is: 6371869812
  says: the bridge holds 6,371.87 USDT locked for transfers
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  is: 374634872
  says: the bridge holds 374.63 USDC locked for transfers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f2f36a8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), impact funds-locked. The unverified Vortex KOIN
    bridge releases only with ECDSA signatures from 2 of its 3 validators and has no owner or upgrade path, so if
    two validators take real code before being replaced, releases stop for good; the replay shows a transfer failing
    with a validator on code and passing with a delegation. Project empty (only the explorer label names the team).
    The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode quorum (validators*5+10)/9 and validator-mapping checks, 3 validators, quorum/invalid-signature reverts and add/removeValidator selectors settle it; validators are codeless, nonce 0"
  claims: "e3217fc5e5e7b564720b4355d2d698e130ac5128312d5a2f1356be9b8ee686bf"
- who: "CPerezz:lead-01a252b1.Card2f2f36a8, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-other reverts 'only by the recipient or relayer', claim-sender passes; add-two/remove-two show only validator signatures change the set: third-party, users' tokens locked"
  claims: "275d1011d9c652fc4bacd15469af0b0657fe7dfe5ac934e21726ee5056cb3822"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 21 checks and header facts re-ran ok: bytecode shows a 2-of-3 validator quorum, no owner, admin or upgrade selector; only validator signatures change the set, so CRITICAL."
  claims: "fcd61c31799f7175a4a2fb5989ffac00c1182024c31b8b5338d5ff7dac8bd48f"
related: []
---

## What happens

Transfers out of this bridge need ECDSA signatures from two of its three validators. A validator whose account has real code cannot make its signature count; an EIP-7702 delegation keeps working. If two validators move unreplaced, releases stop, and only their own signatures can replace them.

## Evidence

- The [contract code](https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code) needs (validators x 5 + 10) / 9 signatures, two of three, and rejects any signer that is not a validator.
- [A real transfer](https://etherscan.io/tx/0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f) reverts when one of its three signers has real code, and succeeds when that signer has an EIP-7702 delegation.
- [addValidator and removeValidator](https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code) change the validator set when enough validators sign, and the code has no owner or upgrade function.

## Reviewer notes

### Mechanism

The code is not verified; this reads the bytecode and calls at the block. completeTransfer (0x8392e88b), addValidator, removeValidator, the token settings, fee claims, pause and unpause take a bytes[] of signatures. The shared check requires signatures.length >= (validators.length * 5 + 10) / 9, which is 2 with the 3 validators at the block (one signature reverts 'quorum not met'; two invalid ones revert 'invalid signatures'). Each signature is recovered with ecrecover (precompile 0x01, all gas forwarded); the address must be a validator in the mapping (slot 5) not yet counted (slot 6), else the call reverts 'invalid signatures'. So a signature from a validator whose account has real code recovers nothing and makes the call revert; relays must leave it out. With one such validator the other two can still remove or replace it; with two, no call reaches the quorum: releases, validator changes and unpause stop. The bytecode has no owner, admin, ownership or upgrade selector (checks no-owner, no-admin, no-owner-set, no-upgrade), so nothing else can move the tokens it holds. Only the validators' own signatures change the set, which the owner's answer of 2026-12-25 (#5481) does not count as an update by a live admin or owner; the card is CRITICAL. The three validators have no code and nonce 0 at the block. The bridge is not paused.

completeTransfer is gated to the recipient or a relayer; whoever submits it carries the validators' signatures and cannot make them vouch, and only validator signatures change the set, so the amended EIP-8151 does not cover this bridge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a break with nobody migrating: the replay under EIP-8151 succeeds and the recovery forwards all gas, so no fixed gas amount applies.
- Ruled out: an owner or upgrade path: no owner(), admin(), transferOwnership or upgradeTo selector in the bytecode (checks no-owner, no-admin, no-owner-set, no-upgrade), and the address is not a proxy.
- Ruled out: the replay's revert coming from another contract: it is a direct call; the only other contract it touches is the wrapped token this bridge minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: rewritten from re-run checks.
- 2026-12-21: unfixed: third-party on skylenet's second reading (#4157, on #4132): a replayed completeTransfer reverts from another address, passes from its own sender; users' tokens have no exit the validators do not sign.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the validators' own key change is no update by a live admin or owner (R4); no owner or upgrade path exists.
- 2026-12-30: paused since block 26,616,002; only validator signatures end it (#6541).
