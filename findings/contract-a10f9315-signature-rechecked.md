---
id: contract-a10f9315-signature-rechecked
format: 2
title: Payment channel spends stop settling once a staker's account takes real code
status: confirmed
severity: CRITICAL
justification: A staker who moves to real code voids its co-signed spends.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa10f931578b4e1107958c85619de683153741ed2'
  name: PaymentChannels
  project: special-mechanisms-group
  code: verified
  code_url: https://etherscan.io/address/0xa10f931578b4e1107958c85619de683153741ed2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Settle staker commitments before the staker takes real code, and deploy a version that asks stakers with
  real code through ERC-1271.
evidence_level: source
checks:
- id: staker-req
  bytecode: '0xa10f931578b4e1107958c85619de683153741ed2'
  has: 496e76616c6964205374616b65436f6d6d69746d656e743a207374616b657241
  says: 'the code carries the revert text "Invalid StakeCommitment: stakerA..."'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: staker-req-source
  source: '0xa10f931578b4e1107958c85619de683153741ed2'
  file: src/PaymentChannels.sol
  line: 788
  has: require(recoveredStakerAddress == commitment.stakerAddress
  says: in the verified source at this address that revert follows the staker-signature check in settlement
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa10f931578b4e1107958c85619de683153741ed2'
  has: 1626ba7e
  absent: true
  says: the code does not contain the ERC-1271 selector 1626ba7e
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stake-open
  selector: '0xa10f931578b4e1107958c85619de683153741ed2'
  fn: stake()
  says: the code has the stake() selector
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa10f931578b4e1107958c85619de683153741ed2'
  is: '99999999999990'
  says: the contract holds 99,999,999,999,990 wei
  for:
  - what
- id: claimable
  call: '0xa10f931578b4e1107958c85619de683153741ed2'
  fn: totalClaimableAmount()(uint256)
  is: '99999999999990'
  says: totalClaimableAmount is 99,999,999,999,990 wei
  for:
  - what
  - whose
- id: reserve
  call: '0xa10f931578b4e1107958c85619de683153741ed2'
  fn: totalReserveChannelBalance()(uint256)
  is: '0'
  says: totalReserveChannelBalance is 0
  for:
  - what
- id: notary
  call: '0xa10f931578b4e1107958c85619de683153741ed2'
  fn: stakeNotaryAddress()(address)
  is: '0x694d3f75ebc5250d146ee2b5a02213bae225f357'
  says: the stake notary key
  for:
  - notes
- id: notary-code
  code: '0x694d3f75ebc5250d146ee2b5a02213bae225f357'
  is: empty
  says: the stake notary has no code
  for:
  - what
- id: team
  source: '0xa10f931578b4e1107958c85619de683153741ed2'
  file: src/PaymentChannels.sol
  line: 24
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-a10f9315, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified native-ETH SMG PaymentChannels with a reserve channel (selectors and revert texts matched
    to the verified twin 0xd60eea94): settlement, timelocked-unstake and unstake re-recover the staker''s ECDSA
    signature on commitments others served against; no proxy, no ERC-1271. PQ-15, CRITICAL. Dormant at the block:
    no stake open, the 0.0001 ETH held equals totalClaimableAmount, reserve empty, but anyone can stake again and
    the notary is live, so it keeps its finding (patterns.md, closed path rule). The first author proposed a removal;
    its refuter disagreed (holds value, can restart) and the reader sent it back; rewritten as the finding, a second
    refuter agreed with no objection. Bytecode evidence: a candidate.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team special-mechanisms-group: src/PaymentChannels.sol line 24 reads Copyright (c) 2023 Special Mechanisms Group; other checks pass."
  claims: "f9de653340f70ddeb3144ebaddf9e716e6317aa855ead9a125474b999cba82a4"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: special-mechanisms-group: PaymentChannels.sol:24 reads \"Copyright (c) 2023 Special Mechanisms Group\"; all 10 checks and the header facts hold on the node"
  claims: "0ca71e02fdd9de5fa6828f0af53b14430e8f9d2f067ea8bda560922a3ccb432b"
- who: "skylenet:T-01a2880a-6cd6-7002-ae2d-5d9f6d66c435, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source line 788 requires the recovered staker to match the commitment's staker (no ERC-1271, no upgrade); dormant but stake() can reopen."
  claims: "27e72cd7a6c312116e8a548e975e4c57d5745c2b380b1d01c0fd0da9b71fd3bb"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleStakeCommitments requires the staker's recovered ECDSA signer (PaymentChannels.sol:784-788) before spends reach claimers (810, 1046-1053); only the staker could vouch, recover uses all gas"
  claims: "053f8cf75749a2842885b8eabcec908111d6f7dbc759b2cf63d7a572d61ea82d"
related: []
---

## What happens

Settling rechecks a staker's ECDSA signature, so a staker that takes real code voids spends already served. Dormant: no stake is open. Neither amended rule helps: only the staker's own code could vouch, which the claimers cannot force; warming changes only the price.

## Evidence

- [The runtime code](https://etherscan.io/address/0xa10f931578b4e1107958c85619de683153741ed2#code) carries the revert for a staker signature that does not match (src/PaymentChannels.sol:788), and no ERC-1271 selector.

## Reviewer notes

### Mechanism

Verified. In its verified source, settleStakeCommitments recovers the staker's signature with ECDSA (line 784) and requires it to equal commitment.stakerAddress (line 788) before adding the spend to totalClaimableAmount (line 810), from which claims are paid (lines 1046-1053). Under EIP-8151 a staker whose account has real code recovers to nothing, so its pending commitments can no longer settle. At the block the balance (99,999,999,999,990 wei) equals totalClaimableAmount and totalReserveChannelBalance is 0, so no stake is held; stake() is still in the code (line 706) and the stake notary 0x694d3f75... has no code, so new channels can open.

### Checks

- Team: line 24 of src/PaymentChannels.sol in the verified source reads "Copyright (c) 2023 Special Mechanisms Group".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: stake() is present and the stake notary has no code, so the path can reopen.
- Ruled out: an ERC-1271 path: the runtime code does not contain the isValidSignature selector 1626ba7e.
- Ruled out: the notary keys: the stake notary has no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed (#3520); the source at this address is now verified and the staker check uses line 788.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
