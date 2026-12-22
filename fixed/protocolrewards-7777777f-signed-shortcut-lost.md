---
id: protocolrewards-7777777f-signed-shortcut-lost
format: 2
title: Reward holders whose accounts take real code lose the signed withdraw
status: confirmed
severity: INFORMATIONAL
justification: Only the signed withdraw stops, and only for an account that moves to real code; the direct withdraw
  stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  name: ProtocolRewards
  project: zora
  code: verified
  code_url: https://etherscan.io/address/0x7777777f279eba3d3ad8f4e708545291a6fdba8b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1252
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Tell reward holders that withdrawWithSig stops once their account takes real code; withdraw keeps working.
evidence_level: source
checks:
- id: ecrecover
  source: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  file: src/ProtocolRewards.sol
  line: 225
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: withdrawWithSig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  file: src/ProtocolRewards.sol
  line: 227
  has: recoveredAddress != from
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-body
  source: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  file: src/ProtocolRewards.sol
  lines:
  - 151
  - 156
  has: address owner = msg.sender;
  says: withdraw acts on the caller's own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-fn
  selector: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  fn: withdraw(address,uint256)
  says: the deployed code has the direct withdraw
  for:
  - action
  - evidence-2
  - justification
- id: rewards
  source: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  file: src/ProtocolRewards.sol
  line: 99
  has: function depositRewards(
  says: creator and referral rewards are credited to balances held in this contract
  for:
  - what
- id: no-1271
  bytecode: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  fn: totalSupply()(uint256)
  is: 693935699849500000
  says: the contract holds ETH at the block (its balance)
  for:
  - what
- id: team
  source: '0x7777777f279eba3d3ad8f4e708545291a6fdba8b'
  file: src/ProtocolRewards.sol
  line: 88
  has: Used by Zora ERC-721
  says: the source names Zora's NFT contracts as its users
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7777777f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Reward holders whose accounts take real code lose the signed withdraw. ProtocolRewards holds ETH
    rewards that creators and referrals withdraw by a direct call or by an ECDSA signature. An account that takes
    real code can no longer use the signed withdraw; the direct withdraw and an EIP-7702 delegation keep working.
    Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawWithSig recovers via ecrecover and requires == from (ProtocolRewards.sol:225-227); direct withdraw at line 151 stays; no isValidSignature selector."
  claims: "c0e1de98a277f1bdc58b04f5a686756f5e9b6f90168baf4fd61b933df051b009"
related: []
---

## What happens

ProtocolRewards holds ETH rewards that creators and referrals withdraw by a direct call or by an ECDSA signature. An account that takes real code can no longer use the signed withdraw; the direct withdraw and an EIP-7702 delegation keep working.

## Evidence

- [withdrawWithSig](https://etherscan.io/address/0x7777777f279eba3d3ad8f4e708545291a6fdba8b#code) recovers the signer with ECDSA and requires it to equal `from`; it never asks the account.
- [withdraw](https://etherscan.io/address/0x7777777f279eba3d3ad8f4e708545291a6fdba8b#code) pays the caller's own balance to any address, with no signature.

## Reviewer notes

### Mechanism

withdrawWithSig (src/ProtocolRewards.sol, lines 212-252) builds the EIP-712 digest, recovers the signer with ecrecover (line 225) and requires it to equal from (line 227) before it debits balanceOf[from] and pays to. The code holds neither isValidSignature selector, so it never asks the account. withdraw (line 151) debits msg.sender's balance and pays any address with a plain call, so a holder whose account takes real code still withdraws by sending the transaction itself. ecrecover is called with all remaining gas, so no fixed-gas fault.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither selector is in the deployed code, and withdrawWithSig has no branch for one.
- Ruled out: locked funds: withdraw (line 151) lets the holder's own account choose where to send; withdrawFor (line 180) only pays the holder's own address.
- Ruled out: a fixed gas amount for the recovery: ecrecover in Solidity gets all remaining gas; the scanner found none.
- Ruled out: an unused address: it holds ETH here, and the source and selector were read at the deployed code (WITHDRAW_TYPEHASH matches).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
