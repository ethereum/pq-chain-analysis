---
id: paymentchannels-affa8300-rotate-signer-before-migrating
format: 2
title: PaymentChannels notary keys must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a notary moves its own account to real code; the operator can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  name: PaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 100463
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Before a notary account takes real code, set a new notary key and have it re-sign the commitments still
  held.
evidence_level: source
checks:
- id: stake-notary-req
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 640
  has: require(recoveredStakeNotaryAddress == stakeNotaryAddress
  says: settlement requires the stake notary's signature
  for:
  - evidence-1
  - justification
  - what
- id: unstake-notary-req
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 821
  has: require(recoveredStakeNotaryAddress == stakeNotaryAddress
  says: unstake requires the stake notary's signature
  for:
  - what
- id: claim-notary-req
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 924
  has: require(recoveredClaimNotaryAddress == claimNotaryAddress
  says: a claim requires the claim notary's signature
  for:
  - evidence-1
  - justification
  - what
- id: set-stake
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 488
  - 496
  has: stakeNotaryAddress = _newStakeNotaryAddress;
  says: the operator replaces the stake notary
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-claim
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 509
  - 517
  has: claimNotaryAddress = _newClaimNotaryAddress;
  says: the operator replaces the claim notary
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-voids
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 481
  - 485
  has: will not be able to be settled once this change is made
  says: commitments co-signed by the old notary must be re-signed after a change
  for:
  - action
- id: operator
  call: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 0
  is: '0x320150a40212de9c7810c030949d9ef1e8d12660'
  says: the operator role holder at the block
  for:
  - evidence-2
  - justification
- id: operator-count
  call: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '1'
  says: one account holds the operator role
  for:
  - notes
- id: operator-code
  code: '0x320150a40212de9c7810c030949d9ef1e8d12660'
  is: empty
  says: the operator is an account without code
  for:
  - evidence-2
- id: stake-notary
  call: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  fn: stakeNotaryAddress()(address)
  is: '0x9f2b5b6ba83162662ce50b32615b010df3ee7bae'
  says: the stake notary key
  for:
  - notes
- id: stake-notary-code
  code: '0x9f2b5b6ba83162662ce50b32615b010df3ee7bae'
  is: empty
  says: the stake notary has no code
  for:
  - notes
- id: claim-notary
  call: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  fn: claimNotaryAddress()(address)
  is: '0x65662face20893aced8acb8eaf09fb8c1a7438d1'
  says: the claim notary key
  for:
  - notes
- id: claim-notary-code
  code: '0x65662face20893aced8acb8eaf09fb8c1a7438d1'
  is: empty
  says: the claim notary has no code
  for:
  - notes
- id: no-1271
  bytecode: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  is: '55671928962132100985'
  says: the contract holds 55.67 WETH
  for:
  - whose
- id: claimable
  call: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  fn: totalClaimableAmount()(uint256)
  is: '28386251687655107379'
  says: 28.39 WETH is owed to claimers; the rest is stakers' stake
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-affa8300, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 55.67 WETH is claimers'' (28.39 claimable) and stakers'' stake, not the operator''s
    own; should be users (or mixed) (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SMG PaymentChannels notary keys: every stake settlement and unstake needs the stake notary''s ECDSA
    signature, every claim the claim notary''s (and, on the ETH contract, reserve settlements the reserve notary''s);
    no ERC-1271. A notary key that takes real code stops them until the operator (a live key without code) sets
    a new one, and commitments signed under the old key no longer settle. Migration notice, PQ-17, INFORMATIONAL:
    rotate the notary keys before migrating. Refuter objected only to whose (operator): the reader changed it to
    mixed, backed by the token balance and totalClaimableAmount (owed to claimers; the rest is stakers'' stake).'
related: []
---

## What happens

Every stake settlement and unstake needs the stake notary's ECDSA signature, and every claim the claim notary's. If a notary account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [settleStakeCommitments and settleClaim](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) require the recovered signer to equal the stored notary.
- [setStakeNotaryAddress and setClaimNotaryAddress](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) let the operator, an account without code, replace them.

## Reviewer notes

### Mechanism

settleStakeCommitments (line 640), startTimelockedUnstake (714) and unstake (821) recover the stake notary's signature with OpenZeppelin ECDSA and require it to equal stakeNotaryAddress; settleClaim (924) requires the claim notary's signature to equal claimNotaryAddress. At the block the stake notary is 0x9f2b5b6b... and the claim notary 0x65662fac..., both accounts without code. setStakeNotaryAddress (488-496) and setClaimNotaryAddress (509-517) are onlyOperator (OperatorRole line 56); the one OPERATOR_ROLE member is 0x320150a4..., an account without code with nonce 5. The setter comments warn that commitments co-signed by the old notary cannot be settled after the change, so held commitments must be re-signed by the new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a notary with real code: the runtime code has no isValidSignature selector.
- Ruled out: a notary with code today: both notary accounts have no code at the block.
- Ruled out: the stakers' own signatures, rechecked at settlement: the separate signature-rechecked card on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
