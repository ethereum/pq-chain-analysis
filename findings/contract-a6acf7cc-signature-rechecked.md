---
id: contract-a6acf7cc-signature-rechecked
format: 2
title: Channel receivers lose paid tokens if the sender's account takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: a sender that takes real code closes on a low balance, and the receiver's newer proof fails."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa6acf7cc5e51e6e339eff656c092ba13339e4262"
  name:
  project:
  label:
  code: decompiled
  code_url: code/fac09de7e27ff518ea0fc872c0d0b77f0eb5cee9c9bb92ab2bc17973a5aedd4a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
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
  bytecode: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  has: 151561143757600080fd5b6020850151925060408501519150606085015160001a9050601b8160ff16101561146257601b810190505b601b8160ff1614806114775750601c8160ff16145b151561148257600080fd5b600186828585604051600081526020016040526000604051602001526040518085600019166000191681526020018460ff1660ff16815260200183600019166000191681526020018260001916600019168152602001945050505050602060405160208103908084039060008661646e5a03f1
  says: the runtime recovers signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: close
  selector: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  fn: uncooperativeClose(address,uint32,uint192,bytes)
  says: the sender starts a close on a balance it signed
  for:
  - what
  - evidence-1
- id: coop-close
  selector: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  fn: cooperativeClose(address,uint32,uint192,bytes,bytes)
  says: the sender's cooperative close needs the receiver's closing signature
  for:
  - notes
- id: settle
  selector: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  fn: settle(address,uint32)
  says: the sender settles after the challenge period
  for:
  - what
  - justification
- id: token
  call: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  fn: token()(address)
  is: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  says: the channels hold this token
  for:
  - evidence-2
- id: held
  call: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  is: '0'
  says: the contract holds 0 RDN
  for:
  - evidence-2
  - whose
- id: period
  call: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  fn: challenge_period()(uint32)
  is: '8640'
  says: the challenge period
  for:
  - notes
- id: no-owner
  selector: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: no-upgrade
  selector: '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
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
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  at: 26670000
  is: '0'
  says: the contract's ETH at block 26,670,000
  for:
  - notes
- id: stake-held
  call: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa6acf7cc5e51e6e339eff656c092ba13339e4262'
  at: 26670000
  is: '0'
  says: the contract holds none of its token
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The sender branch of uncooperativeClose 0x8df48935 is answered only by its receiver branch, which recovers the sender's signature; no owner or upgrade; CRITICAL per the lead's rule."
  claims: "c4b1fc9672dc388a1b4d48ac6b0dc6da280fcd2e54bd8bc223250eec669f0de6"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: held/stake-held read 0 RDN, eth-now 0 ETH, and the code moves only token(); uncooperativeClose's receiver branch needs the sender's signature; no owner or upgrade"
  claims: "88a444f2b4218261759e71896d7f707c2b098159c5092a8a55c44d8bb2fc2c94"
related: []
---

## What happens

A sender signs rising balances for a receiver, who serves against them. The sender can close with a low balance it signs in its own call; the receiver's answer, a newer balance, needs the sender's signature. If the sender takes real code, that answer fails and the sender settles on the low balance.

## Evidence

- [uncooperativeClose and cooperativeClose](code/fac09de7e27ff518ea0fc872c0d0b77f0eb5cee9c9bb92ab2bc17973a5aedd4a.sol) recover the balance proof signer with ecrecover; the receiver's answer needs the sender's signature.
- [The contract](https://etherscan.io/address/0xa6acf7cc5e51e6e339eff656c092ba13339e4262) holds 0 RDN. It has no owner and no upgrade function.

## Reviewer notes

### Mechanism

uncooperativeClose (0x8df48935) recovers the balance-proof signer and requires it to be msg.sender, so the sender can open a challenge on a balance it signed. The receiver's answer is the receiver branch of uncooperativeClose (0x8df48935), which settles at once on the sender's recovered balance proof. cooperativeClose (0x1c6f609b) is the sender's own call; it recovers the sender's balance proof and the receiver's closing signature. settle (0x5a8e9d66) pays after the challenge period. A sender whose account has real code can vouch for its own close, but the receiver's newer proof carries the sender's signature, which the sender's code gains by refusing; the receiver loses.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: it has no owner and no upgrade function.
- Holdings: 0 RDN at the block; the token is not in the value list, so value is $0.

- Stake (block 26,670,000): the contract holds 0 ETH (eth-now) and none of its token (stake-held), so no channel has anything at stake.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
