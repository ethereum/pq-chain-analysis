---
id: paymentchannels-a0fb83ad-own-signature-only-exit
format: 2
title: PaymentChannels stakers must unstake before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a staker moves its own account to real code; both ways out start with that staker's own
  ECDSA signature.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  name: PaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code
  copies: 2
  family: f37d66ccf0e1a2b64767777737114dec
  upgradeable: 'no'
value:
  usd: 902
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell stakers to unstake their WETH before moving their accounts to real code.
evidence_level: source
checks:
- id: staked
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 540
  has: stakedAmount[msg.sender] += _amount;
  says: WETH sent in is credited to the staker
  for:
  - what
  - whose
- id: unstake-caller
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 804
  has: 'require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call unstake.");'
  says: only the staker can call unstake
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unstake-sig
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  lines:
  - 811
  - 815
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: unstake requires the staker's recovered ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: timelock-caller
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 696
  has: only stakerAddress can call startTimelockedUnstake for the first time
  says: only the staker can start the timelocked exit
  for:
  - evidence-1
  - justification
  - what
- id: timelock-sig
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  lines:
  - 704
  - 708
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: the timelocked exit requires the staker's recovered ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: weth-unrecoverable
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 452
  has: setTokenUnrecoverable(address(WETH));
  says: the operator's token rescue excludes WETH
  for:
  - what
- id: no-1271
  bytecode: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  is: '500000000000000000'
  says: the contract holds 0.5 WETH
  for:
  - what
- id: claimable
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: totalClaimableAmount()(uint256)
  args: []
  is: '0'
  says: none of the WETH is owed to claimers
  for:
  - whose
- id: timer-first
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 757
  has: 'must call startTimelockedUnstake first.'
  says: executeTimelockedUnstake pays only once startTimelockedUnstake has set a timer; it checks no signature
  for:
  - notes
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a0fb83ad, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: rechecked-later: settleStakeCommitments rechecks staker-signed commitments the notary already
    acted on; a migrating staker voids them, so a rated PQ-15 finding is missing for this address (filed only for
    copy affa8300), not only this notice'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SMG PaymentChannels copy (code of the filed 0xaffa8300 card): unstake and startTimelockedUnstake
    need the staker as caller and its own recovered ECDSA signature, so a staker moving to real code locks its own
    stake (0.5 WETH). Re-rated HIGH to INFORMATIONAL, PQ-16: a key holder''s own migration. Refuter''s only objection:
    the PQ-15 settlement issue also applies here; the reader had already added that as its own row (signature-rechecked|0xa0fb83ad),
    which this card names in ruled_out.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake and startTimelockedUnstake both recover the staker's signature (timelock-sig, unstake-sig); executeTimelockedUnstake pays only after a started timer (timer-first)"
  claims: "80cfd13859e1fc91759fe34210d683bbf80dcdcfcfa94bca282609c82e700154"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: only the staker may send unstake or startTimelockedUnstake (PaymentChannels.sol:804), so its own wallet vouches for its signature; the stake notary co-signs as today.'
related: []
---

## What happens

It holds stakers' WETH (0.5 WETH at the block). A staker gets it back only through an exit that it starts itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

## Evidence

- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) require the staker as caller and its recovered ECDSA signature.

## Reviewer notes

### Mechanism

stake (line 534) credits WETH to stakedAmount[msg.sender] (line 540). unstake (lines 798-849) requires msg.sender to be the staker (line 804) and the staker's signature recovered with OpenZeppelin ECDSA to equal the staker (line 815), plus the stake notary's. The fallback startTimelockedUnstake (lines 689-737) also requires the staker as first caller (line 696) and its recovered signature (line 708); executeTimelockedUnstake pays only after it. Under EIP-8151 a staker account with real code recovers to nothing, so it can start neither exit; only a timer it started before migrating still pays out, through executeTimelockedUnstake (lines 748-775), which checks no signature. WETH is excluded from the operator's token rescue (line 452). The contract is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: PQ-19 (same act by direct call): the staker must send the call and still sign; no exit takes the call alone.
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: The rated settlement issue: settleStakeCommitments (line 634) rechecks the staker's signature on spends the notary already served; that is a separate voided-by-migration issue, filed for the copy 0xaffa8300 (paymentchannels-affa8300-signature-rechecked), and the reader should link or add it for this address.
- Ruled out: The notary keys (0xf7f99125…, no code): the operator can replace them; a separate rotate-before-migrating notice.
- Ruled out: The settlement issue of the same code (the staker's signature re-checked when commitments others served against are settled, PQ-15) is a separate row of this address, added by the reader; this card is the staker's own exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: read again (issue #246): holds; the timed exit's payout needs no signature once started, which the notes now say.
