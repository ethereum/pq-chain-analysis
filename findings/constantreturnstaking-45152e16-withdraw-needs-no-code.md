---
id: constantreturnstaking-45152e16-withdraw-needs-no-code
format: 2
title: 'A staker whose account has code cannot claim its iDYP rewards'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the staker moves its account to code; then claim, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x45152e167cc2ebd4011138f646dc80eec9c8582e"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x45152e167cc2ebd4011138f646dc80eec9c8582e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e"
value:
  usd: 0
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
  source: '0x45152e167cc2ebd4011138f646dc80eec9c8582e'
  file: ConstantReturnStaking.sol
  line: 821
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x45152e167cc2ebd4011138f646dc80eec9c8582e'
  file: ConstantReturnStaking.sol
  line: 188
  has: assembly { size := extcodesize(account) }
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x45152e167cc2ebd4011138f646dc80eec9c8582e'
  file: ConstantReturnStaking.sol
  line: 957
  has: require(Token(TRUSTED_TOKEN_ADDRESS).transfer(msg.sender, amount), "Could not transfer earned tokens.");
  says: claim pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0x45152e167cc2ebd4011138f646dc80eec9c8582e'
  data: '0x4e71d92d'
  from: '0x42c5134d23301b49a9105aafebfa650097c6460b'
  override:
    '0xbd100d061e120b2c67a24453cf6368e63f1be056':
      code: '0x5f3560e01c8063a9059cbb1461004d57806323b872dd1461004d57806342842e0e1461004d578063b88d4fde1461004d57806340c10f191461004d57698b20f2739816225fb8505f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb00000000000000000000000042c5134d23301b49a9105aafebfa650097c6460b000000000000000000000000000000000000000000008b13bc5e60ea682bff9e'
  says: 'claim sends 0x42c5134d 656,773 iDYP: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0x45152e167cc2ebd4011138f646dc80eec9c8582e'
  data: '0x4e71d92d'
  from: '0x42c5134d23301b49a9105aafebfa650097c6460b'
  is: 0x
  says: an account without code can take its rewards out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x45152e167cc2ebd4011138f646dc80eec9c8582e'
  data: '0x4e71d92d'
  from: '0x42c5134d23301b49a9105aafebfa650097c6460b'
  override:
    '0x42c5134d23301b49a9105aafebfa650097c6460b':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xbd100d061e120b2c67a24453cf6368e63f1be056'
  fn: balanceOf(address)(uint256)
  args:
  - '0x45152e167cc2ebd4011138f646dc80eec9c8582e'
  is: 657016707403839724042320
  says: the contract holds 657,016.71 iDYP
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim refuses a coded caller and pays an uncoded one; getNumberOfHolders is 1 and getStakersList reads its stake; claim returns 656,773 iDYP."
  claims: "731020abaf7a7d7cdf9b20569f286dbba161dd874f7db8d219a096d628c65cb9"
related: []
---

## What happens

This staking contract keeps iDYP rewards for its staker and pays them only in claim, which refuses a caller that has code. If the staker's account moves to code, it can no longer claim them.

## Evidence

- [claim](https://etherscan.io/address/0x45152e167cc2ebd4011138f646dc80eec9c8582e#code) refuses a caller that has code, with "No Contracts Allowed!".
- [The only staker](https://etherscan.io/address/0x42c5134d23301b49a9105aafebfa650097c6460b) that is owed 656,773 iDYP can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

claim carries noContractsAllowed, which reads the caller's code size and compares it with tx.origin, and pays the caller its rewards.

At the block, 1 staker can claim 656,773 iDYP; it has no code. The contract holds 657,016.71 iDYP. iDYP has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x42c5134d, which has no code, can call claim, and is refused once it has one byte of code.
- getNumberOfHolders is 1, and getStakersList reads its stake of 3,997,991.92 iDYP at the block. claim was run with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
