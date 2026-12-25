---
id: paymentchannels-affa8300-signer-key
format: 2
title: "Staking channels pay claims on one notary's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key claims the pool set aside for claimers; the operator can only set another ECDSA key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  name: "PaymentChannels"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 86812
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a version that checks a post-quantum notary signature, and move the pool and stakes there."
evidence_level: source
checks:
- id: "claim-notary-req"
  source: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  file: "contracts/PaymentChannels.sol"
  line: 924
  has: "require(recoveredClaimNotaryAddress == claimNotaryAddress"
  says: "a claim requires the claim notary's signature"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "stake-notary-req"
  source: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  file: "contracts/PaymentChannels.sol"
  line: 640
  has: "require(recoveredStakeNotaryAddress == stakeNotaryAddress"
  says: "settlement requires the stake notary's signature"
  for:
  - notes
- id: "unstake-notary-req"
  source: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  file: "contracts/PaymentChannels.sol"
  line: 821
  has: "require(recoveredStakeNotaryAddress == stakeNotaryAddress"
  says: "unstake requires the stake notary's signature"
  for:
  - notes
- id: "set-claim"
  source: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  file: "contracts/PaymentChannels.sol"
  lines: [509, 517]
  has: "claimNotaryAddress = _newClaimNotaryAddress;"
  says: "the operator replaces the claim notary"
  for:
  - evidence-3
  - justification
- id: "operator"
  call: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", 0]
  is: "0x320150a40212de9c7810c030949d9ef1e8d12660"
  says: "the operator role holder at the block"
  for:
  - evidence-3
  - justification
- id: "claim-notary"
  call: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  fn: "claimNotaryAddress()(address)"
  is: "0x65662face20893aced8acb8eaf09fb8c1a7438d1"
  says: "the claim notary key"
  for:
  - what
  - evidence-1
- id: "no-1271"
  bytecode: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - notes
- id: "weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"]
  is: "55671928962132100985"
  says: "the contract holds 55.67 WETH"
  for:
  - what
  - whose
- id: "claimable"
  call: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  fn: "totalClaimableAmount()(uint256)"
  is: "28386251687655107379"
  says: "28.39 WETH is owed to claimers; the rest is stakers' stake"
  for:
  - what
  - evidence-1
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: settleClaim (PaymentChannels.sol 924-928) pays up to totalClaimableAmount, 28.39 WETH, on the claim notary's ECDSA signature; the operator only sets another address"
  claims: "1db79cbf51c7e520fc8cbbff7d74302d202fbfbdde214eb45388b42fe68dc2f4"
related:
- paymentchannels-affa8300-rotate-signer-before-migrating
---

## What happens

This contract holds WETH staked by users and a pool owed to claimers. A claim pays on one ECDSA signature of its claim notary. A quantum attacker who derives that key can sign itself a claim for the whole pool, about 28.4 WETH.

## Evidence

- [settleClaim](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) recovers the claim notary's signature with ECDSA and pays the amount it names, up to the claimable pool.
- The claimable pool is [28.39 WETH](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1).
- The [operator](https://etherscan.io/address/0x320150a40212de9c7810c030949d9ef1e8d12660) can set a new notary address, which still signs with ECDSA.

## Reviewer notes

### Mechanism

settleClaim (PaymentChannels.sol 908) checks only that the recovered address is claimNotaryAddress and the amount is within totalClaimableAmount; any account can be the claimer. Stake settlements and unstakes need the staker's own signature and the stake notary's, both ECDSA, so an attacker with both keys can also move a staker's balance into the claimable pool. The contract isn't a proxy. Rated MEDIUM (exposure rubric, step 3): a new contract that stakers and claimers move to.

### Checks

- eth_getCode at block 26,700,000: 14,615 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1: verified, name PaymentChannels
- value at block 26,700,000: 0.00 ETH + 1 priced token = $86,812
- Ruled out: a caller or claimer list: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000: the pool is WETH, not ETH; MEDIUM kept (exposure rubric, step 3: a new contract that stakers and claimers move to).
