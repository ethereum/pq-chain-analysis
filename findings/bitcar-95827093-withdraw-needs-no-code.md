---
id: bitcar-95827093-withdraw-needs-no-code
format: 2
title: 'Investors whose account has code cannot claim from this investment contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the investor moves its account to code; then getMyDividends, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x958270932685648c03537689b78714696345e11d"
  name: "BitCar"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x958270932685648c03537689b78714696345e11d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: gate
  source: '0x958270932685648c03537689b78714696345e11d'
  file: BitCar.sol
  line: 420
  has: require(msg.sender.isNotContract(), "only externally accounts");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x958270932685648c03537689b78714696345e11d'
  file: BitCar.sol
  line: 112
  has: length := extcodesize(addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x958270932685648c03537689b78714696345e11d'
  file: BitCar.sol
  line: 544
  has: msg.sender.transfer(dividends);
  says: the exit pays the investor
  for:
  - what
  - notes
- id: plain-stake
  call: '0x958270932685648c03537689b78714696345e11d'
  data: '0x900334b1000000000000000000000000b735add2ad24aabaea67a818ba2d06f5043caca4'
  is: '0x0000000000000000000000000000000000000000000000000fb1fb23728f11c7'
  says: 0xb735add2 has 1.13096 ETH of dividends on record
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x958270932685648c03537689b78714696345e11d'
  data: '0xd50030ad'
  from: '0xb735add2ad24aabaea67a818ba2d06f5043caca4'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x958270932685648c03537689b78714696345e11d'
  data: '0xd50030ad'
  from: '0xb735add2ad24aabaea67a818ba2d06f5043caca4'
  override:
    '0xb735add2ad24aabaea67a818ba2d06f5043caca4':
      code: '0x00'
  reverts_with: only externally accounts
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x958270932685648c03537689b78714696345e11d'
  is: 10000000000000000
  says: the contract holds 0.01 ETH
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getMyDividends refuses a coded caller and pays an uncoded investor; no other user payout reaches the balance."
  claims: "3d7ad1f2bc544af6dc874246f8d10a8528e9c718894ebe683250561b775ad37a"
related: []
---

## What happens

This contract paid daily dividends on ETH that users put in, and pays them only in getMyDividends, which refuses a caller that has code. An investor whose account moves to code can no longer claim what is left.

## Evidence

- [getMyDividends](https://etherscan.io/address/0x958270932685648c03537689b78714696345e11d#code) refuses any caller that has code, with "only externally accounts".
- [The only investor](https://etherscan.io/address/0xb735add2ad24aabaea67a818ba2d06f5043caca4) that has 1.13096 ETH of dividends on record can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

getMyDividends carries notFromContract, which reads the caller's code size, and pays the caller its dividends, or all the contract holds when that is less. Nothing pays an investment back.

At the block, 1 account has an investment on record, 0.02 ETH, and dividends that have grown to more than the 0.01 ETH the contract holds. It has no code. The next one to call takes all of the ETH, and the contract then starts over with an empty list. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xb735add2, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its investment, its dividends and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
