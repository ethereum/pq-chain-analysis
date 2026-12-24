---
id: localethereumescrows-807f5668-own-signature-only-exit
format: 2
title: Escrow parties who take real code cannot authorise the arbitrator's ruling
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the arbitrator sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  name: LocalEthereumEscrows
  code: verified
  code_url: https://etherscan.io/address/0x807f5668ecb82f0076a44be07e56f90f72197826#code
  copies: 2
  family: 19f602bc04cb48b2419d43e914a8712d
  upgradeable: 'no'
  admin: '0x8456d17ef805e5b75db839275356973e757f5a3e'
value:
  usd: 26
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: no-vouch
action: Settle open trades, for example by the seller's release, before moving a buyer or seller account to real
  code.
evidence_level: source
checks:
- id: resolve
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 718
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: signatures are recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: party
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 166
  has: require(_signature == _buyer || _signature == _seller
  says: resolveDispute needs a signature by the buyer or the seller
  for:
  - evidence-1
  - justification
  - what
- id: arb
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 80
  has: require(msg.sender == arbitrator
  says: only the arbitrator resolves disputes
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 200
  has: require(msg.sender == _seller, "Must be seller");
  says: the seller releases by direct call
  for:
  - action
  - what
- id: markpaid
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 218
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer marks paid by direct call
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x807f5668ecb82f0076a44be07e56f90f72197826'
  is: '14376476000000000'
  says: 'ETH held at the block: 0.0144 ETH'
  for:
  - what
- id: resolve-gate
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 161
  has: ) external onlyArbitrator {
  says: resolveDispute carries the onlyArbitrator modifier
  for:
  - evidence-1
  - justification
  - what
- id: buyer-cancel
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 235
  - 236
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer cancels by a direct call
  for:
  - action
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- localethereumescrows-9f543912-own-signature-only-exit
---

## What happens

The arbitrator settles a disputed trade only with the buyer's or seller's ECDSA signature, and only the arbitrator sends that call. A party with real code could vouch only if that transaction called its wallet first, which nothing makes happen. Release and cancel stay open by direct call.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x807f5668ecb82f0076a44be07e56f90f72197826#code) runs only for the arbitrator and requires the recovered signer to be the trade's buyer or seller.

## Reviewer notes

### Mechanism

The same code family as 0x9f543912b88b98b7a2729ab9dc713217e52c3c75 (the same code), whose reviewed card (localethereumescrows-9f543912-own-signature-only-exit) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: whose, because its balance, 0.0144 ETH, is not the card's, on which whose money it is was judged.
- Left out here: check fees and what rests on it (evidence-2, whose, notes), because it gives FAIL: 0.
- Left out with those parts: check xfer.
- Left out with those parts: check dispute-pay.

### History

- 2026-12-23: Written by script from the reviewed card of the same code (localethereumescrows-9f543912-own-signature-only-exit), by tools/copies.py; no reader has read this address.
- 2026-12-24: justification set to its parent's, which was re-judged after this card was written (COPIES-FOLLOW-PARENT).
