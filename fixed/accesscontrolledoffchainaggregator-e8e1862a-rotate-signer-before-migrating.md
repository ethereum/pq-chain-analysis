---
id: accesscontrolledoffchainaggregator-e8e1862a-rotate-signer-before-migrating
format: 2
title: JAAA NAV feed refuses reports once a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the owner can replace signer keys after funding owed
  LINK.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0xe8e1862a1c895874b2b8f6cac0848445fa4009af#code
  copies: 280
  family: 6b45b05e1d7332651cf9d689f15ce9d6
  upgradeable: 'no'
  admin: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
value:
  usd: 1357
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Fund at least the 256.41 LINK owed to oracles, then replace any signer key with setConfig before its account
  takes real code.
evidence_level: source
checks:
- id: rec
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregator.sol
  line: 666
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregator.sol
  line: 668
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: uniq
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregator.sol
  line: 669
  has: require(!signed[o.index], "non-unique signature");
  says: each signer counts once
  for:
  - evidence-1
  - what
- id: thr
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregator.sol
  line: 625
  has: require(_rs.length > r.hotVars.threshold, "not enough signatures");
  says: a report needs more signatures than the threshold
  for:
  - what
- id: hot
  storage: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  slot: '0x2b'
  is: '0x0000000000000000004a0500006de6042c364626774a525a99c90b31e1864bd7'
  says: slot 43 holds threshold byte 0x05 and round 0x4a beside the config digest
  for:
  - what
- id: nsig
  storage: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  slot: '0x29'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: slot 41, the signer list's length, is 16
  for:
  - what
- id: setcfg
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregator.sol
  lines:
  - 161
  - 170
  has: onlyOwner()
  says: setConfig is callable by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: loop
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregator.sol
  line: 188
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores the new signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/Owned.sol
  line: 58
  has: require(msg.sender == owner, "Only callable by owner");
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  fn: owner()(address)
  is: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  says: owner() returns 0x4cadde3de133ccb22718ff3ac3b54b86760895dd
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  is: empty
  says: the owner address has no code
  for:
  - notes
- id: ownernonce
  nonce: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  is: 3859
  says: the owner address has sent 3,859 transactions
  for:
  - notes
- id: desc
  call: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  fn: description()(string)
  is: JAAA NAV - Aave LlamaGuard
  says: description() returns JAAA NAV - Aave LlamaGuard
  for:
  - what
- id: ts
  call: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  fn: latestTimestamp()(uint256)
  is: '1763393975'
  says: latestTimestamp() returns 1763393975, 2025-11-17
  for:
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  is: '148001410000000000000'
  says: LINK balanceOf this address is 148.00141 LINK
  for:
  - whose
- id: paycall
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregator.sol
  line: 176
  has: payOracle(transmitter);
  says: setConfig pays each old transmitter's payee before removing it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payreq
  source: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  file: contract/OffchainAggregatorBilling.sol
  line: 415
  has: require(s_linkToken.transfer(payee, linkWeiAmount), "insufficient funds");
  says: payOracle requires the LINK transfer of what is owed to succeed
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: avail
  call: '0xe8e1862a1c895874b2b8f6cac0848445fa4009af'
  fn: linkAvailableForPayment()(int256)
  is: '-256411871590861820000'
  says: linkAvailableForPayment() returns -256.41 LINK
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8e1862a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/what-3/evidence-2/justification: setConfig reverts today (it must pay 404.4 LINK owed
    to oracles from 148.0 LINK); the action should say to fund the contract with at least 256.41 LINK, then call
    setConfig; whose: the LINK held is all owed to the oracles'' payees and withdrawFunds refuses the owner, so
    ''the operator''s own'' is wrong; the withdraw check does not back it (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): Chainlink JAAA NAV OCR aggregator needs 6 of 16 stored ECDSA signers;
    the owner must fund the LINK owed to oracles before setConfig can replace them. Refuter''s objections fixed
    by the author; reopened to back whose: operator (the LINK held is owed to the oracles).'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f1f694ddca258c7679fe6614ff59d532f08a99a8374cfd463f29a0a8d5741e9d"
related: []
---

## What happens

This JAAA NAV feed accepts a report only when at least 6 of its 16 stored signers sign it. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its last report is from 2025-11-17, so it is dormant; the owner can replace signers once it funds the LINK owed.

## Evidence

- [transmit](https://etherscan.io/address/0xe8e1862a1c895874b2b8f6cac0848445fa4009af#code) recovers each signature with ecrecover and requires a distinct stored signer.
- [setConfig](https://etherscan.io/address/0xe8e1862a1c895874b2b8f6cac0848445fa4009af#code) lets the owner replace the signer list after it pays the oracles what they are owed.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol 576-) requires msg.sender to be a registered transmitter (650-654), requires more signatures than the threshold (625), recovers each with plain ecrecover (666), requires the recovered address to hold Role.Signer (668) and each signer index to be unique (669). s_hotVars (slot 43) holds threshold 5 and round 74; s_signers (slot 41) has 16 entries, so at least 6 distinct signer keys must sign. setConfig (161-170, onlyOwner) first pays each old transmitter's payee (176, payOracle requires the transfer at Billing 415), then deletes the old signers and transmitters and stores new ones (188). owner() is 0x4cadde3de133ccb22718ff3ac3b54b86760895dd, an account without code that has sent 3,859 transactions; pendingOwner is 0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca. latestTimestamp is 1763393975 (2025-11-17); 16 transmitters are still set, so a report can still be sent. The contract holds 148.00 LINK while oracles are owed 404.41 LINK (linkAvailableForPayment is -256.41 LINK), so setConfig reverts until the owner funds the shortfall.

### Checks

- Header facts: this address alone, at block 26,438,999; 280 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: transmit calls only ecrecover and the Role.Signer lookup (666-668).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas; the only exact-gas call is to the validator, which is unset (slot 46 is zero).
- Ruled out: a direct path without signatures: transmit requires the signatures, and no other function writes a report.
- Ruled out: a signer already with code: the 16 stored signers had no code at the block (read one by one from s_signers).
- Ruled out: a transmit that fails on its sender's gas limit under EIP-8151: no replay of this address is listed in the dossier, and none was run.
- Ruled out: other copies of this code (280 addresses, for example 0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad and 0x789292457f8c5d601ce7b16d1ff13efd641ea6f9) have their own state and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
