---
id: paymentchannels-d60eea94-rotate-signer-before-migrating
format: 2
title: PaymentChannels notary key must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the notary moves its own account to real code; the operator can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  name: PaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6594
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Before the notary account takes real code, set a new notary key and have it re-sign the commitments still
  held.
evidence_level: source
checks:
- id: stake-notary-req
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 788
  has: require(recoveredStakeNotaryAddress == stakeNotaryAddress
  says: settlement requires the stake notary's signature
  for:
  - evidence-1
  - justification
  - what
- id: unstake-notary-req
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 973
  has: require(recoveredStakeNotaryAddress == stakeNotaryAddress
  says: unstake requires the stake notary's signature
  for:
  - what
- id: claim-notary-req
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 1033
  has: require(recoveredClaimNotaryAddress == claimNotaryAddress
  says: a claim requires the claim notary's signature
  for:
  - evidence-1
  - justification
  - what
- id: reserve-notary-req
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 1116
  - 1117
  has: recoveredReserveNotaryAddress == reserveNotaryAddress
  says: reserve settlement requires the reserve notary's signature
  for:
  - evidence-1
  - what
- id: set-stake
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 642
  - 650
  has: stakeNotaryAddress = _newStakeNotaryAddress;
  says: the operator replaces the stake notary
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-claim
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 663
  - 671
  has: claimNotaryAddress = _newClaimNotaryAddress;
  says: the operator replaces the claim notary
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-reserve
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 678
  - 686
  has: reserveNotaryAddress = _newReserveNotaryAddress;
  says: the operator replaces the reserve notary
  for:
  - action
  - evidence-2
  - what
- id: rotate-voids
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 634
  - 640
  has: will not be able to be settled once this change is made
  says: commitments co-signed by the old notary must be re-signed after a change
  for:
  - action
- id: operator
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 0
  is: '0xa63717a9d0662355cffa2be6ae1badd8fdfb2093'
  says: the operator role holder at the block
  for:
  - evidence-2
  - justification
- id: operator-count
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '1'
  says: one account holds the operator role
  for:
  - notes
- id: operator-code
  code: '0xa63717a9d0662355cffa2be6ae1badd8fdfb2093'
  is: empty
  says: the operator is an account without code
  for:
  - evidence-2
- id: stake-notary
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: stakeNotaryAddress()(address)
  is: '0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84'
  says: the stake notary key
  for:
  - what
- id: claim-notary
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: claimNotaryAddress()(address)
  is: '0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84'
  says: the claim notary key is the same
  for:
  - what
- id: reserve-notary
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: reserveNotaryAddress()(address)
  is: '0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84'
  says: the reserve notary key is the same
  for:
  - what
- id: notary-code
  code: '0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84'
  is: empty
  says: the notary has no code
  for:
  - notes
- id: no-1271
  bytecode: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  is: '3654015715019611819'
  says: the contract's ETH
  for:
  - whose
- id: claimable
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: totalClaimableAmount()(uint256)
  is: '3392185098471323937'
  says: ETH owed to claimers; the rest is stakers' stake and reserve
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d60eea94, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: 3.392 of 3.654 ETH is owed to claimers and the rest is stakers'' stake; should be users
    (or mixed), not the operator''s own (the card was edited after this answer)'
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

Stake settlements, unstakes, claims and reserve settlements each need one notary's ECDSA signature; one key fills all three notary roles. If that account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [settleStakeCommitments, claim and settleReserveCommitments](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) require the recovered signer to equal the stored notary.
- [setStakeNotaryAddress, setClaimNotaryAddress, setReserveNotaryAddress](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) let the operator replace them.

## Reviewer notes

### Mechanism

settleStakeCommitments (line 788), startTimelockedUnstake (863) and unstake (973) require the recovered stake notary signature to equal stakeNotaryAddress; claim (1033) requires claimNotaryAddress; settleReserveCommitments (1117) requires reserveNotaryAddress. All three are 0x7b4c1a2e... at the block, an account without code. The setters (642-650, 663-671, 678-686) are onlyOperator; the one OPERATOR_ROLE member is 0xa63717a9..., an account without code that has sent no transaction (presumed live). The setter comments warn that commitments co-signed by the old notary cannot be settled after a change, so they must be re-signed by the new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a notary with real code: the runtime code has no isValidSignature selector.
- Ruled out: a notary with code today: the notary account has no code at the block.
- Ruled out: the stakers' own signatures, rechecked at settlement: the separate signature-rechecked card on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
