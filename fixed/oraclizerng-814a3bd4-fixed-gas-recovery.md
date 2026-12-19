---
id: oraclizerng-814a3bd4-fixed-gas-recovery
format: 2
title: Random-number provider rejects every oracle proof once EIP-8151 is live
status: confirmed
severity: LOW
justification: Its known requester's live owner can point it at another randomness source with one setting.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  name: OraclizeRng
  code: verified
  code_url: https://etherscan.io/address/0x814a3bd43973ef7740934cef3aaf16b81bf43995#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfcbd1802607e9472d19d0960d1c25eed2eee31ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before EIP-8151, point every requester's RNG address at a working source, then disable this contract.
evidence_level: source
checks:
- id: fixedgas
  source: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  file: OraclizeRng.sol
  line: 978
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile is called with a literal 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: bc
  bytecode: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  has: 6001610bb8f1
  says: the deployed code calls address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - what
- id: compare
  source: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  file: OraclizeRng.sol
  lines:
  - 810
  - 814
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: verifySig accepts only when the recovered address equals the given public key's address
  for:
  - evidence-1
  - what
- id: step5
  source: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  file: OraclizeRng.sol
  line: 921
  has: checkok = verifySig(sha256(tosign1), sig1, sessionPubkey);
  says: every proof check verifies the session key's signature by recovery
  for:
  - what
- id: require
  source: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  file: OraclizeRng.sol
  line: 858
  has: require(proofVerified);
  says: the callback reverts when the proof does not verify
  for:
  - evidence-2
  - what
- id: callback
  source: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  file: OraclizeRng.sol
  line: 1142
  has: oraclize_randomDS_proofVerify(oraclizeId, oraclizeResult, proof) {
  says: the oracle callback runs the proof check before its body
  for:
  - evidence-2
  - what
- id: accept
  source: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  file: OraclizeRng.sol
  line: 1164
  has: requester.acceptRandom(oraclizeId, oraclizeResult);
  says: the random number is handed to the requesting contract
  for:
  - what
- id: setters
  source: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  file: OraclizeRng.sol
  lines:
  - 1174
  - 1188
  has: function disableContract() public onlyOwner {
  says: the owner can set the oracle gas price and callback gas and disable or enable requests, nothing else
  for:
  - action
- id: noproxy
  storage: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
- id: noupgrade
  selector: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-2
- id: owner
  call: '0x814a3bd43973ef7740934cef3aaf16b81bf43995'
  fn: owner()(address)
  is: '0xfcbd1802607e9472d19d0960d1c25eed2eee31ee'
  says: the owner is set
  for:
  - action
- id: ownerlive
  nonce: '0xfcbd1802607e9472d19d0960d1c25eed2eee31ee'
  is: 34
  says: the owner is an account that has sent transactions
  for:
  - action
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first known callback sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the pinned block: nothing sent since'
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second known callback sender's count in August 2021
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count in January 2022
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the pinned block: nothing sent since January 2022'
  for:
  - what
- id: req-rng
  storage: '0x0064353c557afe927866f0f3b748bc271c385d71'
  slot: 9
  is: '0x000000000000000000000001814a3bd43973ef7740934cef3aaf16b81bf43995'
  says: the requester stores this contract as its RNG in slot 9
  for:
  - action
  - justification
- id: req-setter
  bytecode: '0x0064353c557afe927866f0f3b748bc271c385d71'
  has: 6009805473ffffffffffffffffffffffffffffffffffffffff1916
  says: the requester's updateRngAddress path overwrites the address in slot 9 (after an owner check on slot 0)
  for:
  - justification
- id: req-setter-owner
  call: '0x0064353c557afe927866f0f3b748bc271c385d71'
  data: '0x7be4ce4b00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0xfcbd1802607e9472d19d0960d1c25eed2eee31ee'
  is: 0x
  says: updateRngAddress(address) succeeds when its owner calls it
  for:
  - action
  - justification
- id: req-setter-other
  call: '0x0064353c557afe927866f0f3b748bc271c385d71'
  data: '0x7be4ce4b00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000bb'
  reverts: true
  says: anyone else is refused
  for:
  - justification
- id: owner-live
  nonce: '0xfcbd1802607e9472d19d0960d1c25eed2eee31ee'
  is: 34
  says: the owner of both contracts has sent transactions
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-814a3bd4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: should be LOW, not CRITICAL: the requester 0x0064353c557afe927866f0f3b748bc271c385d71
    that trusts this RNG (slot 9) has owner-only updateRngAddress(address), and its owner 0xfcbd1802... is live,
    so a setting fixes it; justification: ''the code cannot change that amount'' is true but there is an update
    path in the contract that trusts it; the card should say so and rate by it (the card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: OraclizeRng passes Oraclize random numbers to requesters after a proof check whose ecrecover
    gets a fixed 3,000 gas; under EIP-8151 every proof fails and no number arrives. PQ-14, LOW from MEDIUM: the
    gas cannot change here, but the requester that trusts it (0x0064353c, slot 9) has an owner-only updateRngAddress
    and a live owner, a setting in the contracts that trust it. Reader correction from the refuter''s objection:
    the author had CRITICAL with no update path; the card now states the requester''s setting, with its checks,
    and the action says to repoint requesters then disable. Other requesters were not searched.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source line 978 calls 0x01 with 3,000 gas; the requester 0x0064353c stores this RNG in slot 9 and its owner-only updateRngAddress succeeds for its live owner"
  claims: "ea9bcc59936d98690efb99a537b331fa319e7dcdb0681f385f658c93e97f8743"
related: []
---

## What happens

It passes Oraclize random numbers to requesting contracts after checking the oracle's signed proof. Recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no number arrives. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x814a3bd43973ef7740934cef3aaf16b81bf43995#code) calls the recovery with a constant 3,000 gas; a failed call never matches the oracle's key.
- [__callback](https://etherscan.io/address/0x814a3bd43973ef7740934cef3aaf16b81bf43995#code) requires the proof to verify before it hands the number on; the contract has no upgrade path.

## Reviewer notes

### Mechanism

__callback (line 1140) runs onlyOraclize and the modifier oraclize_randomDS_proofVerify, which requires oraclize_randomDS_proofVerify__main to return true (line 858). Step 5 of that function (line 921) always calls verifySig on the session key's signature, and the Ledger attestation is checked the same way for a new session key. verifySig (lines 790-815) calls safer_ecrecover with v 27 and 28 and compares the result with the address of the given public key. safer_ecrecover calls precompile 0x01 with a literal 3,000 gas (line 978; deployed bytecode PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call runs out of gas, the output buffer keeps the hash, the comparison fails and the callback reverts: acceptRandom (line 1164) is never reached. A failure is a rejection, not an acceptance, so nothing can be taken. At the block the contract is enabled, gasForOraclize is 450,000, it holds no ETH, and its owner 0xfcbd...31ee is an EOA with nonce 34. The owner can only set the oracle gas price, the callback gas and enable or disable requests (lines 1174-1188); no function changes the recovery gas, and the address is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector; the owner functions (lines 1174-1188) do not touch the recovery gas.
- Ruled out: a wrong verdict that pays someone: a failed recovery makes verifySig return false and the callback revert, so the fault is liveness only.
- Ruled out: an ERC-1271 or second path: the oracle's keys are public keys given in the proof; verifySig has no other branch.
- Ruled out: dormancy: the connector's cbAddress() returns zero when called from either known callback sender at the block; how the connector registers senders needs its logs, so the card states only that the known senders are silent since January 2022.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
