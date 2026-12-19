---
id: contract-ec5cf82b-rotate-signer-before-migrating
format: 2
title: Owner-signed token claims stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  code: bytecode
  code_url: https://etherscan.io/address/0xec5cf82b0f84f295f31a2736df2bc55f724579f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: executed
checks:
- id: claimok
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0x53dfbe71000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a8a9c7e4b55e55270bc67e6808653235ab44a031e182161be96e59976088829804039aa2ee6cf159e206d57c1616f8c99485dc404bfa0964f616e5e671a0b21d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0xec5cf82b0f84f295f31a2736df2bc55f724579f4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  is: 0x
  says: with the owner slot set to a test key, a claim of 1 USDT signed by that key succeeds
  for:
  - evidence-1
  - justification
  - what
- id: claimbad
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0x53dfbe71000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041cad7374fc96437d2f5e15f6edf27fcd4e227181c4a5ef189a3d9aa6cb1521bc23f0c6ceaee7c5d8997a5aadfafeb3edee33b75e4ffb265f15e167dd13ebaa7b11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0xec5cf82b0f84f295f31a2736df2bc55f724579f4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  reverts_with: INVALID_SIGNATURE
  says: the same claim signed by another key reverts
  for:
  - evidence-1
  - justification
  - what
- id: over
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0x53dfbe71000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000a7295300000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411258cc54f5993d0cfc733c5abfffaa3b55777ae229e117f260b110ac28d69f9911f2501e0e9e4b3bd09f776f8a63d5847bfa5525b96a7e22af54f1720d75f1001c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0xec5cf82b0f84f295f31a2736df2bc55f724579f4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  reverts_with: 'SafeERC20: low-level call failed'
  says: a signed claim above the USDT balance fails in the token transfer, so the claim moves tokens
  for:
  - evidence-1
  - what
- id: precompile
  bytecode: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - what
- id: no1271
  selector: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: paused
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: owner
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  fn: owner()(address)
  is: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  says: the owner whose signature counts
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: rotate
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0xf2fde38b00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  is: 0x
  says: the owner can hand ownership to another key with transferOwnership
  for:
  - action
  - evidence-2
  - justification
- id: rotatenot
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0xf2fde38b00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: no other account can transfer ownership
  for:
  - evidence-2
- id: pausectl
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  is: 0x
  says: the owner can pause claims with setPaused
  for:
  - evidence-2
- id: ownerpay
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0xac523a04000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  is: 0x
  says: the owner can pay out 1 USDT by direct call, without a signature
  for:
  - what
- id: rescue
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0x0d75c781000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000007379f91cf341a60cf8adbd320aee8f537efda4630000000000000000000000000000000000000000000000000000000000a72952'
  from: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  is: 0x
  says: the owner can withdraw the whole USDT balance with rescueCoin
  for:
  - evidence-2
  - whose
- id: rescuenot
  call: '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  data: '0x0d75c781000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000007379f91cf341a60cf8adbd320aee8f537efda4630000000000000000000000000000000000000000000000000000000000a72952'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: no other account can withdraw it
  for:
  - evidence-2
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec5cf82b0f84f295f31a2736df2bc55f724579f4'
  is: 10955090
  says: the contract holds 10.95 USDT
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x7379f91cf341a60cf8adbd320aee8f537efda463'
  min: 10
  says: the owner account has sent transactions, so its key is live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec5cf82b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: a claim pays tokens only with the owner''s ECDSA signature (ecrecover
    with all gas, no ERC-1271 in either compiled form), backed by executed calls with the owner slot set to a test
    key (good pays, bad reverts INVALID_SIGNATURE). The owner, an account without code with nonce 10 or more, can
    rotate with transferOwnership, pause, pay out directly and withdraw the 10.95 USDT, so this is an INFORMATIONAL
    migration notice (PQ-17), not a rated voucher. Re-rated from LOW; whose is operator. Reader correction after
    the pre-filing check: added a check of the owner''s nonce. Author and refuter agree (the refuter weighed PQ-19
    and kept PQ-17).'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimok/claimbad/over, precompile and no1271 show the owner-signed claim; paused false states it live; rotate/rescue show a live owner (ownercode, ownernonce min 10) can rotate first."
  claims: "33f1b6ddf56b21404b01d5bcb214148473799706355cac24c247234d28fdf1f4"
related: []
---

## What happens

It pays out tokens to callers who present a payout signed with its owner's ECDSA key, and claims are not paused. If the owner's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working, and the owner can still pay out directly.

## Evidence

- [Contract](https://etherscan.io/address/0xec5cf82b0f84f295f31a2736df2bc55f724579f4#code): a claim signed by the owner's key pays out; the same claim signed by another key reverts with INVALID_SIGNATURE.
- [Owner](https://etherscan.io/address/0x7379f91cf341a60cf8adbd320aee8f537efda463) is an account without code; it alone can transfer ownership, pause claims or withdraw the USDT held.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x53dfbe71(uint256 id, address token, uint256 amount, address to, uint256 deadline, bytes sig) reverts when the paused flag (slot 0, bit 160) is set or the deadline has passed, hashes abi.encodePacked(msg.sender, id, token, amount, to, deadline), adds the Ethereum Signed Message prefix and recovers it with the ecrecover precompile (staticcall to address 1 with all gas). It requires the recovered address to equal owner (slot 0), else INVALID_SIGNATURE; it then marks the id used (ALREADY_BEGAN) and transfers amount of token to `to` with SafeERC20. Executed with the owner slot overridden to a test key: a good signature succeeds, another key's reverts, an amount above the balance reverts in the transfer. The owner (an account without code, nonce 10) can call transferOwnership, setPaused, 0xac523a04 (pay out by id without a signature) and rescueCoin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: selector 0x1626ba7e is absent; the only EXTCODESIZE is SafeERC20's check of the token.
- Ruled out: A fixed gas amount: the precompile call forwards GAS, so the higher recovery price breaks nothing.
- Ruled out: A rated voucher finding: the owner can take back what a claimer holds without migrating, by pausing claims or withdrawing the tokens with rescueCoin.
- Ruled out: A proxy or implementation: the address runs its own code, has its owner set and holds USDT.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
