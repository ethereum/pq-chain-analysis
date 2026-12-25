---
id: contract-9e99758a-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake once ZC unstaking opens'
status: confirmed
severity: INFORMATIONAL
justification: 'Unstaking is closed today; once the owner opens it, an account with code is still refused.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Send stakers with code their ZC by hand, or name another way out, before unstaking opens.'
evidence_level: onchain
checks:
- id: closed
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  data: '0x2e17de780000000000000000000000000000000000000000000011b6e23da6f5d3480000'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  reverts_with: Unstake is not enabled
  says: today unstake fails for an account without code
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: open
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  data: '0x2e17de780000000000000000000000000000000000000000000011b6e23da6f5d3480000'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  is: 0x
  override:
    '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000101fdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  says: with unstaking on, an account without code can unstake its whole stake
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: coded
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  data: '0x2e17de780000000000000000000000000000000000000000000011b6e23da6f5d3480000'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  override:
    '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000101fdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
    '0xd42bfaf36accbff2ec678a75986fc46694da8dcf':
      code: '0x00'
  reverts_with: Contract not allowed
  says: with unstaking on, the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: owner
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  fn: owner()(address)
  is: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  says: the contract has one owner
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: set-unstake
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  data: '0xe00a91890000000000000000000000000000000000000000000000000000000000000001'
  from: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  is: 0x
  says: the owner can turn unstaking on
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: set-withdraw
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  data: '0x9648b8e30000000000000000000000000000000000000000000000000000000000000001'
  from: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  is: 0x
  says: the owner can turn the withdrawal of unstaked ZC on
  for:
  - evidence-2
  - notes
- id: set-other
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  data: '0xe00a91890000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: nobody else can
  for:
  - evidence-2
  - notes
- id: take
  call: '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  data: '0x1593dee100000000000000000000000045f5c79df615b807bd257cfa4961a5cb0e01e6f0000000000000000000000000d42bfaf36accbff2ec678a75986fc46694da8dcf0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  is: 0x
  says: the owner can send ZC out of the contract to an account it names
  for:
  - action
  - notes
- id: held
  call: '0x45f5c79df615b807bd257cfa4961a5cb0e01e6f0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db'
  is: 218237607090589530475849
  says: the contract holds 218,237.61 ZC
  for:
  - evidence-3
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a193-7f9f-7654-bc90-2a628ccb135a, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The contract holds 218,237.61 ZC staked by 29 accounts; unstake refuses accounts with code and both flags are off; the owner can turn them on by direct calls and none of the 29 has code."
  claims: "f92849aa2159c7a6395449b5928d81fafcbe4c5cf54304cce7511a416c65fea1"
related: []
---

## What happens

This contract keeps the ZC that 29 presale buyers staked. unstake and the withdrawal after it refuse an account that has code. Both are switched off today, so nobody can take ZC out. If the owner turns them on, only accounts without code get their stake back.

## Evidence

- [unstake](https://etherscan.io/address/0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db#code) works for an account without code and answers "Contract not allowed" once it has code, both run with unstaking switched on.
- Unstaking is off today. [The owner](https://etherscan.io/address/0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993) can turn it, and the withdrawal, on by a direct call.
- The contract holds [218,237.61 ZC](https://etherscan.io/address/0x45f5c79df615b807bd257cfa4961a5cb0e01e6f0), exactly the 29 stakes.

## Reviewer notes

### Mechanism

The presale staked for its buyers (0xadc9772e). A staker gets out in two steps: unstake moves its stake to a waiting balance, and 0xd7c7b8d9 pays the waiting balance after a delay. Both read the caller's code size. The path is dormant: unstake needs the flag in byte 21 of slot 7, which 0xe00a9189(bool) sets, and the withdrawal needs byte 22, which 0x9648b8e3(bool) sets. Only the owner can call either. The owner can also send ZC out of the contract to any account (0x1593dee1), so it could pay a refused staker by hand; nothing obliges it to.

### Checks

- eth_getCode at block 26,660,000: 9,823 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993
- Sourcify and Routescan for 0x9e99758a1fa4ec15ce2c65ae9d2cb3e874b413db: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The staking records in the contract's state at the block hold 218,237.61 ZC for 29 accounts, exactly the ZC the contract holds. None of the 29 has code.
- ZC has no price source here, so the value on this card leaves it out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as dormant on the lead's answer (03:52 UTC): closed for everyone today, and the owner can open it.
- 2026-12-24: #5097: at 26,690,000, 29 accounts; at 26,699,774, the number refused is not established.
