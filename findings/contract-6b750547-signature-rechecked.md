---
id: contract-6b750547-signature-rechecked
format: 2
title: Swap providers can lose a claim if the user moves to real code mid-swap
status: candidate
severity: HIGH
justification: A user who takes real code mid-swap voids the release a provider claims with; the live owner can upgrade.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b75054748bd46fc33999d2062696209fc159456'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b75054748bd46fc33999d2062696209fc159456#code
  proxy_of: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x00c8b032c76bc8e669ce43b2ba03705fd52a8ede'
value:
  usd: 17
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Upgrade executeSwap to accept a release from an initiator whose account has real code, or stop new swaps
  here.
evidence_level: bytecode
checks:
- id: sel-exec
  selector: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  fn: executeSwap(uint256,bytes32,bytes32,uint8,address,bool)
  says: the implementation has executeSwap, the provider's claim with the user's release signature
  for:
  - evidence-1
  - justification
  - what
- id: sel-post
  selector: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  fn: postSwap(uint256,bytes32,bytes32,uint8,uint200)
  says: the implementation has postSwap, which posts a user's signed swap and stores its initiator
  for:
  - what
- id: sel-cancel
  selector: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  fn: cancelSwap(uint256)
  says: the implementation has cancelSwap, which returns a posted swap
  for:
  - what
- id: sel-upgrade
  selector: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  fn: upgradeTo(address)
  says: the implementation has upgradeTo
  for:
  - action
  - evidence-2
- id: bc-invalid
  bytecode: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  has: 496e76616c6964207369676e6174757265
  says: a recovered address that does not match the expected initiator reverts with 'Invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: bc-locked
  bytecode: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  has: 53776170206973207374696c6c206c6f636b6564
  says: cancelSwap refuses before the swap's expiry with 'Swap is still locked'
  for:
  - what
- id: bc-gasall
  bytecode: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  has: 855afa
  says: the recovery calls forward all remaining gas (GAS then STATICCALL)
  for:
  - evidence-1
- id: no-fixed-gas
  bytecode: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  has: 610bb8
  absent: true
  says: no constant 3,000 gas amount is pushed in the code
  for:
  - notes
- id: no-1271
  selector: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 query for initiators with code
  for:
  - notes
- id: no-1271-legacy
  selector: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 query either
  for:
  - notes
- id: gate
  bytecode: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  has: 606c5461010090046001600160a01b0316336001600160a01b031614612109
  says: the upgrade path requires the caller to equal the address kept in slot 0x6c (shifted one byte), else 'Unauthorized'
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: owner
  storage: '0x6b75054748bd46fc33999d2062696209fc159456'
  slot: '0x6c'
  is: '0x000000000000000000000000c8b032c76bc8e669ce43b2ba03705fd52a8ede01'
  says: the owner kept in slot 0x6c is 0x00c8b032c76bc8e669ce43b2ba03705fd52a8ede
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x00c8b032c76bc8e669ce43b2ba03705fd52a8ede'
  is: 9
  says: the owner has sent 9 transactions
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x00c8b032c76bc8e669ce43b2ba03705fd52a8ede'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: tokens
  call: '0x6b75054748bd46fc33999d2062696209fc159456'
  fn: supportedTokens()(address[])
  is:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: USDT and USDC are supported for swaps at the block
  for:
  - what
- id: fee
  call: '0x6b75054748bd46fc33999d2062696209fc159456'
  fn: mesonFeeCollected(uint8)(uint256)
  args:
  - 1
  is: 12007000
  says: 12.007 USDT of collected fees are recorded
  for:
  - notes
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b75054748bd46fc33999d2062696209fc159456'
  is: 12007000
  says: the address holds 12.007 USDT, equal to the collected fees
  for:
  - notes
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b75054748bd46fc33999d2062696209fc159456'
  is: 5000000
  says: the address holds 5 USDC
  for:
  - notes
  - whose
- id: posted-swap
  call: '0x6b75054748bd46fc33999d2062696209fc159456'
  fn: getPostedSwap(uint256)(address,address,bool)
  args:
  - '0x4c4b40c8f00000000033cd65dc00002dc6c00063062b57026601003c02'
  is:
  - '0xe976cc107d1bbde1ba146d08b58a6947225f49e8'
  - '0x13b0a18505a7c03aae841c527ecbe72836275e54'
  - false
  says: a posted swap of 5 USDC is stored for initiator 0xe976cc107d1bbde1ba146d08b58a6947225f49e8 (expired in August 2022)
  for:
  - whose
  - what
  - notes
- id: cancel-swap
  call: '0x6b75054748bd46fc33999d2062696209fc159456'
  fn: cancelSwap(uint256)()
  args:
  - '0x4c4b40c8f00000000033cd65dc00002dc6c00063062b57026601003c02'
  from: '0x0000000000000000000000000000000000001234'
  is: '0x'
  says: cancelSwap succeeds at the block and returns the posted 5 USDC to its initiator
  for:
  - whose
  - notes
- id: bc-chain
  bytecode: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  has: 53776170206e6f7420666f72207468697320636861696e
  says: 'a swap is tied to its chains: the code refuses one ''not for this chain'''
  for:
  - what
- id: coin
  call: '0x6b75054748bd46fc33999d2062696209fc159456'
  fn: getShortCoinType()(bytes2)
  is: '0x003c'
  says: this contract identifies its chain as Ethereum (0x003c), one of the chains a swap names
  for:
  - what
- id: sel-release
  selector: '0xcb91d10796bb55eac5c048c4de6f660a94acc7a9'
  fn: release(uint256,bytes32,bytes32,uint8,address,address)
  says: the implementation also has release, which pays a recipient on a swap's target chain against the user's
    signed release
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b750547, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: Early Meson-style swap proxy (unverified, bytecode): no stored signer; each swap''s initiator signature
    is recovered with ECDSA and checked again by executeSwap after a provider has paid on the target chain, so a
    user whose account takes real code before that claim makes it fail and can later cancel the swap back: moved
    to signature-rechecked (PQ-15). cancelSwap only after expiry; no pause. The live owner (slot 0x6c, 9 txs) can
    upgrade: LOW. 5 USDC and 12.007 USDT fees held; whose and project stay questions. Candidate. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Early Meson-style swap proxy (unverified, bytecode): no stored signer; each swap's initiator signature is recovered with ECDSA and checked again by executeSwap after a provider has paid on the targ..."
  claims: "0874567b0173bc3e6c3bd3c64a7bdb861520073269a43683f72a2a4a668b03a4"
- who: "skylenet:T-01a2880a-6cd6-7002-ae2d-5d9f6d66c435, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSwap recovers the release signature and requires the stored initiator (no ERC-1271, all gas); a user with real code voids the claim, and the live owner can upgrade."
  claims: "69710c3cd30e8c21d81b1caa331fa20573c7df22ae52ec55c04863f1417fbcd5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSwap needs the stored user's release signature; only that user's code could vouch, which the provider cannot make it do. The payment on the other chain is a question, not a claim."
  claims: "79fe0aceddd494bdf8e8a08d6718e38baef5e1a14447929b1bc55b47ff8964ab"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "c397f2e269fd98f07ae5a66035a960071ae068600dcf551a913f2eecaed15240"
related: []
---

## What happens

Users post stablecoin swaps here; a provider claims the posted funds with the user's signed release. If the user takes real code first, the claim fails, and after expiry the swap returns to the user. Neither amended rule helps: only the user's code can vouch; warming it only cuts the price.

## Evidence

- [executeSwap](https://etherscan.io/address/0xcb91d10796bb55eac5c048c4de6f660a94acc7a9#code) recovers the release signature and requires it to match the user stored when the swap was posted.
- [The owner](https://etherscan.io/address/0x00c8b032c76bc8e669ce43b2ba03705fd52a8ede), an account that has sent transactions, can upgrade the code.

## Reviewer notes

### Mechanism

Unverified implementation 0xcb91…c7a9 behind an EIP-1967 proxy; read from its bytecode and a decompiler's reading. postSwap(encodedSwap, r, s, v, postingValue) recovers a request signature and requires it to equal the initiator packed in postingValue (bits above 40), then stores postingValue in the posted-swap map (slot 0x6a) and pulls the tokens. executeSwap(encodedSwap, r, s, v, recipient, depositToPool) reads the posted value, recovers the release signature (EIP-191 or typed, with a TRON variant) and requires it to equal the stored initiator ('Invalid signature'), then credits the swap's amount to the bonded provider. cancelSwap(encodedSwap) works only after the swap's expiry ('Swap is still locked') and returns the posted amount. By the design, the provider has paid the recipient on the target chain against the same release before it calls executeSwap; no read on this chain shows it. Under EIP-8151 the recovery returns no address once the initiator's account has real code, so executeSwap reverts and the posted funds go back on cancel. upgradeTo and upgradeToAndCall require the caller to equal the address in slot 0x6c (shifted one byte), 0x00c8…8ede, an account with nonce 9 and no code. Supported tokens at the block: USDT and USDC.

Rated HIGH (R4, the owner, 2026-12-25): the provider loses its claim without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for initiators with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a fixed gas amount: the recovery calls forward all gas (GAS before STATICCALL) and no PUSH2 3000 appears in the code.
- Ruled out: a loss on the target-chain side here: if a user takes real code after a provider locks, release fails and the provider gets its funds back with unlock after the lock period.
- Whose: the 5 USDC held is a posted swap of 5 USDC (expired August 2022) stored for initiator 0xe976cc107d1bbde1ba146d08b58a6947225f49e8; the 12.007 USDT is collected fees: mixed.
- Project left empty: no verified source line or chain read names the team.

### Questions

- Has the provider always paid the user on the target chain when it claims here? If so, the provider bears the loss. The code here only shows the claim; the payment is on another chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed (#3520).
- 2026-12-22: #4646: says why the amended EIP-8151 does not help. The payment on the other chain left the shown text, as the lead asked (#3537), and is a question now: back to candidate. Rating unchanged.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the provider loses its claim without the update.

