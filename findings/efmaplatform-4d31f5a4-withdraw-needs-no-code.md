---
id: efmaplatform-4d31f5a4-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot withdraw their ETH from this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the user moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81"
  name: "EFMAPlatform"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x888888d637f6988021f35c3006afd6be77ceb788"
value:
  usd: 15
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81'
  file: EFMAPlatform.sol
  line: 198
  has: require(AddressUtils.isContract(msg.sender) == false, "sorry, only human allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81'
  file: EFMAPlatform.sol
  line: 663
  has: size := extcodesize(addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81'
  file: EFMAPlatform.sol
  line: 275
  has: msg.sender.transfer(_balance);
  says: the exit pays the user
  for:
  - what
  - notes
- id: plain-stake
  call: '0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81'
  data: '0xf8b2cb4f000000000000000000000000888888d637f6988021f35c3006afd6be77ceb788'
  is: '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  says: 0x888888d6 is owed 0.00100006 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81'
  data: '0x3ccfd60b'
  from: '0x888888d637f6988021f35c3006afd6be77ceb788'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81'
  data: '0x3ccfd60b'
  from: '0x888888d637f6988021f35c3006afd6be77ceb788'
  override:
    '0x888888d637f6988021f35c3006afd6be77ceb788':
      code: '0x00'
  reverts_with: sorry, only human allowed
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
  - '0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller; owner fees and human-gated help paths noted; no other user balance payout."
  claims: "6f0ba1d2543355d4e37416d003ce25308797f5238bf6167d00326595eb7682b0"
related: []
---

## What happens

This contract keeps a balance for each user and pays it only in withdraw, which refuses a caller that has code. A user whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x4d31f5a4ea035872d11efb4ff2d6ed9bb3a58e81#code) refuses any caller that has code, with "sorry, only human allowed".
- [The only user](https://etherscan.io/address/0x888888d637f6988021f35c3006afd6be77ceb788) that is owed 0.00100006 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries isHuman, which reads the caller's code size, and pays the caller its recorded balance when it is at least 0.001 ETH. The owner can send the collected fees to a team wallet, but no user's balance.

At the block, 1 user is owed 0.00100006 ETH; it has no code. The contract holds 0.01 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x888888d6, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
