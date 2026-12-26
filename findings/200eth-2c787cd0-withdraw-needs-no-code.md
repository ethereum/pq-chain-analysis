---
id: 200eth-2c787cd0-withdraw-needs-no-code
format: 2
title: 'Investors who move their account to code can no longer take their dividends'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless an investor moves its account to code; then the only payout of its dividends refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f"
  name: "_200eth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 38
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Take the dividends before the account moves to code; the check can''t be changed.'
evidence_level: onchain
checks:
- id: gate
  source: '0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f'
  file: _200eth.sol
  line: 537
  has: require(!isContract(addr),"msg.sender must wallet");
  says: the dividend payout refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f'
  file: _200eth.sol
  line: 417
  has: size := extcodesize(_addr)
  says: isContract reads the account's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f'
  file: _200eth.sol
  line: 692
  has: if (addr.send(value)) {
  says: dividends are sent to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f'
  data: '0xd50030ad'
  from: '0xb37cd34c5451a145a7f9a321cffca1e8ed322904'
  is: 0x
  says: an investor without code can take its dividends
  for:
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f'
  data: '0xd50030ad'
  from: '0xb37cd34c5451a145a7f9a321cffca1e8ed322904'
  override:
    '0xb37cd34c5451a145a7f9a321cffca1e8ed322904':
      code: '0x00'
  reverts_with: msg.sender must wallet
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: count
  call: '0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f'
  fn: investorsNumber()(uint256)
  args: []
  is: 5
  says: five investors are stored
  for:
  - evidence-2
  - notes
- id: free
  call: '0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f'
  fn: balanceETH()(uint256)
  args: []
  is: 24000000000000000
  says: 0.024 ETH is free for dividends
  for:
  - evidence-2
  - whose
  - notes
- id: inv1-code
  code: '0x77027ed4160c9a16682ffb4eb92ce47827aa0a81'
  is: empty
  says: investor 1 has no code at the block
  for:
  - evidence-2
  - notes
- id: inv2-code
  code: '0x6bc227b431a97c0fefbe538e6a497835f4c24f48'
  is: empty
  says: investor 2 has no code at the block
  for:
  - evidence-2
  - notes
- id: inv3-code
  code: '0x9794a91b23bc5e713a53b158be9926b3ce646f6f'
  is: empty
  says: investor 3 has no code at the block
  for:
  - evidence-2
  - notes
- id: inv4-code
  code: '0x65caf645185e2361c70b099ff579e0d54e5765be'
  is: empty
  says: investor 4 has no code at the block
  for:
  - evidence-2
  - notes
- id: inv5-code
  code: '0xb37cd34c5451a145a7f9a321cffca1e8ed322904'
  is: empty
  says: investor 5 has no code at the block
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29d7f-8f16-773c-95ea-6350136da2ff, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getMyDividends and the fallback refuse a caller with code; five investors, none with code, and 0.024 ETH free for dividends at the block."
  claims: "0b75dc3d0d28d54d9d1453aa5c9f1d0d8f909b85266b11c95ebbc18116065ecb"
related: []
---

## What happens

_200eth pays each investor daily dividends out of the ETH it holds, only when the investor itself calls for them. That call refuses an account that has code. An investor whose account moves to code can no longer take what the contract owes it, and nobody else can take it out for it.

## Evidence

- [getMyDividends](https://etherscan.io/address/0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f#code) checks the caller's code size and refuses any account that has code; the fallback and doInvest make the same check.
- [The contract](https://etherscan.io/address/0x2c787cd0b4b342b5d4606e4fca61a9d85fd6d32f#code) has 0.024 ETH free for dividends and five investors, none with code today. 0xb37cd34c can take its share now, but not once it has code.

## Reviewer notes

### Mechanism

getMyDividends and an empty transfer both reach _getMyDividents, which requires that the caller has no code, works out the caller's dividends since its last payout and sends them. doInvest has the same check, so an investment can't trigger the payout either. No function pays another account's dividends, and the owner can only start a new round.

What it holds for accounts that already have code: nothing. The current round has five investors (0x77027ed4, 0x6bc227b4, 0x9794a91b, 0x65caf645, 0xb37cd34c), read from the investor store at 0x2e56d925, and none has code at the block. Three of them invested 0.01 ETH each; the other two hold referral bonuses.

The balance is 0.0255 ETH, of which 0.0015 ETH is set aside for the last investors and for fees. The dividends recorded are larger than the rest, and the contract pays what it has to whoever asks first. When 0.005 ETH or less is left, it closes the round and sends the remainder to the project.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block from 0xb37cd34c: the payout succeeds, and is refused with "msg.sender must wallet" once the account has one byte of code.
- Ruled out: a payout by the owner or another account on an investor's behalf: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: found while reading contracts that pay by 2,300-gas transfer; filed as a PQ-26 candidate on the lead's word.
- 2026-12-22: #4537: Evidence 1 reworded to name the fallback and doInvest; confirmed by a second reader: every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; none has code at 26,699,774.
