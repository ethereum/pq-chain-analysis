---
id: contract-e080079a-rotate-signer-before-migrating
format: 2
title: 'Gateway users cannot withdraw if its one validator''s account takes code'
status: candidate
severity: CRITICAL
justification: 'Users submit the validator''s signature; a validator with code cannot vouch there, and only validators add one.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  code: bytecode
  code_url: https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
value:
  usd: 21901
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Add a replacement validator with addValidator, then remove the old key, before its account moves to real
  code.
evidence_level: bytecode
checks:
- id: sel-add
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: addValidator(address,uint8[],bytes32[],bytes32[])
  says: the code has addValidator taking a list of signatures
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-rm
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: removeValidator(address,uint8[],bytes32[],bytes32[])
  says: the code has removeValidator taking a list of signatures
  for:
  - action
  - evidence-1
  - what
- id: sel-deposit
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: depositERC20(uint256,address)
  says: users deposit tokens into the gateway
  for:
  - what
  - whose
- id: str-sig
  bytecode: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  has: 4e6f74207369676e656420627920656e6f7567682076616c696461746f7273
  says: the code holds the revert text 'Not signed by enough validators'
  for:
  - evidence-1
  - what
- id: numv
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: numValidators()(uint256)
  is: 1
  says: one validator is listed
  for:
  - evidence-2
  - justification
  - what
- id: isval
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: checkValidator(address)(bool)
  args:
  - '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: true
  says: 0x8efd82f0 is a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: valslot
  storage: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  slot: '0xbe53b25f8adc1be288f3aa8d92594aa4ebd57f760e4b0a4a102f2ac784b7c210'
  is: 1
  says: 0x8efd82f0 is set in the validators mapping
  for:
  - evidence-2
- id: vnonce
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: nonce()(uint256)
  is: 0
  says: no signed validator change has ever run
  for:
  - what
- id: vcode
  code: '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: empty
  says: the validator has no code at the block
  for:
  - evidence-2
  - what
- id: bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  is: 34576917430000000000
  says: the gateway holds about 34.6 BNB tokens
  for:
  - whose
- id: no-1271
  bytecode: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: add-open
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: addValidator(address,uint8[],bytes32[],bytes32[])
  args:
  - '0x0000000000000000000000000000000000000001'
  - - 27
  - - '0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be'
  - - '0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a'
  reverts_with: Not signed by enough validators
  says: addValidator from any sender gets to the validator-signature count
  for:
  - what
- id: wd-eth
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawETH(uint256,bytes)
  args:
  - 1
  - '0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b'
  from: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  reverts_with: Message not signed by a validator
  says: an ETH withdrawal, even by the owner, needs a signature that recovers to a validator
  for:
  - justification
  - what
- id: wd-erc20
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC20(uint256,bytes,address)
  args:
  - 1
  - '0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b'
  - '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  reverts_with: Message not signed by a validator
  says: a token withdrawal needs a signature that recovers to a validator
  for:
  - justification
  - what
- id: sel-wd721x
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC721X(uint256,uint256,bytes,address)
  says: NFT withdrawals take a signature too
  for:
  - what
- id: owner
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: owner()(address)
  is: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  says: the owner, whose call above still needs a validator signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e080079a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: omits that every withdrawal needs a signature from a listed validator; the card should
    say deposits leave only on that validator''s signature.; impact: funds-locked, not liveness: if the validator
    migrates unprepared, no withdrawal or validator change can pass and the owner has no other exit for the deposits.
    (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Loom-style token gateway (unverified code, the same design as the gateway 0x223ca78d, with
    the same validator 0x8efd82f0): it lists one validator, changes the list only on validators'' ECDSA signatures,
    and every withdrawal needs a signature that recovers to a listed validator. If that validator takes real code,
    nothing passes: a migration notice (PQ-17), INFORMATIONAL (a row added in review). The second refuter (the first
    stopped without an answer) objected that the card left out the withdrawals and that the impact is funds-locked,
    with calls showing that ETH and token withdrawals revert without a validator''s signature even from the owner;
    the reader agreed, rewrote the justification and What happens with those checks, set impact funds-locked, and
    dropped the author''s open question that this answers. Unlike 0x223ca78d, this gateway''s token withdrawal accepts
    a transfer that returns no data (read from the bytecode), so its 34.6 BNB can still leave. A candidate: unverified
    code, and whether the gateway is still operated stays an open question.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four withdrawals require validators[signer] (slot 3), held only by 0x8efd82f0 (no code); addValidator lets it add a successor; no owner withdrawal or ERC-1271 path exists."
  claims: "4dffb641908f61dd1314faa956b1a6ed7215ec716587ab2243c320b79ecee5be"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "b052dbd3b29ea650806465cfb5d93aa4647df5d388ecfb39dfb512537fa0c02e"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "1932a22351cda2a51663f1d8e52702e0622763add042b306b29c532cf95c797f"
related: []
---

## What happens

This gateway pays every withdrawal, whoever calls, only on an ECDSA signature of a listed validator; it lists one, and changes the list only on validators' signatures. If that validator's account takes real code, it recovers nothing in a user's withdrawal, so withdrawals stop. EIP-7702 still works.

## Evidence

- [Code](https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code) has addValidator and removeValidator, which check validator signatures.
- [The validator](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75) is the only one listed and has no code.

## Reviewer notes

### Mechanism

Unverified code. Selectors show a Loom-style transfer gateway: depositERC20, withdrawETH/ERC20/ERC721(amount, signature), addValidator/removeValidator(validator, v[], r[], s[]), checkValidator, numValidators, nonce. The bytecode holds the strings 'Not enough votes' and 'Not signed by enough validators' of a threshold check that recovers each (v,r,s) with ecrecover and requires the signer to be in the validators mapping (slot 3). Slot 4 holds 0x0403 (threshold 3/4 in Loom's layout), numValidators is 1, nonce is 0 (no validator change ever). The validator 0x8efd82f0 is listed (mapping slot = 1) and is an EOA with no code. The owner 0x620118ad (deployer, EOA) is reported by checkValidator as a validator too. withdrawETH and withdrawERC20 revert 'Message not signed by a validator' on a signature that does not recover to a listed validator, also when the owner calls; withdrawERC721X takes a signature too. Unlike the gateway 0x223ca78d, withdrawERC20 here accepts a token transfer that returns no data, so the BNB it holds can be withdrawn with a validator's signature. Amended text: the withdrawal accepts any sender, the owner included (wd-eth); the validator's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature selector in the code.
- Ruled out: a proxy: no upgrade selector; the tool reads it as not upgradeable.

### Questions

- The last recovery known is at block 21,321,962 and the address had no calls in the 90 days to the block; is the gateway still operated?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
