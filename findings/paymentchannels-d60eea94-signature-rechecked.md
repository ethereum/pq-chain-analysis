---
id: paymentchannels-d60eea94-signature-rechecked
format: 2
title: PaymentChannels voids staker spend once the account takes real code
status: confirmed
severity: CRITICAL
justification: Stake notary relies on the staker's signature; code there later voids it, with no upgrade path.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  name: PaymentChannels
  project: special-mechanisms-group
  code: verified
  code_url: https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6594
  whose: mixed
  basis: held
activity:
  txs_90d: 5589
impact: funds-loss
action: Settle stake commitments soon after they are signed, and deploy a version that asks stakers whose accounts
  have real code through ERC-1271.
evidence_level: source
checks:
- id: project
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 24
  has: Copyright (c) 2023 Special Mechanisms Group
  says: the contract's own header names Special Mechanisms Group as its copyright holder
  for: [notes]
- id: settle-staker
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 782
  has: require(recoveredStakerAddress == commitment.stakerAddress
  says: settlement requires the recovered staker to match the commitment's staker
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: settle-notary
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 788
  has: require(recoveredStakeNotaryAddress == stakeNotaryAddress
  says: settlement also requires the stake notary's signature
  for:
  - justification
  - what
- id: pool
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 804
  has: adjustTotalClaimableAmount(totalNewStakeRefundedAmount, totalNewStakeSpentAmount);
  says: settled spend is added to the claimable pool
  for:
  - justification
  - what
- id: claim-cap
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 1037
  has: require(claimAmount <= totalClaimableAmount
  says: claims are paid only up to the claimable pool
  for:
  - evidence-2
  - whose
- id: claimable
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: totalClaimableAmount()(uint256)
  is: '3392185098471323937'
  says: the claimable pool is 3.39 ETH at the block
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  is: '3654015715019611819'
  says: the contract holds 3.65 ETH
  for:
  - evidence-2
- id: notary
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: stakeNotaryAddress()(address)
  is: '0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84'
  says: the stake notary key
  for:
  - notes
- id: notary-code
  code: '0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84'
  is: empty
  says: the stake notary has no code
  for:
  - notes
- id: timelock-challenge
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 837
  - 863
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: starting an exit and challenging it with a newer commitment both recheck the staker signature
  for:
  - notes
- id: timelock-duration
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 877
  has: block.timestamp + 7 days;
  says: starting or challenging an exit sets a seven-day timer
  for:
  - notes
- id: execute-timelock
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 897
  - 926
  has: '(bool success, ) = _stakerAddress.call{value: unstakeAmount}("");'
  says: after an already-started timelock expires, anyone pays the recorded unspent ETH without another signature
  for:
  - notes
- id: team-line
  source: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  file: src/PaymentChannels.sol
  line: 24
  has: "* @notice Copyright (c) 2023 Special Mechanisms Group"
  says: the verified source carries Special Mechanisms Group's copyright
  for: [project]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-d60eea94, the row's refuter
  date: 2026-11-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-27
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: SMG PaymentChannels (ETH): stakers pay with commitments that they and the stake notary co-sign; anyone
    settles them later by recovering the staker''s ECDSA signature (settleStakeCommitments, line 782) into the pool
    that pays claims. A staker whose account takes real code voids its unsettled spend; it cannot take it back without
    migrating, because the stake notary can challenge a timelocked unstake with a newer commitment. PQ-15, CRITICAL:
    no proxy, no upgrade, recoverToken moves only ERC-20 tokens, and others lose. Fix: settle commitments soon and
    deploy a version with ERC-1271. Refuter agreed. Reader dropped the author''s open question (which stakers hold
    open channels): the card does not depend on it; noted under ruled_out. The staker''s own locked stake is the
    address''s separate own-signature-only-exit row.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PaymentChannels.sol:837-886 rechecks challenges; 897-926 pays ETH after an existing seven-day timer without recovery if the recipient accepts it; the corrected notes state this boundary."
  claims: "8175ae0bf4579fa25c15008b31b28f0c08157f04d2bd4a908ff11917934450c7"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src/PaymentChannels.sol:24 names Special Mechanisms Group as copyright holder, author SMG on the next lines; every other check re-runs ok, claims as #258 confirmed them"
  claims: "0150ea5369e5e6b9de4b495dc354c9973a01ba2e302d2504e0bf925197b860f2"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle and unstake check the notary's ECDSA signature over the commitment; the verified source carries Special Mechanisms Group's copyright, backing the project"
  claims: "cab43c7404f2517a94ed84bfc9030f3b6721a702723d908cd67047b096c5999f"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle (782) and challenge (857) recheck the staker; the notary's pool loses and only the staker's code could vouch; notary and notary-code read the stake notary"
  claims: "5a6297361bbf015e68aba989dfea2975d2e0ed4b4f7108b0699d93a49b11206c"
related: []
---

## What happens

Stakers pay with commitments they and the stake notary sign; anyone settles them later into the pool that pays claims. Once a staker's account has real code, its unsettled spend can no longer settle. Only the staker's own code could vouch, which the notary cannot make it do.

## Evidence

- [settleStakeCommitments](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) requires the recovered staker to equal stakerAddress, with no ERC-1271 path.
- [claim](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) pays at most totalClaimableAmount, 3.39 ETH of the 3.65 ETH held at the block.

## Reviewer notes

### Mechanism

settleStakeCommitments (750-808) requires each stakerSignature to recover to commitment.stakerAddress (782), then checks the stake notary (788), and adds new spend to totalClaimableAmount (804). claim (1017-1049) pays only up to that pool (1037). Under EIP-8151 real code at the staker voids its held commitments. startTimelockedUnstake (837-886) can be challenged by the notary with a newer commitment (850), but that challenge rechecks the staker signature (857). If the staker starts a timer on an older commitment before migrating, the newer challenge fails and executeTimelockedUnstake (897-926) pays the stored unspent ETH after seven days without another signature, provided the recipient code accepts ETH. Migration before any timer instead prevents starting one; instant unstake (967) also needs the signature. The stake notary key is an account without code; no proxy or upgrade function.

### Checks

- Team attribution: PaymentChannels.sol:24 reads Copyright (c) 2023 Special Mechanisms Group, and the next lines credit author SMG.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signer taking it back without migrating: a timelocked unstake with an older commitment can be challenged by the stake notary with a newer one (line 850).
- Ruled out: an ERC-1271 path for stakers with real code: none in settleStakeCommitments, unstake or startTimelockedUnstake (lines 778-788, 857, 967).
- Ruled out: a key with code: the stake notary is an account without code at the block, so settlement works today.
- Ruled out: Which stakers hold open stake channels at the block: not read (it needs the Staked and Unstaked logs); the card states the mechanism and the amounts held, not any one staker's position.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-27: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: OpenAI second reading corrects the locked-stake claim: an already-started timer pays without another signature if the recipient accepts ETH.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
