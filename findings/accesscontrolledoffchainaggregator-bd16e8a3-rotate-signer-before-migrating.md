---
id: accesscontrolledoffchainaggregator-bd16e8a3-rotate-signer-before-migrating
format: 2
title: USTB NAV feed signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; the owner can replace them with setConfig after funding
  the LINK owed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad#code
  copies: 280
  family: 6b45b05e1d7332651cf9d689f15ce9d6
  upgradeable: 'no'
  admin: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
value:
  usd: 4668
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add the LINK owed to oracles, then replace any signer key with setConfig before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: rec
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  line: 666
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  line: 668
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must hold the stored signer role
  for:
  - evidence-1
  - justification
  - what
- id: unique
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  line: 669
  has: require(!signed[o.index], "non-unique signature");
  says: each signer counts once
  for:
  - evidence-1
  - what
- id: enough
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  line: 625
  has: require(_rs.length > r.hotVars.threshold, "not enough signatures");
  says: a report needs more signatures than the threshold
  for:
  - evidence-1
  - what
- id: hot
  storage: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  slot: '0x2b'
  is: '0x00000000000000000074050000525504bb0e6d851755f1450549985b15f49ec0'
  says: slot 43 holds the packed config digest, epoch and round, threshold byte 05 and round 0x74
  for:
  - what
- id: nsig
  storage: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  slot: '0x29'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: slot 41 holds 16
  for:
  - what
- id: setcfg
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  lines:
  - 161
  - 170
  has: onlyOwner()
  says: setConfig carries the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payfirst
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  line: 176
  has: payOracle(transmitter);
  says: setConfig calls payOracle for each old transmitter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payreq
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregatorBilling.sol
  line: 415
  has: require(s_linkToken.transfer(payee, linkWeiAmount), "insufficient funds");
  says: payOracle requires the LINK transfer of the owed amount to succeed
  for:
  - action
  - evidence-2
- id: remove
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  line: 177
  has: delete s_oracles[signer];
  says: setConfig deletes each old signer's role
  for:
  - evidence-2
- id: store
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregator.sol
  line: 188
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores each new signer with the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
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
  call: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  fn: owner()(address)
  is: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  says: owner() returns 0x4cadde3de133ccb22718ff3ac3b54b86760895dd
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  is: empty
  says: 0x4cadde3de133ccb22718ff3ac3b54b86760895dd has no code
  for:
  - notes
- id: ownernonce
  nonce: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  is: 3859
  says: 0x4cadde3de133ccb22718ff3ac3b54b86760895dd has sent 3859 transactions
  for:
  - notes
- id: pending
  storage: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  slot: '0x1'
  is: '0x00000000000000000000000021f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: slot 1 holds 0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca
  for:
  - notes
- id: linkdue
  call: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  fn: linkAvailableForPayment()(int256)
  is: '-113830020772530120000'
  says: linkAvailableForPayment() returns -113830020772530120000
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: linkbal
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  is: '509001610000000000000'
  says: the LINK token reports a balance of 509001610000000000000 for the feed
  for:
  - evidence-3
  - whose
- id: payee
  source: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  file: contract/OffchainAggregatorBilling.sol
  line: 367
  has: require(msg.sender == s_payees[_transmitter], "Only payee can withdraw");
  says: withdrawPayment pays an oracle's LINK to the payee set for its transmitter
  for:
  - whose
- id: setrev
  call: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  data: '0x585aa7de00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000004e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000000000000000000000066000000000000000000000000000000000000000000000000000000000000006700000000000000000000000000000000000000000000000000000000000000680000000000000000000000000000000000000000000000000000000000000069000000000000000000000000000000000000000000000000000000000000006a000000000000000000000000000000000000000000000000000000000000006b000000000000000000000000000000000000000000000000000000000000006c000000000000000000000000000000000000000000000000000000000000006d000000000000000000000000000000000000000000000000000000000000006e000000000000000000000000000000000000000000000000000000000000006f0000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000007100000000000000000000000000000000000000000000000000000000000000720000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000000000007400000000000000000000000000000000000000000000000000000000000000100000000000000000000000007fe938306c296a457f12203dce8ef4d4ab444ec0000000000000000000000000a2c13eafa8417d5ee8f1b5d50b99d42cbfe910ba00000000000000000000000047b9161daf189017bf1b499455c65f9234df3fa300000000000000000000000018c930d5ea5e33a4b633cf52d5e83278a6080347000000000000000000000000c4fbad51f717546df09dea758a895f06ce4df8c50000000000000000000000001e1956cafdb99f8a757ef902b2a4c67f3122ffcc00000000000000000000000066e3dca826b04b5d4988f7a37c91c9b1041e579d000000000000000000000000d156c977cb92fc00e3a44f7856db3fcc9a0f28a7000000000000000000000000dda14a7c503341fc6fe9c002ca7524bf74ec89180000000000000000000000003daba1a7508c9de6039fcfda35b5c6d1c103c68f0000000000000000000000001589d072ac911a55c2010d97839a1f61b1e3323a000000000000000000000000f7c7aeaecd2349b129d5d15790241c32eee4607b000000000000000000000000f1595809de873a363d1647853c37da5506ed8da60000000000000000000000003e70292211fde00095408442766c7e56eb91176c000000000000000000000000a7767cdb3252397d9d6050acd84819afabcd2ff100000000000000000000000052e77f4356bb39cba841dc3e9c28ece86900d68a0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  reverts: true
  says: setConfig called from the owner with 16 new signers, the current transmitters and threshold 5 reverts
  for:
  - action
  - what
- id: desc
  call: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  fn: description()(string)
  is: USTB NAV - Aave LlamaGuard
  says: description() returns USTB NAV - Aave LlamaGuard
  for:
  - what
- id: round
  call: '0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad'
  fn: latestTimestamp()(uint256)
  is: '1762179059'
  says: latestTimestamp() returns 1762179059 (2025-11-03)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd16e8a3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): Chainlink USTB NAV OCR aggregator needs 6 of 16 stored ECDSA signers;
    the owner can replace them with setConfig once the LINK owed to oracles is funded. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f9272041b0bcf834d7c802a5548a03a2332df46d5598d4a597d226118d6776ab"
related: []
---

## What happens

This USTB NAV feed takes a report only with signatures from 6 of its 16 stored signers. A signer whose account takes real code stops counting; EIP-7702 delegations still work. Last report: 2025-11-03. The owner can replace signers once the feed holds the LINK it owes its oracles.

## Evidence

- [transmit](https://etherscan.io/address/0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad#code) recovers each signature with ecrecover and requires more than the threshold of distinct stored signers.
- [setConfig](https://etherscan.io/address/0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad#code) lets the owner replace the signer list, but first pays every oracle the LINK it is owed.
- [linkAvailableForPayment](https://etherscan.io/address/0xbd16e8a3a0f2b2ae8400c08c069c98d7c93e45ad#code) is negative: the feed owes its oracles about 113.8 LINK more than it holds.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol 576-) requires msg.sender to be a registered transmitter (649-654), more signatures than the threshold (625), recovers each with the ecrecover builtin (666), requires Role.Signer (668) and distinct signers (669). Slot 43 holds threshold 5 and round 116; slot 41 (s_signers) has length 16, so the fewest distinct keys on the report path are 6 of 16 signers plus one transmitter checked by msg.sender. setConfig (161-170, onlyOwner) first calls payOracle for every old transmitter (176), which requires a LINK transfer of the owed amount (415), then stores the new signers (188). The contract holds 509.0 LINK and linkAvailableForPayment is -113.83 LINK, so setConfig from the owner reverts at the block; with the LINK balance raised by a state override the same call succeeds (author's read, not a card check). Anyone can send LINK to the contract. owner() is 0x4cadde3de133ccb22718ff3ac3b54b86760895dd, an account without code and nonce 3859; slot 1 (pendingOwner) is 0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca, which can call acceptOwnership (Owned.sol 45). All 16 stored signers have no code at the block. latestTimestamp is 1762179059 (2025-11-03); the dossier lists no call in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 280 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: transmit calls only ecrecover (666-669).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a path that writes a report without signatures: transmit is the only writer of a round and requires the signatures.
- Ruled out: the owner key itself: setConfig checks msg.sender (Owned.sol 58), not a signature, so the owner taking real code changes nothing.
- Ruled out: a signer already with code: the 16 stored signers have no code at the block.
- Ruled out: other copies: the dossier lists 280 addresses with this code; this card is this address only (USTB NAV - Aave LlamaGuard).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
