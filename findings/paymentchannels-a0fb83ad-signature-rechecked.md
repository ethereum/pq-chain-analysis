---
id: paymentchannels-a0fb83ad-signature-rechecked
format: 2
title: Payment channel spends stop settling once a staker's account takes real code
status: confirmed
severity: MEDIUM
justification: Only the operator, also both notaries, handles spends, and none of the one stake was ever spent;
  the code cannot change.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  project: special-mechanisms-group
  name: PaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 902
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through
  ERC-1271.
evidence_level: source
checks:
- id: op-count
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: 1
  says: the operator role has one member
  for:
  - justification
- id: op-member
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 0
  is: '0xf7f9912512a5447295c872f35e157f4dd3f60af7'
  says: that operator is 0xf7f99125
  for:
  - justification
- id: stake-notary
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: stakeNotaryAddress()(address)
  is: '0xf7f9912512a5447295c872f35e157f4dd3f60af7'
  says: the stake notary is the operator
  for:
  - justification
- id: claim-notary
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: claimNotaryAddress()(address)
  is: '0xf7f9912512a5447295c872f35e157f4dd3f60af7'
  says: the claim notary is the operator
  for:
  - justification
- id: staker-amount
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: stakedAmount(address)(uint256)
  args:
  - '0x1d3644c901c6789296aeb93b8f64ac149edf839b'
  is: '500000000000000000'
  says: the whole 0.5 WETH is the stake of 0x1d3644c9, the staker of the contract's only Staked event (block 21,161,859,
    reader's log scan)
  for:
  - justification
- id: staker-spent
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: stakeSpentAmount(address)(uint256)
  args:
  - '0x1d3644c901c6789296aeb93b8f64ac149edf839b'
  is: 0
  says: none of that stake was ever settled as spent
  for:
  - justification
- id: staker-nonce
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: stakeCommitmentNonce(address)(uint256)
  args:
  - '0x1d3644c901c6789296aeb93b8f64ac149edf839b'
  is: 0
  says: no commitment of that staker was ever settled
  for:
  - justification
- id: settle-staker
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 634
  has: require(recoveredStakerAddress == commitment.stakerAddress
  says: settling a commitment requires the recovered staker signature to match the staker
  for:
  - evidence-1
  - justification
  - what
- id: settle-anyone
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 592
  has: Any address may call this function
  says: anyone holding co-signed commitments can settle them
  for:
  - action
- id: unstake-staker
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  lines:
  - 798
  - 815
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: instant unstake requires the staker's own signature
  for:
  - evidence-2
  - what
- id: timelock-staker
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  lines:
  - 689
  - 708
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: the timelocked unstake and the notary's challenge require the staker's signature
  for:
  - evidence-2
  - what
- id: execute-timelock
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  lines:
  - 748
  - 775
  has: WETH.safeTransfer(_stakerAddress, unstakeAmount);
  says: after an already-started timelock expires, anyone pays the recorded unspent stake without another signature
  for:
  - what
  - evidence-2
  - notes
- id: timelock-duration
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 728
  has: block.timestamp + 7 days;
  says: starting or challenging an exit sets a seven-day timer
  for:
  - what
  - notes
- id: weth-unrecoverable
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 452
  has: setTokenUnrecoverable(address(WETH));
  says: the operator's token rescue excludes WETH from deployment
  for:
  - evidence-2
  - justification
  - what
- id: staked
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  lines:
  - 534
  - 541
  has: stakedAmount[msg.sender] += _amount;
  says: WETH sent in is credited to the staker
  for:
  - what
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  is: '500000000000000000'
  says: the contract holds 0.5 WETH
  for:
  - what
  - whose
- id: claimable-zero
  call: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  fn: totalClaimableAmount()(uint256)
  is: '0'
  says: nothing settled is waiting to be claimed
  for:
  - what
- id: no-1271
  bytecode: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - justification
  - what
- id: team
  source: '0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83'
  file: src/PaymentChannels.sol
  line: 27
  has: 'Copyright (c) 2023 Special Mechanisms Group'
  says: the source's copyright line names Special Mechanisms Group
  for:
  - notes
  - project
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
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: SMG PaymentChannels copy (0.5 WETH): settling re-checks the staker''s ECDSA signature on co-signed
    spends, so a staker with real code voids them; no update path. Re-rated CRITICAL to MEDIUM: the operator 0xf7f99125
    is the only operator and both notaries, the reader''s log scan found one stake ever (0x1d3644c9, block 21,161,859),
    no claim and no settlement, and that staker''s stakeSpentAmount and commitment nonce are 0, so only the operator''s
    own side relies on served spends (AGENTS.md: only the operator''s own money at stake). The refuter''s objection
    (unsure on whose and the rating) is resolved by these checks.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PaymentChannels.sol:689-737 rechecks challenges; 748-775 pays after an existing seven-day timer without recovery; fresh pinned reads confirm 0.5 WETH and zero claimable."
  claims: "d9520d59b0376e3a0b967452ee707fc2959207346a03f898052b673a2bfe26b5"
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "b94d0f8a552c6b4acda84ca652b0954914e6d26ce23cb3e4f1e76106eccbfcfa"
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after merging #258's timed-exit correction with the team name: every check re-read passes; the corrected claims about the seven-day timer (689-737, 748-775) and the team line (PaymentChannels.sol:27) are each backed."
  claims: "4e10e58e2fb95ab56dbedcaa367afb0fb7e14a61207404fc1a840a1c944c4c0b"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: special-mechanisms-group: PaymentChannels.sol:27 reads \"Copyright (c) 2023 Special Mechanisms Group\"; all 19 checks and the header facts hold on the node"
  claims: "68de17e17be120f41fc85c69605f871706e0e14080f1a9555fda56cb234ac6ef"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds 0.5 WETH, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "3fdba9b5e70a5730b9c64b94d42ebd6b882d18823ecb3cd7d9e36286f785dc15"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: timer exit pays without recovery (748-775) after challenges recheck the staker (708); the notary loses and only the staker's code could vouch; notaries read by stake-notary and claim-notary"
  claims: "02c6930282083883c2bb6d03c1e951e7b299286275b08577e7f9e34a8cd0c3bd"
related: []
---

## What happens

Stakers pay with co-signed spends. A staker that starts a timed exit then takes real code blocks the notary's newer challenge and withdraws after seven days. Only the staker's own code could vouch, which the notary cannot make it do. It holds 0.5 WETH, none claimable.

## Evidence

- [settleStakeCommitments](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) recovers the staker's signature and requires it to match the staker.
- [startTimelockedUnstake and executeTimelockedUnstake](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) recheck signatures on challenges, but not on the final payout.

## Reviewer notes

### Mechanism

Same code as the filed 0xaffa8300 card, re-checked here. A staker stakes WETH (stake, line 534, credited at line 540). Off chain the staker and the stake notary co-sign StakeCommitments with cumulative spend. settleStakeCommitments (602-660), callable by anyone, requires the staker's ECDSA signature (634) before crediting totalClaimableAmount, paid to claimers on the claim notary's signature (908-946). startTimelockedUnstake (689-737) rechecks the staker signature (708), including on a notary challenge with a newer spend. A staker can start that timer on an older commitment before migrating. EIP-8151 then voids the newer signature the notary holds, but executeTimelockedUnstake (748-775) pays the stored unspent amount after seven days without recovery. Migration before starting any timer instead prevents starting one; instant unstake (815) also needs the signature. EIP-7702 delegation still recovers. WETH is unrecoverable by the operator (452). No upgrade. At the block it holds 0.5 WETH, totalClaimableAmount is 0, and both notaries are 0xf7f99125....

### Checks

- Team: line 27 of src/PaymentChannels.sol in the verified source reads "Copyright (c) 2023 Special Mechanisms Group".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: taken back without migrating: the staker's timelocked unstake can be challenged by the notary with a newer commitment (lines 668-680, 701), so the staker cannot take back spends alone.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: the notaries: stake and claim notary are the same address 0xf7f9912512a5447295c872f35e157f4dd3f60af7, replaceable by the operator; a separate rotate-before-migrating notice.
- Ruled out: other copy 0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1 has its own card; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: OpenAI second reading corrects the exit claim: an already-started timelock pays without another signature.
- 2026-12-13: whose: users (task #2283).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
