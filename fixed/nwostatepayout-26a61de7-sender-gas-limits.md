---
id: nwostatepayout-26a61de7-sender-gas-limits
format: 2
title: NWOStatePayout claims estimated before EIP-8151 run out of gas after it
status: candidate
severity: LOW
justification: Each claim's limit is its own estimate, at most 1,167 spare; one estimated before EIP-8151 and mined
  after fails.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  name: NWOStatePayout
  code: verified
  code_url: https://etherscan.io/address/0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f125e835bbc9bbb77607c66de6d0d32339b936c'
value:
  usd: 108
  whose: operator
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Have the claim flow add 3,100 gas to each claim's estimate, or re-estimate after EIP-8151 activates; never
  send an earlier estimate.
evidence_level: executed
checks:
- id: claim-act
  source: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  file: NWOStatePayout.sol
  line: 81
  has: require(hasActivated[msg.sender], "Activation required");
  says: only an account that paid the activation fee can claim
  for:
  - what
- id: claim-rec
  source: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  file: NWOStatePayout.sol
  lines:
  - 112
  - 113
  has: require(signer == backendSigner, "Invalid signature");
  says: the recovered address must be the stored backend signer
  for:
  - evidence-3
  - what
- id: rec
  source: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  file: NWOStatePayout.sol
  line: 272
  has: return ecrecover(ethSignedMessage, v, r, s);
  says: the claim signature is recovered with the plain ecrecover
  for:
  - evidence-3
  - what
- id: signer
  call: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  fn: backendSigner()(address)
  args: []
  is: '0x61d966e1a54ff9c6b4cd083b5ec968b366850f65'
  says: the backend signer is 0x61d966e1
  for:
  - what
- id: signer-code
  code: '0x61d966e1a54ff9c6b4cd083b5ec968b366850f65'
  is: empty
  says: the backend signer has no code
  for:
  - what
- id: gas-all
  bytecode: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  has: 80840390855afa
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - action
  - justification
  - what
- id: tx-first
  tx: '0x1c604253cdaa619039c87d7e9f2d2097626b295ef8ac294b3a7caf4121056f3b'
  to: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  ok: true
  says: 'the first claim found, block 24,452,746: limit 195,550, least that passes 194,383 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: tx-min
  tx: '0x4f66385f96152241e00774356cbdc204ba1d5ddb2e643266ea1e2c089defab86'
  to: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  ok: true
  says: 'a claim by 0x120b4efe, block 24,608,879: limit 143,626, least that passes 143,071 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-last
  tx: '0x0a671de37b163c94e8bf81fc412122f2d7948d182cb80930a5fe6c5c68a15236'
  to: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  ok: true
  says: 'a claim by 0x04772180, block 26,396,898: limit 160,966, least that passes 160,207 (eth_call bisect)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-top
  tx: '0xc836efd1f831bf91e2dd406a278074de57472806397db72eec050c1bd8a8b753'
  to: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  ok: true
  says: '0x04772180''s first of 34 claims, block 24,564,019: limit 160,966, least that passes 160,207'
  for:
  - action
  - what
- id: r-today
  replay: '0x0a671de37b163c94e8bf81fc412122f2d7948d182cb80930a5fe6c5c68a15236'
  run: today
  ok: true
  says: the claim succeeds when replayed under today's rules
  for:
  - evidence-1
  - justification
- id: r-8151
  replay: '0x0a671de37b163c94e8bf81fc412122f2d7948d182cb80930a5fe6c5c68a15236'
  run: eip8151
  ok: false
  says: the same claim runs out of gas under EIP-8151 with its sender's limit
  for:
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  is: '60000000000000000'
  says: the contract holds 0.06 ETH
  for:
  - whose
- id: fees
  call: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  fn: accumulatedFees()(uint256)
  args: []
  is: '60000000000000000'
  says: all 0.06 ETH is activation and platform fees the contract keeps
  for:
  - whose
- id: withdraw
  source: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  file: NWOStatePayout.sol
  lines:
  - 171
  - 177
  has: '(bool success, ) = payable(feeRecipient).call{value: amount}("");'
  says: the owner withdraws the fees to the fee recipient
  for:
  - whose
- id: feerec
  call: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  fn: feeRecipient()(address)
  args: []
  is: '0x4f125e835bbc9bbb77607c66de6d0d32339b936c'
  says: the fee recipient is the owner 0x4f125e83
  for:
  - whose
- id: owner
  call: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  fn: owner()(address)
  args: []
  is: '0x4f125e835bbc9bbb77607c66de6d0d32339b936c'
  says: the owner is 0x4f125e83
  for:
  - notes
- id: owner-nonce
  nonce: '0x4f125e835bbc9bbb77607c66de6d0d32339b936c'
  is: 2829
  says: 'the owner account is live: nonce 2,829 at the block'
  for:
  - notes
- id: unpaused
  call: '0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-26a61de7, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-2/justification: each claim''s limit is that claim''s own estimate (limit minus calldata
    gas is one constant per storage shape: 0x3b10ba94/0xf336d6d7/0x8580ebd5 have limits 160,966/160,954/160,942
    for calldata gas 2,420/2,408/2,396), so a claim estimated after activation carries the 3,100; only claims estimated
    before EIP-8151 and mined after it fail. Narrow them, e.g. title ''NWOStatePayout claims estimated before EIP-8151
    run out of gas after it''; what-2 ending ''each limit is estimated (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: NWOStatePayout: claim recovers the backend signer (cold, +3,100) with no fixed gas; all 71 claims
    since 2026-02-14 (19 senders) had limits 555-1,167 above the least that passes (count and four bisects confirmed
    by the refuter). Each limit is a per-claim estimate, so the card is narrowed to claims estimated before EIP-8151
    and mined after (as for the Ripple MultiSign cards). LOW PQ-18, liveness, candidate, whose operator (fees).
    Refuter''s title, justification, what-2, action and check-text fixes applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

NWOStatePayout pays STATE on a claim its backend key signed, recovered with no fixed gas amount. All 71 claims since 14 February 2026, by 19 senders, set limits 555 to 1,167 above the least that passes; each is estimated per claim, so one estimated before EIP-8151 and mined after fails.

## Evidence

- [A claim by 0x04772180](https://etherscan.io/tx/0x0a671de37b163c94e8bf81fc412122f2d7948d182cb80930a5fe6c5c68a15236) on 2026-11-12 set a limit 759 above the least that passes; replayed under EIP-8151 it runs out of gas.
- [The tightest claim found](https://etherscan.io/tx/0x4f66385f96152241e00774356cbdc204ba1d5ddb2e643266ea1e2c089defab86), by 0x120b4efe on 2026-03-07, set a limit 555 above the least that passes.
- [claim](https://etherscan.io/address/0x26a61de7e9c23ae1e93f291712e0d41c5dc2ad01#code) recovers the signature with ecrecover and requires the backend signer.

## Reviewer notes

### Mechanism

claim (NWOStatePayout.sol 75-129) requires activation (81), builds the signed message from sender, amount, nonce, deadline and this address (100-110), recovers it in recoverSigner (253-273, ecrecover at 272) and requires backendSigner (113), then pays STATE. The precompile STATICCALL takes GAS (bytes 80840390855afa): no fixed gas amount. backendSigner 0x61d966e1 has no code and is touched nowhere else in the call, so its recovery is cold: 3,100 more under EIP-8151. TokensClaimed logs from deployment (block 24,451,696) to block 26,538,999 come from 73 successful claim transactions, all sent to this address: 71 up to block 26,438,999 (first 24,452,746, 2026-02-14), two more on 2026-11-19 and 2026-11-26. eth_call bisects of all 73 (block before, original sender, same calldata, value 0): every one has a least passing limit exactly 4,973 above gas used and a limit 555 to 1,167 above it, from 19 senders (0x04772180 sent 36). The same margin pattern across 19 senders points to one claim page estimating the limits. The replay of 0x0a671de3 passes today and runs out of gas under EIP-8151 (gas used 160,966, its limit).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery's STATICCALL takes GAS; the shortfall is the senders' limits.
- Ruled out: other signed steps: claim recovers only the backend signature; the rest is STATE's transfer and balanceOf.
- Ruled out: a stopped contract: not paused at the block, the owner 0x4f125e83 has nonce 2,829, and claims continued to 2026-11-26.
- Ruled out: the backend key's own notice (setBackendSigner lets the owner replace it) is not folded here.

### Questions

- The dossier lists no eip8151_more_gas run for 0x0a671de3, so that a higher limit lets a claim pass rests on the code giving the recovery all but 1/64 of the remaining gas (GAS before the STATICCALL) and gives no figure for the action.
- Confirm with a logs read: TokensClaimed logs (topic 0x99de81ae...) of this address in blocks 24,451,696-26,438,999 number 71, all from successful claim transactions sent to it by 19 senders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
