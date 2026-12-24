---
id: contract-0e058cda-fixed-signer
format: 2
title: Payment channel stops paying vouchers if its fixed payer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the payer takes real code, the recipient''s vouchers fail; it cannot make the payer vouch, who can already block them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  code: bytecode
  code_url: https://etherscan.io/address/0x0e058cda6336ac3deea4a958c2f0d8cb1f500597#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Have the recipient withdraw its latest voucher before the payer moves its account to real code; the payer
  key cannot change.
evidence_level: bytecode
checks:
- id: payer-const
  bytecode: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  has: 7f0000000000000000000000001704823eb2918d81c32fea00eff760d6499e24ff
  says: the payer address is a constant in the runtime code
  for:
  - action
  - evidence-1
  - what
- id: payer-eoa
  code: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: empty
  says: the payer is an account without code today
  for:
  - what
- id: no-1271
  bytecode: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  says: the code never asks a signer through ERC-1271
  has: 1626ba7e
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: withdraw-recipient
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  data: '0x030ba25d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  reverts_with: Only recipient can withdraw
  says: withdraw accepts only the recipient as caller
  for:
  - action
  - evidence-1
  - justification
  - notes
  - what
- id: withdraw-sig
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  data: '0x030ba25d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Invalid signature or insufficient condition token
  says: withdraw from the recipient refuses a voucher that does not recover to the payer
  for:
  - evidence-1
  - justification
  - what
- id: close-sig
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  data: '0x415ffba7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Invalid signature or insufficient condition token
  says: close from the recipient refuses a voucher that does not recover to the payer
  for:
  - action
  - evidence-1
  - what
- id: deposit-other
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  fn: deposit(uint256)()
  args:
  - 1
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Only payer can deposit
  says: only the payer funds the channel
  for:
  - what
  - whose
- id: owner
  storage: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  slot: '0x0'
  is: '0x0000000000000000000000001704823eb2918d81c32fea00eff760d6499e24ff'
  says: the owner is the payer
  for:
  - justification
  - whose
- id: setcond-payer
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  data: '0x54e3eb8c0000000000000000000000009297a70b01ec2da50f2ce2ca5b0965255f8ed5e2ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: 0x
  says: the payer, as owner, can set the condition-token minimum to the largest value
  for:
  - justification
  - notes
  - what
- id: setcond-other
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  data: '0x54e3eb8c0000000000000000000000009297a70b01ec2da50f2ce2ca5b0965255f8ed5e2ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x9caeb8f3d357c5882ec0b7ff954cc6320189e489'
  reverts_with: Only owner can call this function
  says: the condition-token setter is owner-only
  for:
  - justification
- id: initclose-payer
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  data: '0x5548924e'
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  is: 0x
  says: the payer can start the closure now
  for:
  - justification
- id: close-duration
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  fn: closeDuration()(uint256)
  is: '2592000'
  says: the closure lasts 30 days
  for:
  - justification
- id: expiration
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  fn: expiration()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: no closure has started
  for:
  - evidence-2
- id: timeout-now
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  fn: claimTimeout()()
  from: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  reverts_with: Channel not yet expired
  says: the payer cannot reclaim the balance at the block
  for:
  - evidence-2
- id: withdrawn
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  fn: withdrawn()(uint256)
  is: '0'
  says: nothing has been paid out
  for:
  - evidence-2
- id: balance
  call: '0x72cf8983ee2aa9a46d8f30d15e08f88a2b254938'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  is: '1000000000000000000000'
  says: the channel holds 1,000 payment tokens (18 decimals)
  for:
  - evidence-2
  - what
- id: token-symbol
  call: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  fn: paymentToken()(address)
  is: '0x72cf8983ee2aa9a46d8f30d15e08f88a2b254938'
  says: the channel pays in the token at 0x72cf...4938
  for:
  - evidence-2
  - what
- id: ncc
  call: '0x72cf8983ee2aa9a46d8f30d15e08f88a2b254938'
  fn: symbol()(string)
  is: NCC
  says: the payment token's symbol is NCC
  for:
  - evidence-2
  - what
- id: ncc-decimals
  call: '0x72cf8983ee2aa9a46d8f30d15e08f88a2b254938'
  fn: decimals()(uint8)
  is: 18
  says: the token uses 18 decimals, so the checked raw balance is 1,000 NCC
  for: [what, evidence-2, notes]
- id: condition-minimum
  storage: '0x0e058cda6336ac3deea4a958c2f0d8cb1f500597'
  slot: '0x3'
  is: 20
  says: the condition-token minimum in slot 3 is 20
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-17
reviews:
- who: r-0e058cda, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment channel holding 1,000 NCC (an unpriced token): withdraw and close pay the
    recipient only on a voucher that recovers to the payer address written into the code. Re-rated from CRITICAL
    to INFORMATIONAL, PQ-17 fixed-signer, a candidate on bytecode evidence: the payer is also the owner and, without
    migrating, can already block every voucher by raising the condition-token minimum, start the 30-day closure
    and take the balance back with claimTimeout, so migrating takes nothing more from the recipient (not a rated
    voucher finding). Nothing fails unless the payer migrates: the recovery forwards all gas. The old placement
    note (a presale SIGNER) was wrong: it is a payment channel. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks hold at the block: payer is a code constant compared with ecrecover, no ERC-1271, and the payer-owner can block vouchers now via the owner-only condition setter."
  claims: "dc4fd4e4c4ef9067e80200d6d302c83582221aa9d43c1586366103ba63221838"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime confirms recipient-only vouchers require recovery to the fixed payer; pinned reads confirm balances and owner control, and permissionless timeout pays the payer, not the recipient."
  claims: "badd3652b339cc055dddca2238605336961867e8772282767d79673d6c8c493e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recipient hold the key's signature and lose the payment its vouchers promise; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the blo"
  claims: "39eeb6fed7c1ba9cfe4f84e63c326cacfd1bd968457c4604349d8ad4489e2c0c"
related: []
---

## What happens

This channel pays its recipient from 1,000 NCC on vouchers signed by a payer key fixed in its code. If the payer's account takes real code, the recipient loses the vouchers it holds and cannot make the payer vouch; an EIP-7702 delegation keeps working. The payer can already block them.

## Evidence

- [withdraw and close](https://etherscan.io/address/0x0e058cda6336ac3deea4a958c2f0d8cb1f500597#code) take only the recipient as caller and a voucher that recovers to the payer key fixed in the code.
- [The channel](https://etherscan.io/address/0x0e058cda6336ac3deea4a958c2f0d8cb1f500597#code) holds 1,000 NCC, has paid out nothing, and its closure has not started.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. The payer (0x1704...24ff) and recipient (0x9cae...e489) are immutables (PUSH32 constants). withdraw(uint256,bytes) and close(uint256,bytes) require msg.sender == recipient, a 65-byte signature, an ecrecover (precompile 0x01, all gas forwarded) of an Ethereum-signed-message hash that includes this contract's address and the amount, a recovered address equal to the payer constant, and conditionToken.balanceOf(payer) >= a stored minimum (20 at the block). withdraw pays the cumulative amount minus withdrawn; close pays and closes. Only the payer can deposit or initiate closure (sets expiration to now + 30 days). After expiration anyone can call claimTimeout, which sends the whole token balance to the payer. Owner (slot 0, the payer): transferOwnership, updatePaymentToken, and a setter of the condition token and its minimum. No ERC-1271 path and no code-size branch. Under EIP-8151 a payer with real code recovers nothing, so every voucher fails; the payer's own calls are msg.sender checks and keep working. Amended text: the recipient send the key's signature and lose the payment its vouchers promise when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated voucher finding: the payer, as owner, can already block every voucher by raising the condition-token minimum (the setter succeeds from the payer at the block) and then reclaim the balance by starting the 30-day closure, so migrating adds nothing.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 or code-size path: neither selector 0x1626ba7e nor 0x20c13b0b nor EXTCODESIZE is in the code.
- Ruled out: a recipient migration: the recipient is checked as caller, not by signature, so its account may take real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
