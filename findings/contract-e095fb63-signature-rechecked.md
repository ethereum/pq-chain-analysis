---
id: contract-e095fb63-signature-rechecked
format: 2
title: Channel receivers lose paid tokens if the sender's account takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: a sender that takes real code closes on a low balance, and the receiver's signed proof fails."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe095fb63a37f06db4d7d4ca63f2449efa405e412"
  name:
  project:
  label:
  code: decompiled
  code_url: code/f5120060fd70822e789ce71acb735ecbacd8ea139e6bf2b208d7d09621e35338.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x69b3bb7355d49ec0cb8503ff449f8758d7866733"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Receivers should close open channels with the sender's latest balance proof now; open no new channels here."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  has: 1515612c9957600080fd5b6020850151925060408501519150606085015160001a9050601b8160ff161015612cc457601b810190505b601b8160ff161480612cd95750601c8160ff16145b1515612ce457600080fd5b600186828585604051600081526020016040526000604051602001526040518085600019166000191681526020018460ff1660ff16815260200183600019166000191681526020018260001916600019168152602001945050505050602060405160208103908084039060008661646e5a03f1
  says: the runtime recovers signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: close
  selector: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: uncooperativeClose(address,uint32,uint192)
  says: the sender starts a close on a balance it names
  for:
  - what
  - evidence-1
- id: coop-close
  selector: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: cooperativeClose(address,uint32,uint192,bytes,bytes)
  says: the answer needs the sender's signature on a newer balance
  for:
  - what
  - evidence-1
  - justification
- id: settle
  selector: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: settle(address,uint32)
  says: the sender settles after the challenge period
  for:
  - what
  - justification
- id: token
  call: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: token()(address)
  is: '0xa87c3ec87eb802aad080df0adb331e504d327e5d'
  says: the channels hold this token
  for:
  - evidence-2
- id: held
  call: '0xa87c3ec87eb802aad080df0adb331e504d327e5d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  is: '50000000000000000000'
  says: the contract holds 50 DALA
  for:
  - evidence-2
  - whose
- id: period
  call: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: challenge_period()(uint32)
  is: '500'
  says: the challenge period
  for:
  - notes
- id: owner
  call: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: owner_address()(address)
  is: '0x69b3bb7355d49ec0cb8503ff449f8758d7866733'
  says: the owner address
  for:
  - admin
- id: trusted-add
  selector: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: addTrustedContracts(address[])
  says: the owner can add trusted contracts
  for:
  - admin
  - upgradeable
- id: trusted-remove
  selector: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
  fn: removeTrustedContracts(address[])
  says: the owner can remove trusted contracts
  for:
  - admin
  - upgradeable
- id: no-upgrade
  selector: '0xe095fb63a37f06db4d7d4ca63f2449efa405e412'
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
  - action
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: uncooperativeClose 0x323cb59b (L235) sets the sender's unsigned balance; cooperativeClose 0x1c6f609b (L374) needs the sender's ECDSA proof; withdraw (L294) is shut once closing starts"
  claims: "564718fc3b2bfde2561c002c8b1ad9f9bc46f128824f4258db4ea8ba959d2da5"
related: []
---

## What happens

A sender signs rising balances for a receiver, who serves against them. The sender can close naming a low balance, with no signature; the receiver's answer, a newer balance, needs the sender's signature. If the sender takes real code, that answer fails and the sender settles on the low balance.

## Evidence

- [cooperativeClose](code/f5120060fd70822e789ce71acb735ecbacd8ea139e6bf2b208d7d09621e35338.sol) recovers the sender's balance proof with ecrecover; the receiver's answer needs the sender's signature.
- [The contract](https://etherscan.io/address/0xe095fb63a37f06db4d7d4ca63f2449efa405e412) holds 50 DALA. Its owner only manages trusted contracts and cannot change the signature check.

## Reviewer notes

### Mechanism

uncooperativeClose (0x323cb59b) lets the sender close on a balance it names, unsigned, so the sender can open a challenge on that balance. cooperativeClose (0x1c6f609b) recovers the sender's balance proof and the receiver's closing signature. settle (0x5a8e9d66) pays after the challenge period. The receiver's newer proof carries the sender's signature, which the sender's code gains by refusing; the receiver loses.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: its owner only manages trusted contracts and cannot change the signature check.
- Holdings: 50 DALA at the block; the token is not in the value list, so value is $0.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
