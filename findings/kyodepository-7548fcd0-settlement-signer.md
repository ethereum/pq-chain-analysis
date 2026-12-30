---
id: kyodepository-7548fcd0-settlement-signer
format: 2
title: "One forged settlement key pays out Kyo's deposits"
status: confirmed
severity: LOW
justification: "A forged signer drains it through the router; the owner can pause withdrawals and move the money out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5"
  name: "KyoDepository"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7b99bed47a9faba58a431d5456d5edfde012d3a3"
value:
  usd: 15949
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pause withdrawals and move the deposits out as owner, then deploy a depository that checks post-quantum signatures."
evidence_level: executed
checks:
- id: router-only
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  line: 220
  has: external onlySettlementRouter whenNotPaused nonReentrant {
  says: withdraw runs only when the stored router calls it
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  line: 304
  has: return ecrecover(digest, v, r, s);
  says: the withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: signer-check
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  lines:
  - 234
  - 236
  has: if (!settlementSigners[signer]) revert InvalidSigner();
  says: the recovered address must be a stored settlement signer
  for:
  - evidence-1
  - what
  - justification
- id: signer
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementSigners(address)(bool)
  args:
  - '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: true
  says: 0x7b99bed4...d3a3 is a settlement signer
  for:
  - what
- id: count
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementSignerCount()(uint256)
  is: '1'
  says: one settlement signer is set
  for:
  - what
- id: owner
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the owner is the same account as the signer
  for:
  - evidence-3
- id: owner-code
  code: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: router
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementRouter()(address)
  is: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  says: the stored router is 0xdd17d921...ccd7
  for:
  - evidence-1
- id: emergency
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  lines:
  - 250
  - 270
  has: function emergencyWithdrawERC20(
  says: the owner moves ETH and tokens out with no signature
  for:
  - evidence-3
  - action
  - justification
- id: pause
  call: "0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7b99bed47a9faba58a431d5456d5edfde012d3a3"
  is: "0x"
  says: "the owner can pause withdrawals"
  for: [evidence-3, action, justification]
- id: owner-exit
  call: "0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5"
  data: "0x9b78850400000000000000000000000000000000000000000000000000000000000a77b0000000000000000000000000000000000000000000000000784dfab4a7b1c142"
  from: "0x7b99bed47a9faba58a431d5456d5edfde012d3a3"
  is: "0x"
  says: "the owner moves the ETH out without a signature"
  for: [evidence-3, action, justification]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5"]
  is: 8668860511572574530
  says: "the contract's ETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0xdd17d9216bd1683c8076b13b045bd1331aadccd7"
  data: "0x00000000"
  override:
    "0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5":
      stateDiff:
        "0x3341e89ebcd8a7dc83dc4bdeea1e7c09d138a74f539cc3d461de3764176b5d3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xdd17d9216bd1683c8076b13b045bd1331aadccd7":
      code: "0x36600557005b620001a4620000775f395f5f620001a45f5f737548fcd0191a3372c00943e2f8ba21a3218ddeb55af16200003b573d5f5f3e3d5ffd5b620000246200021b5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af162000072573d5f5f3e3d5ffd5b60205ff361275ecd000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000784dfab4a7b1c14200000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041df4c5ca69929e3d2aef185d8d667f9e14e566df740f1a2fba6b7172951687fac543e45ad7e33cf15c7801fca0e980e65fcf64108ced309a0dc1eec1732ff21181b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  is: "0x000000000000000000000000000000000000000000000000784dfab4a7b1c142"
  says: "with a test key as settlement signer, its signature sends the depository's whole ETH to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0xdd17d9216bd1683c8076b13b045bd1331aadccd7"
  data: "0x00000000"
  override:
    "0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5":
      stateDiff:
        "0x3341e89ebcd8a7dc83dc4bdeea1e7c09d138a74f539cc3d461de3764176b5d3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xdd17d9216bd1683c8076b13b045bd1331aadccd7":
      code: "0x36600557005b620001a4620000775f395f5f620001a45f5f737548fcd0191a3372c00943e2f8ba21a3218ddeb55af16200003b573d5f5f3e3d5ffd5b620000246200021b5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af162000072573d5f5f3e3d5ffd5b60205ff361275ecd000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000784dfab4a7b1c14200000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000414425ff5b560a083b95f3a0df91c4f6320c6e60b7c472286825fceb03b5383fb86b7378e6f3ab9c8f11cab59c41e13452b615d3622a10cb9b986da3ed1df69a261c000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0xdd17d9216bd1683c8076b13b045bd1331aadccd7"
  data: "0x00000000"
  override:
    "0xdd17d9216bd1683c8076b13b045bd1331aadccd7":
      code: "0x36600557005b620001a4620000775f395f5f620001a45f5f737548fcd0191a3372c00943e2f8ba21a3218ddeb55af16200003b573d5f5f3e3d5ffd5b620000246200021b5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af162000072573d5f5f3e3d5ffd5b60205ff361275ecd000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000784dfab4a7b1c14200000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041df4c5ca69929e3d2aef185d8d667f9e14e566df740f1a2fba6b7172951687fac543e45ad7e33cf15c7801fca0e980e65fcf64108ced309a0dc1eec1732ff21181b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
- id: off-then-out
  call: "0x7b99bed47a9faba58a431d5456d5edfde012d3a3"
  data: "0x00000000"
  override:
    "0x7b99bed47a9faba58a431d5456d5edfde012d3a3":
      code: "0x62000024620000a75f395f5f620000245f5f737548fcd0191a3372c00943e2f8ba21a3218ddeb55af162000035573d5f5f3e3d5ffd5b62000044620000cb5f395f5f620000445f5f737548fcd0191a3372c00943e2f8ba21a3218ddeb55af16200006b573d5f5f3e3d5ffd5b620000246200010f5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af1620000a2573d5f5f3e3d5ffd5b60205ff316c38b3c00000000000000000000000000000000000000000000000000000000000000019b78850400000000000000000000000000000000000000000000000000000000000a77b0000000000000000000000000000000000000000000000000784dfab4a7b1c1424d2301cc00000000000000000000000000000000000000000000000000000000000a77b0"
  is: "0x000000000000000000000000000000000000000000000000784dfab4a7b1c142"
  says: "after the owner pauses withdrawals, it still moves all the ETH out"
  for: [justification, action, notes]
- id: owner-live
  nonce: "0x7b99bed47a9faba58a431d5456d5edfde012d3a3"
  min: 42
  says: "the owner is a live account, 42 transactions sent"
  for: [notes, action]
- id: depositors
  source: "0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5"
  file: "KyoDepository.sol"
  line: 185
  has: "emit DepositRecorded(requestId, action, depositor, address(0), msg.value, true);"
  says: "each deposit is recorded for the user who made it"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the owner, also the one signer and an account with no code, pauses and still moves all ETH out (pause, off-then-out)"
  claims: "e7330a1407aa391a79acea0079d90c7763ae06bd3d348eb3459af914f69ada15"
related: [kyodepository-7548fcd0-rotate-signer-before-migrating]
---

## What happens

This depository pays a withdrawal that its router sends and one settlement key signed with ECDSA. A quantum attacker who recovers that key can sign the 8.67 ETH and the tokens it holds away.

## Evidence

- [withdraw](https://etherscan.io/address/0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5#code) recovers the signer with ecrecover and accepts only a listed settlement signer. Only the router may call it.
- In a simulation, a test key as settlement signer sends all 8.66 ETH of [the depository](https://etherscan.io/address/0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5) to the attacker through its router; another key is refused.
- The [owner](https://etherscan.io/address/0x7b99bed47a9faba58a431d5456d5edfde012d3a3) can pause withdrawals and move the ETH and tokens out without a signature.

## Reviewer notes

### Mechanism

withdraw (KyoDepository.sol 210) runs only for settlementRouter, recovers the signer (304) and requires it to be listed (236), then pays. The run calls from the router's address. What the router itself asks of a caller is the card of the router.

The owner is the same key as the signer today. setPaused (143) stops withdraw, and emergencyWithdrawNative and emergencyWithdrawERC20 (250, 261) still pay the owner's choice of address: one operator's setting, LOW.

### Checks

- eth_getCode at block 26,732,540: 4,572 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,732,540: 0x7b99bed47a9faba58a431d5456d5edfde012d3a3
- Sourcify for 0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5: verified, name KyoDepository
- value at block 26,732,540: 8.67 ETH + 8 priced tokens = $15,949

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the switch and the withdrawal in one sequence; LOW holds.
