---
id: contract-f802f5ef-fixed-signer
format: 2
title: Signed ETH price settlement fails if the reporter's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Reporter-priced settling stops if its account takes real code; the key is fixed, only Chainlink-priced
  settling remains.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  code: bytecode
  code_url: https://etherscan.io/address/0xf802f5ef19a0033c297a26649f2eb54e416a989c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1985
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Keep the reporter key a plain account, or accept Chainlink-priced settlement; the reporter key cannot be
  replaced.
evidence_level: bytecode
checks:
- id: kind
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: '65707269636573'
  says: the code holds the 'prices' kind string it requires of the signed message
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 6008546000855291840180845281905260ff86169284
  says: the signed price path loads slot 8 next to building the ecrecover input (v, r, s)
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 5afa1580156110bf573d6000803e3d6000fd5b505050602060405103516001600160a01b0316146111115760405162461bcd60e51b815260206004820152600f60248201526e2b30b634b230ba34b7b722b93937b9
  says: ecrecover is called with all gas and its result must equal slot 8, else 'ValidationError'
  for:
  - evidence-1
  - justification
  - what
- id: window
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 5b6002548767ffffffffffffffff16101580156111455750610258600254
  says: the price timestamp must lie within 600 seconds after the expiry in slot 2
  for:
  - what
- id: bogus
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x759947c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000615ffae400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000d09dc3000000000000000000000000000000000000000000000000000000000000000006707269636573000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000034554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: ValidationError
  says: 'any caller reaches the check: an ETH price in the window with a signature that is not the reporter''s is
    refused'
  for:
  - evidence-1
  - what
- id: reporter
  storage: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  slot: '0x8'
  is: '0x000000000000000000000000fceadafab14d46e20144f48824d0c09b1a03f2bc'
  says: the reporter key in slot 8
  for:
  - evidence-2
- id: nowrite
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 600880546001600160a01b0319
  absent: true
  says: the address-write idiom for slot 8 is absent (it is present for the validator, slot 11)
  for:
  - action
  - evidence-1
  - justification
- id: keycode
  code: '0xfceadafab14d46e20144f48824d0c09b1a03f2bc'
  is: empty
  says: the reporter account has no code at the block
  for:
  - evidence-2
- id: keynonce
  nonce: '0xfceadafab14d46e20144f48824d0c09b1a03f2bc'
  is: 0
  says: the reporter key has sent no transaction; it signs off chain
  for:
  - evidence-2
- id: other
  call: '0x9b8eb8b3d6e2e0db36f41455185fef7049a35cae'
  fn: reporter()(address)
  args: []
  is: '0xfCEAdAFab14d46e20144F48824d0C09B1a03F2BC'
  says: another price feed contract names the same key as its reporter
  for:
  - evidence-2
- id: settleok
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x0118320300000000000000000000000000000000000000000000000000000000b2d05e00'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: 0x
  says: the owner can settle the expired round by hand at the block
  for:
  - notes
- id: settleothers
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x0118320300000000000000000000000000000000000000000000000000000000b2d05e00'
  from: '0xb8dd07ef9ed7090cce388d9d2772b1291265e72f'
  reverts_with: Not Owner
  says: other callers cannot settle by hand
  for:
  - notes
- id: expiry
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: expiry()(uint256)
  args: []
  is: '1633680000'
  says: the current round expired on 2021-10-08
  for:
  - what
- id: epoch
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: epoch()(uint256)
  args: []
  is: '1'
  says: the vault is in its first round
  for:
  - what
- id: unsettled
  storage: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  slot: '0xf3794665d3af9b6fb6f858b70185898134f96768ef31c325d52e04f0ac195a4d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: round 1's settled price (mapping at slot 24, key 1) is zero
  for:
  - what
- id: deposit
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: queuedDeposit(address)(uint256)
  args:
  - '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: '1000000000000000000'
  says: the owner account deposited 1 WETH
  for:
  - whose
- id: total
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: totalDeposit(uint256)(uint256)
  args:
  - '1'
  is: '1000000000000000000'
  says: the round's total deposit is that 1 WETH
  for:
  - whose
- id: premium
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: premiumPaid(uint256)(uint256)
  args:
  - '1'
  is: '100000000000000000'
  says: the maker paid a 0.1 WETH premium for round 1
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  is: '1100000000000000000'
  says: the vault holds 1.1 WETH
  for:
  - whose
- id: anyone-settles
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x9d02ccbe'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: any caller can run the Chainlink fallback settle of the expired round at the block without reverting
  for:
  - action
  - justification
  - what
- id: fallback-guard
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 5b600254611abf90610e10613226565b4211611b0d57
  says: the fallback's only guard is block.timestamp > expiry (slot 2) + 3600; no CALLER check before it
  for:
  - what
- id: fallback-settles
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 5b611aae611b186129f2565b6002546126d756
  says: the fallback reads the Chainlink price (0x29f2) and calls the same settle routine 0x26d7 with ts = expiry
  for:
  - action
  - justification
  - what
- id: chainlink-feed
  storage: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  slot: '0x0'
  is: '0x0000000000000000000000005f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  says: slot 0, the feed the fallback calls, is the Chainlink ETH/USD aggregator
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f802f5ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: anyone, not only the owner, can settle an expired round: 0x9d02ccbe (no caller check)
    settles with the Chainlink ETH/USD price once expiry + 1 hour has passed; the card should say so; action: no
    hand settlement by the owner is needed; the permissionless Chainlink fallback already settles the round (a notice
    whose action is at most ''rely on the Chainlink fallback''); justification: should name the permissionless Chainlink
    fallback, not the owner''s manual settle, as why it stays information (the card was edited after this answer)'
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified WETH options vault: a signed ETH price settles an expired round only if ecrecover
    returns the reporter key in slot 8, which no code path writes (bytecode). Re-rated LOW -> INFORMATIONAL (PQ-17
    notice): nothing breaks unless the reporter moves to real code. The refuter showed a permissionless Chainlink
    fallback (0x9d02ccbe, from expiry + 1 hour); the reader added its checks and rewrote the card around it. A first
    verify_card check read that fallback as the same act; it settles on other terms (the feed''s price, later),
    a different act by verify_card.md, so the card now says so and the second check accepted it.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Checks recover/compare/nowrite and the bogus call show a fixed slot-8 key gating the signed price path; the Chainlink fallback settles on other terms (price, +3600 s), so the card stands as PQ-17."
  claims: "fa3f3a79e1b82d6653ebbda6985ca7ccbbf857caad5d51c942d316af46dcb71f"
related: [contract-f802f5ef-rotate-signer-before-migrating]
---

## What happens

Anyone can settle this WETH vault's expired round with an ETH price signed by a fixed reporter key, checked with ECDSA. If the reporter's account takes real code, that fails; rounds then settle only at Chainlink's price, an hour after expiry. Round 1 expired in October 2021 and is unsettled.

## Evidence

- [The code](https://etherscan.io/address/0xf802f5ef19a0033c297a26649f2eb54e416a989c#code) recovers the signer of a 'prices' message and reverts with "ValidationError" unless it is the stored reporter key, which no function writes.
- [The reporter key](https://etherscan.io/address/0xfceadafab14d46e20144f48824d0c09b1a03f2bc) has no code and has sent no transaction; another price feed contract names it as its reporter.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x759947c9 takes (bytes message, bytes signature), with no caller check. It decodes the message as (string kind, uint64 timestamp, string key, uint64 value), requires kind 'prices' and key equal to the asset in slot 7 ('ETH', else 'Asset mismatch'), decodes the signature as (r, s, v), hashes the message with the Ethereum Signed Message prefix, calls ecrecover with all gas (GAS, STATICCALL at 0x10ad) and requires the result to equal slot 8 (getter 0xe4e06008), else 'ValidationError'. It then requires the price timestamp to lie in [expiry, expiry + 600 s) ('InvalidTimestamp') and settles the round's strike (0x26d7: block time past expiry, round not yet settled). Slot 8 is only ever read in the runtime code (0x855 getter, 0x1062); no SSTORE writes it and there is no DELEGATECALL, so the key is fixed. At the block expiry is 2021-10-08, epoch 1, and round 1's settled price is zero, so a reporter-signed price stamped in that window still settles it. Without a signature, any caller can settle through 0x9d02ccbe once block time passes expiry + 3600 s: it reads the Chainlink ETH/USD feed in slot 0 and calls the same settle routine 0x26d7. The owner (slot 10, 0x4a4c...9cc7, no code) can also settle by hand with settleStrike_MM (0x01183203), which refuses others.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the ecrecover call forwards all gas (GAS before STATICCALL at 0x10ad), so nothing breaks with nobody migrating.
- Ruled out: An ERC-1271 or code-size branch for the reporter: none; the recovered address is compared with slot 8 directly.
- Ruled out: A setter for slot 8: no PUSH1 0x08 before an SSTORE, and the address-write idiom used for the validator slot 11 is absent for slot 8.
- Ruled out: Path closed for good: round 1 is unsettled and the check is on the message's timestamp, not the block's, so the path is open at the block to anyone holding such a signed price.
- Ruled out: The validator key (slot 11) on the round-opening path is a separate card on this address (rotate-signer-before-migrating).
- Ruled out: Another path for the same act: the Chainlink fallback 0x9d02ccbe settles on other terms (the feed's price, from expiry + 1 hour) rather than the reporter's signed price stamped within 600 s of expiry, so it is a different act, not a replacement.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
