---
id: contract-64edf9c6-fixed-signer
format: 2
title: Payment channel stops paying its recipient if the payer account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the payer takes real code, the recipient''s vouchers fail; it cannot make the payer vouch, who can already block them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  code: bytecode
  code_url: https://etherscan.io/address/0x64edf9c69a046e84382f6df2a2a092bbe8c95988#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Settle the channel with the recipient, or close it and open a new one, before the payer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: cond-set-payer
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x54e3eb8c0000000000000000000000009297a70b01ec2da50f2ce2ca5b0965255f8ed5e2ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: 0x
  says: the payer, as owner, can raise the condition threshold to the maximum at once, which refuses every withdraw
    and close
  for:
  - justification
  - notes
  - what
- id: cond-move
  call: '0x9297a70b01ec2da50f2ce2ca5b0965255f8ed5e2'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '83657867827383847966657669788369000000000000000000'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: 'true'
  says: the payer can move away all its condition tokens at once, dropping below the threshold
  for:
  - justification
- id: cmp
  bytecode: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  has: 7f0000000000000000000000001704823eb2918d81c32fea00eff760d6499e24ff73ffffffffffffffffffffffffffffffffffffffff16611cd48387611dc4565b73ffffffffffffffffffffffffffffffffffffffff161490
  says: the recovered address is compared with the payer address pushed as a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  has: 6020604051602081039080840390855afa15
  says: the recovery is a static call that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: payer
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: payer()(address)
  is: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  says: the payer is 0x1704…24ff
  for:
  - justification
  - what
- id: payer-eoa
  code: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: empty
  says: the payer account has no code at the block
  for:
  - notes
- id: payer-live
  nonce: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  min: 202
  says: the payer key has sent transactions
  for:
  - notes
- id: owner
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: owner()(address)
  is: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  says: the owner is the payer
  for:
  - notes
- id: wd-badsig
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x030ba25d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Invalid signature or insufficient condition token
  says: withdraw from the recipient with a signature not from the payer is refused
  for:
  - action
  - evidence-1
  - justification
  - notes
  - what
- id: cl-badsig
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x415ffba7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Invalid signature or insufficient condition token
  says: close from the recipient with a signature not from the payer is refused
  for:
  - evidence-1
  - what
- id: wd-not-payer
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x030ba25d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  reverts_with: Only recipient can withdraw
  says: withdrawals go only to the recipient
  for:
  - justification
  - notes
  - what
  - whose
- id: deposit-payer
  bytecode: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  has: 4f6e6c792070617965722063616e206465706f736974
  says: the code holds the revert text that only the payer can deposit
  for:
  - whose
- id: cond-ok
  call: '0x9297a70b01ec2da50f2ce2ca5b0965255f8ed5e2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: '83657867827383847966657669788369000000000000000000'
  says: the payer holds far more condition tokens than the threshold, so the refusals above come from the signature
  for:
  - notes
- id: threshold
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x96a75c4a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: the condition threshold is 20
  for:
  - notes
- id: init-payer
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x5548924e'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: 0x
  says: the payer can start closure at the block without a signature
  for:
  - action
  - evidence-2
- id: init-other
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x5548924e'
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Only payer can initiate closure
  says: nobody else can start closure
  for:
  - evidence-2
- id: duration
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: closeDuration()(uint256)
  is: '2592000'
  says: closure waits 30 days
  for:
  - evidence-2
- id: claim-early
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: claimTimeout()()
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Channel not yet expired
  says: the balance goes back only after the closure delay
  for:
  - evidence-2
- id: cond-payer
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x54e3eb8c0000000000000000000000009297a70b01ec2da50f2ce2ca5b0965255f8ed5e2ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: 0x
  says: the owner can set the condition token threshold at once
  for:
  - notes
- id: cond-other
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x54e3eb8c0000000000000000000000009297a70b01ec2da50f2ce2ca5b0965255f8ed5e2ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Only owner can call this function
  says: only the owner can change the condition
  for:
  - notes
- id: closed
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: isClosed()(bool)
  is: 'false'
  says: the channel is not closed
  for:
  - what
- id: expiration
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: expiration()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: no closure has started
  for:
  - what
- id: balance
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: getBalance()(uint256)
  is: '50000000000000000000'
  says: the channel holds 50 tokens of its payment token
  for:
  - justification
  - notes
  - what
- id: no-proxy
  storage: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: withdrawn
  storage: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  slot: '0x4'
  is: 0
  says: the withdrawn-amount counter is zero
  for: [notes]
- id: payment-token
  call: '0x64edf9c69a046e84382f6df2a2a092bbe8c95988'
  data: '0x3013ce29'
  is: '0x00000000000000000000000072cf8983ee2aa9a46d8f30d15e08f88a2b254938'
  says: the balance is denominated in the token at 0x72cf8983ee2aa9a46d8f30d15e08f88a2b254938
  for: [what, notes]
- id: payment-decimals
  call: '0x72cf8983ee2aa9a46d8f30d15e08f88a2b254938'
  fn: decimals()(uint8)
  is: 18
  says: the checked raw balance represents 50 tokens with 18 decimals
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-17
reviews:
- who: r-64edf9c6, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''works until the payer''s account takes real code'' is false. The payer (also
    owner) can stop withdraw and close today by setting the condition threshold or moving its condition tokens,
    then close and reclaim after 30 days. The card should state that immediate take-back, with a check, as why this
    is a notice, not the 30-day closure (the card was edited after this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified one-way payment channel (same family as the lane''s 0x0e058cda; it holds 50 tokens
    of an unpriced test token): withdraw and close pay the recipient only on a voucher whose ECDSA signer equals
    a payer address written into the code. Re-rated from CRITICAL to INFORMATIONAL, PQ-17 fixed-signer, a candidate
    on bytecode evidence: nothing fails unless the payer migrates, and the payer, who is also the owner, can already
    refuse every voucher at once without migrating. The refuter agreed with the pattern and rating but objected
    that the justification cited the fixed key rather than that take-back; I rewrote it with the refuter''s two
    checks (cond-set-payer: the payer raises the condition threshold to the maximum; cond-move: it moves its condition
    tokens away) and resubmitted.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node at 26438999: bytecode compares the recovered signer with payer constant 0x1704\u202624ff, no ERC-1271 or upgrade; payer has no code, nonce 202; channel open; bad signatures revert"
  claims: "5a50558064fc20253003eb6ac8d38cedd6e5235bd268627f2f0400e9e2ef047e"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime and pinned reads establish fixed-payer recovery on both recipient exits, immediate owner-controlled voucher blocking, payer-only timeout proceeds, and the 50-token balance."
  claims: "51d4292045d0207925e023d8591b22bad82d3458feca0991f4507817107c69fa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recipient hold the key's signature and lose the payment its vouchers promise; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the blo"
  claims: "6776261496f526cf728574c36b6bd1d74439bb26ffb1cfe5c06206eda4d4b923"
related: []
---

## What happens

This channel pays its recipient from 50 tokens on vouchers signed by a payer key fixed in its code. If the payer's account takes real code, the recipient loses the vouchers it holds and cannot make the payer vouch; an EIP-7702 delegation keeps working. The payer can already block them.

## Evidence

- [Bytecode](https://etherscan.io/address/0x64edf9c69a046e84382f6df2a2a092bbe8c95988#code): withdraw and close recover the signature and compare it with the payer address fixed in the code.
- [Bytecode](https://etherscan.io/address/0x64edf9c69a046e84382f6df2a2a092bbe8c95988#code): only the payer starts closure, and 30 days later the balance goes back to it; this needs no signature.

## Reviewer notes

### Mechanism

withdraw(uint256,bytes) and close(uint256,bytes) require the caller to be the recipient (a constant), then call an internal check that hashes the amount, recovers the 65-byte signature with the precompile (all remaining gas forwarded) and compares the result with the payer address pushed as a 32-byte constant; it also requires the payer's balance of the condition token (slot 2) to be at least the threshold in slot 3 (20 at the block). On success withdraw pays the signed amount minus what was already withdrawn; close also ends the channel. The payer alone calls the closure start (0x5548924e), which sets expiration to now plus closeDuration (30 days); claimTimeout then sends the whole balance to the payer. The owner (slot 0, the payer at the block) can change the payment token, the condition token and the threshold, and transfer ownership; none of these change the payer constant. At the block the channel holds 50 tokens of an unpriced token, nothing has been withdrawn, and no closure has started. Amended text: the recipient send the key's signature and lose the payment its vouchers promise when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated finding for vouchers the recipient already holds: the payer, as owner, can raise the condition threshold at once (the call from the payer succeeds at the block), which makes withdraw and close fail, then start closure and take the balance back 30 days later; the payer can already take back what the recipient relies on without migrating.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path for a payer with code: the check compares the recovered address with the payer constant only.
- Ruled out: a way to replace the payer: transferOwnership writes the owner in slot 0, not the payer constant; no proxy slot and no upgrade function.
- Ruled out: a closed path: the channel is open (isClosed false, expiration unset) and the payer key is live (nonce 202, no code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
