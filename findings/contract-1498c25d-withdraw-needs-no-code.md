---
id: contract-1498c25d-withdraw-needs-no-code
format: 2
title: 'A presale buyer whose account has code cannot claim its NERD'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a buyer moves its account to code; then the only call that pays its tokens refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1498c25d289c5bfdf02f3820a6233cf259e7c321"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1498c25d289c5bfdf02f3820a6233cf259e7c321#code
  proxy_of:
  copies: 2
  family: "0x962701460004bceb6e66aecd6e60f7c69fbcc33340a88cd6db8cff6b538d4a4e"
  upgradeable: "no"
  admin: "0xb777aee78f9711d8618458b3e12855d6a5cc3b95"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: sel-claim
  selector: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: claim()
  says: the code has claim()
  for:
  - what
  - evidence-1
- id: plain
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  data: '0x4e71d92d'
  from: '0x8fe9c787995d12b6ef3a9448aa944593dac93c6c'
  is: 0x
  says: an account without code that bought and has not claimed can call claim
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  data: '0x4e71d92d'
  from: '0x8fe9c787995d12b6ef3a9448aa944593dac93c6c'
  override:
    '0x8fe9c787995d12b6ef3a9448aa944593dac93c6c':
      code: '0x00'
  reverts: true
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: past-claim
  tx: '0x26e3db0f74e66e5aa9ff2d10342c8b346c03c26d1f094d6b2803305b9b33c862'
  to: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  ok: true
  says: a past claim, sent to this contract, went through
  for:
  - notes
- id: bought
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: boughtAmount(address)(uint256)
  args:
  - '0x8fe9c787995d12b6ef3a9448aa944593dac93c6c'
  is: 500000000
  says: 0x8fe9c787 paid 500 USDT
  for:
  - evidence-2
  - notes
- id: em-owner
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  data: '0x45941ee0000000000000000000000000ed1273928ba97eed7b49e82c2f39d512d7591112'
  from: '0x8fe9c787995d12b6ef3a9448aa944593dac93c6c'
  reverts_with: 'Ownable: caller is not the owner'
  says: emergency answers only the owner
  for:
  - notes
- id: unclaimed
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: claimed(address)(bool)
  args:
  - '0x8fe9c787995d12b6ef3a9448aa944593dac93c6c'
  is: false
  says: it has not claimed
  for:
  - evidence-2
  - notes
- id: held
  call: '0xed1273928ba97eed7b49e82c2f39d512d7591112'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  is: 24674000000000000000178
  says: the contract holds 24,674 NERD
  for:
  - whose
  - evidence-2
  - notes
- id: bought-2
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'boughtAmount(address)(uint256)'
  args:
  - '0xe6c9cf2185734ad4ce8fda13c753f0b5b61b97f4'
  is: 810000
  says: 'that buyer paid 0.81 USDT'
  for:
  - notes
- id: unclaimed-2
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'claimed(address)(bool)'
  args:
  - '0xe6c9cf2185734ad4ce8fda13c753f0b5b61b97f4'
  is: false
  says: 'that buyer has not claimed'
  for:
  - notes
- id: code-2
  code: '0xe6c9cf2185734ad4ce8fda13c753f0b5b61b97f4'
  is: empty
  says: 'one of the 6 buyers that has not claimed has no code'
  for:
  - notes
- id: plain-2
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xe6c9cf2185734ad4ce8fda13c753f0b5b61b97f4'
  data: '0x4e71d92d'
  is: 0x
  says: 'that buyer can claim today'
  for:
  - notes
- id: coded-2
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xe6c9cf2185734ad4ce8fda13c753f0b5b61b97f4'
  data: '0x4e71d92d'
  override:
    '0xe6c9cf2185734ad4ce8fda13c753f0b5b61b97f4':
      code: '0x00'
  reverts: true
  says: 'the same call is refused once that account has one byte of code'
  for:
  - notes
- id: bought-3
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'boughtAmount(address)(uint256)'
  args:
  - '0xa2b4e930b419101ce7e117e6877d2e65dc0c66b7'
  is: 102000000
  says: 'that buyer paid 102 USDT'
  for:
  - notes
- id: unclaimed-3
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'claimed(address)(bool)'
  args:
  - '0xa2b4e930b419101ce7e117e6877d2e65dc0c66b7'
  is: false
  says: 'that buyer has not claimed'
  for:
  - notes
- id: code-3
  code: '0xa2b4e930b419101ce7e117e6877d2e65dc0c66b7'
  is: empty
  says: 'one of the 6 buyers that has not claimed has no code'
  for:
  - notes
- id: plain-3
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xa2b4e930b419101ce7e117e6877d2e65dc0c66b7'
  data: '0x4e71d92d'
  is: 0x
  says: 'that buyer can claim today'
  for:
  - notes
- id: coded-3
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xa2b4e930b419101ce7e117e6877d2e65dc0c66b7'
  data: '0x4e71d92d'
  override:
    '0xa2b4e930b419101ce7e117e6877d2e65dc0c66b7':
      code: '0x00'
  reverts: true
  says: 'the same call is refused once that account has one byte of code'
  for:
  - notes
- id: bought-4
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'boughtAmount(address)(uint256)'
  args:
  - '0x953d762bc8f9f3043605a77e346d55d50435974d'
  is: 500000000
  says: 'that buyer paid 500 USDT'
  for:
  - notes
- id: unclaimed-4
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'claimed(address)(bool)'
  args:
  - '0x953d762bc8f9f3043605a77e346d55d50435974d'
  is: false
  says: 'that buyer has not claimed'
  for:
  - notes
- id: code-4
  code: '0x953d762bc8f9f3043605a77e346d55d50435974d'
  is: empty
  says: 'one of the 6 buyers that has not claimed has no code'
  for:
  - notes
- id: plain-4
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0x953d762bc8f9f3043605a77e346d55d50435974d'
  data: '0x4e71d92d'
  is: 0x
  says: 'that buyer can claim today'
  for:
  - notes
- id: coded-4
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0x953d762bc8f9f3043605a77e346d55d50435974d'
  data: '0x4e71d92d'
  override:
    '0x953d762bc8f9f3043605a77e346d55d50435974d':
      code: '0x00'
  reverts: true
  says: 'the same call is refused once that account has one byte of code'
  for:
  - notes
- id: bought-5
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'boughtAmount(address)(uint256)'
  args:
  - '0xfde74a4e8562d7af166a831b89b7eac26989d801'
  is: 500000000
  says: 'that buyer paid 500 USDT'
  for:
  - notes
- id: unclaimed-5
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'claimed(address)(bool)'
  args:
  - '0xfde74a4e8562d7af166a831b89b7eac26989d801'
  is: false
  says: 'that buyer has not claimed'
  for:
  - notes
- id: code-5
  code: '0xfde74a4e8562d7af166a831b89b7eac26989d801'
  is: empty
  says: 'one of the 6 buyers that has not claimed has no code'
  for:
  - notes
- id: plain-5
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xfde74a4e8562d7af166a831b89b7eac26989d801'
  data: '0x4e71d92d'
  is: 0x
  says: 'that buyer can claim today'
  for:
  - notes
- id: coded-5
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xfde74a4e8562d7af166a831b89b7eac26989d801'
  data: '0x4e71d92d'
  override:
    '0xfde74a4e8562d7af166a831b89b7eac26989d801':
      code: '0x00'
  reverts: true
  says: 'the same call is refused once that account has one byte of code'
  for:
  - notes
- id: bought-6
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'boughtAmount(address)(uint256)'
  args:
  - '0xb307f8ed103c7ccc4de1bd74f6cba9324ebc66c5'
  is: 1000000
  says: 'that buyer paid 1 USDT'
  for:
  - notes
- id: unclaimed-6
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  fn: 'claimed(address)(bool)'
  args:
  - '0xb307f8ed103c7ccc4de1bd74f6cba9324ebc66c5'
  is: false
  says: 'that buyer has not claimed'
  for:
  - notes
- id: code-6
  code: '0xb307f8ed103c7ccc4de1bd74f6cba9324ebc66c5'
  is: empty
  says: 'one of the 6 buyers that has not claimed has no code'
  for:
  - notes
- id: plain-6
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xb307f8ed103c7ccc4de1bd74f6cba9324ebc66c5'
  data: '0x4e71d92d'
  is: 0x
  says: 'that buyer can claim today'
  for:
  - notes
- id: coded-6
  call: '0x1498c25d289c5bfdf02f3820a6233cf259e7c321'
  from: '0xb307f8ed103c7ccc4de1bd74f6cba9324ebc66c5'
  data: '0x4e71d92d'
  override:
    '0xb307f8ed103c7ccc4de1bd74f6cba9324ebc66c5':
      code: '0x00'
  reverts: true
  says: 'the same call is refused once that account has one byte of code'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "a183c9e931bad4c95789a3de133cc18070148f281ed5dca7e719c4be6bc68cf4"
related: []
---

## What happens

This presale sold NERD for USDT, and claim gives a buyer its tokens, once, in a call that refuses an account with code. 6 of 847 buyers have not claimed. One whose account moves to code first can no longer do so.

## Evidence

- [claim](https://etherscan.io/address/0x1498c25d289c5bfdf02f3820a6233cf259e7c321#code) refuses a caller that has code, and lets the same account through without it.
- [The contract](https://etherscan.io/address/0x1498c25d289c5bfdf02f3820a6233cf259e7c321#code) holds 24,674 NERD. 0x8fe9c787, who paid 500 USDT and has not claimed, can claim today, but not once its account has code.

## Reviewer notes

### Mechanism

claim() answers a buyer that has not claimed and refuses the same account once it has one byte of code. In past claims half of the tokens went to the buyer and half to a vesting contract (transaction 0x26e3db0f). The owner can take a token out with emergency(address), so it could repay a refused buyer by hand; nothing obliges it to.

At the block, 847 accounts bought for 649,999.91 USDT; 6 have not claimed, for 1,603.81 USDT, whose 24,674 NERD at 0.065 USDT is what the contract still holds, and none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none is verified; the functions are named from their selectors, and every claim rests on calls and bytecode checks.
- Executed as read-only calls at the block, for each of the buyers that has not claimed, with and without code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its purchase, claim and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 847 buyers, 6 unclaimed, none with code.
- 2026-12-24: #5097: at 26,690,000, 847 accounts; none has code at 26,699,774.
