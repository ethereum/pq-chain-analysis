---
id: multisig2of3-dcaab14b-wallets-fixed-signers
format: 2
title: Unchained 2-of-3 multisig locks if two owners move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; the three owners are fixed, so funds lock once two of them
  do.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  name: MultiSig2of3
  code: verified
  code_url: https://etherscan.io/address/0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4#code
  copies: 58
  family: 59a9bd0d15960ac5016b33d00fc3bd3c
  upgradeable: 'no'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: rec
  source: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  file: MultiSig2of3.sol
  lines:
  - 151
  - 158
  has: address addr1 = ecrecover(
  says: spend recovers two ECDSA signatures
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  file: MultiSig2of3.sol
  lines:
  - 191
  - 203
  has: require(owners[addr2], "5");
  says: both recovered addresses must be distinct owners
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  file: MultiSig2of3.sol
  lines:
  - 65
  - 79
  has: owners[owner3] = true;
  says: exactly three owners are written, only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spend
  source: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  file: MultiSig2of3.sol
  lines:
  - 111
  - 137
  has: destination.transfer(value);
  says: spend is the only outflow and needs the two signatures
  for:
  - action
  - what
- id: deploy
  tx: '0xa42119bdc970816da8bc57588a118368886b7abe37d29a3dedd22e15d79c6a1b'
  ok: true
  says: the deployment that passed the three owners to the constructor
  for:
  - evidence-2
  - justification
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  is: '10000000000000000'
  says: the wallet holds 0.01 ETH
  for:
  - action
  - what
  - whose
- id: o0
  storage: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  slot: '0xf4db2a5cd5635c842a25de1f2b2c7c1db749bcea877dc9ec759f7f39b7c2ba6a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x4094a7737772767a3f4026a919d707ffdb1927a6 is an owner
  for:
  - justification
  - what
  - whose
- id: o1
  storage: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  slot: '0x0aced09d6c37af0f64f3d516667960047fb187370e2af52687a775b4aee67d9d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1a57b4b16c22f1ddfbe277e192c9276701db1e8e is an owner
  for:
  - justification
  - what
  - whose
- id: o2
  storage: '0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4'
  slot: '0x66ab3885b94a5915f9d33a15b2d6577ccc13da15cee6a5ee7c553f03fcb204af'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9d70d9c3354bc372c6eb41a9d2a7a9d2deb6f63e is an owner
  for:
  - justification
  - what
  - whose
- id: c0
  code: '0x4094a7737772767a3f4026a919d707ffdb1927a6'
  is: empty
  says: owner 0 has no code
  for:
  - what
- id: c1
  code: '0x1a57b4b16c22f1ddfbe277e192c9276701db1e8e'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: c2
  code: '0x9d70d9c3354bc372c6eb41a9d2a7a9d2deb6f63e'
  is: empty
  says: owner 2 has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-dcaab14b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unchained Multisig2of3 (0.01 ETH, never spent; 58 copies, the card is this address): spend needs
    two ECDSA signatures from the three owners fixed at deployment. Locks once two owners take real code. Re-rated
    HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet spends only with ECDSA signatures from two of its three fixed owners, all keys with no code today. Owners cannot change. Once two owners' accounts take real code, the 0.01 ETH it holds locks for good.

## Evidence

- [spend](https://etherscan.io/address/0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4#code) recovers two signatures and requires two distinct owners; owners are written only in the constructor.
- [Deployment](https://etherscan.io/tx/0xa42119bdc970816da8bc57588a118368886b7abe37d29a3dedd22e15d79c6a1b) set the three owners.

## Reviewer notes

### Mechanism

spend (lines 111-137) requires _validSignature, which recovers two signatures with ecrecover (lines 151-158) and requires them to be distinct entries of the private owners mapping (lines 191-203). The constructor (lines 65-79) writes exactly three owners and nothing else writes the mapping. The deployment transaction passed 0x4094a7737772767a3f4026a919d707ffdb1927a6, 0x1a57b4b16c22f1ddfbe277e192c9276701db1e8e and 0x9d70d9c3354bc372c6eb41a9d2a7a9d2deb6f63e; their mapping slots read true at the block and none has code. spendNonce is 0: the wallet has never spent.

### Checks

- Header facts: this address alone, at block 26,438,999; 58 addresses run this code.
- Ruled out: an ERC-1271 or direct-call path: spend has none.
- Ruled out: another outflow: the contract has only spend and the payable fallback.
- Ruled out: a fixed gas amount: ecrecover is called with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
