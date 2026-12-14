---
id: accesscontrolledoffchainaggregator-78929245-rotate-signer-before-migrating
format: 2
title: NAV feed rejects a report signed by an oracle that moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer moves to real code; the owner can replace it with setConfig after funding
  the LINK owed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0x789292457f8c5d601ce7b16d1ff13efd641ea6f9#code
  copies: 280
  family: 6b45b05e1d7332651cf9d689f15ce9d6
  upgradeable: 'no'
  admin: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
value:
  usd: 4329
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Fund the LINK owed to the oracles, then replace any signer key with setConfig before that signer moves to
  real code.
evidence_level: source
checks:
- id: description
  call: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  fn: description()(string)
  is: USCC NAV - Aave LlamaGuard
  says: description() returns USCC NAV - Aave LlamaGuard
  for:
  - what
- id: enough
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregator.sol
  line: 625
  has: require(_rs.length > r.hotVars.threshold, "not enough signatures");
  says: transmit requires more signatures than the threshold
  for:
  - what
- id: ecdsa
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregator.sol
  line: 666
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each signature in the report is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregator.sol
  lines:
  - 667
  - 668
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must hold the signer role in s_oracles
  for:
  - evidence-1
  - justification
  - what
- id: setconfig
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregator.sol
  lines:
  - 161
  - 170
  has: onlyOwner()
  says: setConfig is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: writes
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregator.sol
  lines:
  - 183
  - 196
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores each new address with the signer role
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  fn: owner()(address)
  is: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  says: owner() returns 0x4cadde3de133ccb22718ff3ac3b54b86760895dd
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  is: empty
  bytes: 0
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x4cadde3de133ccb22718ff3ac3b54b86760895dd'
  is: 3859
  says: the owner account has sent 3,859 transactions by the block
  for:
  - notes
- id: signers
  storage: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  slot: '0x29'
  is: '0x10'
  says: the s_signers array length slot holds 16
  for:
  - what
- id: hotvars
  storage: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  slot: '0x2b'
  is: '0x000000000000000000c405000100bd0640e870dd1d4899fdeb349cbea6d969c0'
  says: the hot-variables slot holds the config digest, threshold 5 and round 196
  for:
  - what
- id: role0
  storage: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  slot: '0x56072b2617c4c24d830c49439b4280dce5e518e602b712ba8a7d661d3169b30c'
  is: '0x100'
  says: s_oracles holds 0x3153fd079c58b94a81a61138c2e485763da8b865 at index 0 with the signer role
  for:
  - evidence-3
- id: signer-code
  code: '0x3153fd079c58b94a81a61138c2e485763da8b865'
  is: empty
  bytes: 0
  says: signer 0x3153fd079c58b94a81a61138c2e485763da8b865 has no code at the block
  for:
  - evidence-3
- id: config
  call: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  fn: latestConfigDetails()(uint32,uint32,bytes16)
  is:
  - 1
  - 23421552
  - '0x40e870dd1d4899fdeb349cbea6d969c0'
  says: latestConfigDetails() returns config count 1, set in block 23,421,552
  for:
  - notes
- id: last
  call: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - 196
  - 11449452
  - 1769610107
  - 1769610107
  - 196
  says: latestRoundData() returns round 196, updated at 1769610107 (2026-01-28)
  for:
  - what
- id: lastlog
  logs: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  topic: '0xf6a97944f31ea060dfde0566e4167c1a1082551e64b60ecb14d599a9d023d451'
  topics:
  - '0x00000000000000000000000000000000000000000000000000000000000000c4'
  from: 24332000
  to: 24333999
  count: 1
  says: one NewTransmission log for round 196 in blocks 24,332,000 to 24,333,999
  for:
  - evidence-3
- id: txok
  tx: '0xc99809453de6c7d94b9d0dde3830a7280a4ef30c6196300950ff81a8068d3e36'
  to: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  ok: true
  says: this transaction to the aggregator succeeded
  for:
  - evidence-3
- id: no1271
  selector: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
- id: linkdue
  call: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  fn: linkAvailableForPayment()(int256)
  is: -573306428535531740000
  says: 'linkAvailableForPayment() returns about -573 LINK: the LINK held is less than what is owed to oracles'
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: withdrawfunds
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregatorBilling.sol
  lines:
  - 566
  - 567
  has: require(linkBalance >= linkDue, "insufficient balance");
  says: withdrawFunds releases only LINK above what is due to oracles
  for:
  - whose
- id: withdrawpayment
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregatorBilling.sol
  lines:
  - 364
  - 368
  has: require(msg.sender == s_payees[_transmitter], "Only payee can withdraw");
  says: withdrawPayment pays an oracle when its payee calls
  for:
  - whose
- id: payold
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregator.sol
  line: 176
  has: payOracle(transmitter);
  says: setConfig pays each old transmitter before it removes the signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payrequire
  source: '0x789292457f8c5d601ce7b16d1ff13efd641ea6f9'
  file: contract/OffchainAggregatorBilling.sol
  line: 415
  has: require(s_linkToken.transfer(payee, linkWeiAmount), "insufficient funds");
  says: payOracle reverts unless the LINK transfer of the amount owed succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78929245, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2, evidence-2, justification and action: setConfig cannot run today: it first pays every
    transmitter (OffchainAggregator.sol line 176, Billing line 415) but the aggregator holds about 472 LINK against
    about 1,045 LINK owed (linkAvailableForPayment about -573 LINK), so it reverts with insufficient funds until
    about 573 LINK is sent in; the card should say the owner must first fund the owed LINK, then replace the signer
    with setConfig (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): Chainlink USCC NAV OCR aggregator needs 6 of 16 stored ECDSA signers;
    the owner must fund the LINK owed to oracles before setConfig can replace them. Refuter''s one objection (setConfig
    reverts today) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8d849d1438f25cd38cd6e3f413b3e24d4e5db7e09cadd8f73110d7dd49eb37ab"
related: []
---

## What happens

This USCC NAV feed takes a report only with six or more ECDSA signatures from its 16 stored signers. A signer whose account takes real code stops counting; the owner must fund the LINK owed before setConfig can replace it. An EIP-7702 delegation still counts. Dormant: last report 2026-01-28.

## Evidence

- [transmit](https://etherscan.io/address/0x789292457f8c5d601ce7b16d1ff13efd641ea6f9#code) recovers every signature with ecrecover and requires the recovered address to be a stored signer.
- The [owner](https://etherscan.io/address/0x4cadde3de133ccb22718ff3ac3b54b86760895dd) replaces signers with setConfig, which first pays every oracle; the feed owes about 573 LINK more than it holds.
- The [last report](https://etherscan.io/tx/0xc99809453de6c7d94b9d0dde3830a7280a4ef30c6196300950ff81a8068d3e36), round 196, succeeded; no signer has code at the block.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol, lines 576-712) requires more signatures than the threshold (line 625) and a sender with the transmitter role (lines 649-654), then recovers each signature (lines 665-669) and requires s_oracles[signer].role == Role.Signer. At block 26,438,999 s_signers (slot 41) holds 16 addresses, all without code; s_hotVars (slot 43) holds threshold 5 and round 196, so a report needs at least 6 distinct signer keys plus one of the 16 transmitters as sender. setConfig (lines 161-224, onlyOwner) deletes every old signer and writes s_oracles[new signer] = Oracle(i, Role.Signer) (lines 183-196). The owner is 0x4cadde3de133ccb22718ff3ac3b54b86760895dd, an account with no code and nonce 3,859: one key rotates the set, posted once, in block 23,421,552. The last report, round 196 on 2026-01-28, is transaction 0xc99809453de6c7d94b9d0dde3830a7280a4ef30c6196300950ff81a8068d3e36 in block 24,333,904; nothing called the address in the 90 days to the block. Under EIP-8151 ecrecover returns nothing for an account with real code, s_oracles[address(0)].role is Unset, and a report carrying that signature reverts. The contract holds 472 LINK and owes the oracles more (linkAvailableForPayment about -573 LINK); withdrawFunds lets the owner take only LINK above what is due, and each oracle's payee withdraws its own payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 280 addresses run this code.
- Ruled out: An ERC-1271 path for signers with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and transmit has only ecrecover (lines 665-669).
- Ruled out: A second setter: setConfig is the only function in the verified source that assigns the signer role in s_oracles (lines 183-196).
- Ruled out: A fixed gas amount: transmit uses Solidity's built-in ecrecover, which forwards all remaining gas. No replay of this address is recorded; the last report (six signatures) used 176,833 gas under a 500,000 limit, read from its receipt.
- Ruled out: A closed path: the feed is dormant since 2026-01-28, but the owner key and the stored transmitters can resume reports; nothing at the block closes transmit.
- Ruled out: Not an unused implementation: this address was configured (block 23,421,552) and took 196 rounds of reports. The 280 addresses running this code are each their own row; this card is this address alone.
- Ruled out: A report that leaves out a migrated signer still passes if six of the other fifteen sign: transmit needs more signatures than the threshold of five.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
