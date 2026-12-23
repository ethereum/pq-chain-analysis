---
id: contract-c1574fe0-signature-rechecked
format: 2
title: Channel receivers lose paid tokens if the sender's account takes real code
status: candidate
severity: CRITICAL
justification: "No update path: a sender that takes real code closes on a low balance, and the receiver's signed proof fails."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc1574fe0c36ebd7787e75302634917fd24e7ea90"
  name:
  project:
  label:
  code: decompiled
  code_url: code/aadc8a77f42a683f78a35db88754196cde35357b4ddea6674b64b0d5a2754498.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc5075799c8d1e286bc7dc0f285668499ddb5286d"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Receivers should close open channels with the sender's latest balance proof now; open no new channels here."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  has: 15156116f057600080fd5b6020850151925060408501519150606085015160001a9050601b8160ff16101561171b57601b810190505b601b8160ff1614806117305750601c8160ff16145b151561173b57600080fd5b600186828585604051600081526020016040526000604051602001526040518085600019166000191681526020018460ff1660ff16815260200183600019166000191681526020018260001916600019168152602001945050505050602060405160208103908084039060008661646e5a03f1
  says: the runtime recovers signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: close
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: uncooperativeClose(address,uint32,uint192,bytes)
  says: the sender starts a close on a balance it signed
  for:
  - what
  - evidence-1
- id: coop-close
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: cooperativeClose(address,uint32,uint192,bytes,bytes)
  says: the answer needs the sender's signature on a newer balance
  for:
  - what
  - evidence-1
  - justification
- id: settle
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: settle(address,uint32)
  says: the sender settles after the challenge period
  for:
  - what
  - justification
- id: token
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: token()(address)
  is: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  says: the channels hold this token
  for:
  - evidence-2
- id: held
  call: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  is: '0'
  says: the contract holds 0 RDN
  for:
  - evidence-2
  - whose
- id: period
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: challenge_period()(uint32)
  is: '8640'
  says: the challenge period
  for:
  - notes
- id: owner
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: owner_address()(address)
  is: '0xc5075799c8d1e286bc7dc0f285668499ddb5286d'
  says: the owner address
  for:
  - admin
- id: version
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: setLatestVersionAddress(address)
  says: the owner can only point to a newer version
  for:
  - admin
  - upgradeable
- id: no-upgrade
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related: []
---

## What happens

A sender signs rising balances for a receiver, who serves against them. The sender can close with a low balance it signs in its own call; the receiver's answer, a newer balance, needs the sender's signature. If the sender takes real code, that answer fails and the sender settles on the low balance.

## Evidence

- [uncooperativeClose and cooperativeClose](code/aadc8a77f42a683f78a35db88754196cde35357b4ddea6674b64b0d5a2754498.sol) recover the balance proof signer with ecrecover; the receiver's answer needs the sender's signature.
- [The contract](https://etherscan.io/address/0xc1574fe0c36ebd7787e75302634917fd24e7ea90) holds 0 RDN. Its owner can only point to a newer version and cannot change the signature check.

## Reviewer notes

### Mechanism

uncooperativeClose (0x8df48935) recovers the balance-proof signer and requires it to be msg.sender, so the sender can open a challenge on a balance it signed. cooperativeClose (0x1c6f609b) recovers the sender's balance proof and the receiver's closing signature. settle (0x5a8e9d66) pays after the challenge period. A sender whose account has real code can vouch for its own close, but the receiver's newer proof carries the sender's signature, which the sender's code gains by refusing; the receiver loses.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: its owner can only point to a newer version and cannot change the signature check.
- Holdings: 0 RDN at the block; the token is not in the value list, so value is $0.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
