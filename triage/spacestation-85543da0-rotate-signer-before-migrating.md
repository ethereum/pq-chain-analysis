---
id: spacestation-85543da0-rotate-signer-before-migrating
format: 2
title: "Campaign NFT claims stop if the manager's account takes real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the manager's account takes real code; it can name another key by a direct call, even afterwards."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  name: "SpaceStation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x85543da0db5cf305f0522f0be2edaa105c72b0cf#code
  proxy_of: "0x21404f88ad906610bd4548439eca429b41bff59a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xeb0109daeb60e6f88f01efd0414cb5f293a2b4a5"
value:
  usd: 79
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another manager with updateManager before the manager's account takes real code."
evidence_level: source
checks:
- id: verify
  source: "0x21404f88ad906610bd4548439eca429b41bff59a"
  file: "SpaceStation.sol"
  line: 1436
  has: "return ECDSA.recover(digest, signature) == manager;"
  says: "a signature counts only if ECDSA recovers the stored manager"
  for: [what, evidence-1, justification, notes]
- id: claim
  source: "0x21404f88ad906610bd4548439eca429b41bff59a"
  file: "SpaceStation.sol"
  line: 1135
  has: "require(_verify(_hash(_starNFT, _dummyId, _powah, msg.sender), _signature), \"Invalid signature\");"
  says: "claim needs the manager's signature"
  for: [what, evidence-1, notes]
- id: batch
  source: "0x21404f88ad906610bd4548439eca429b41bff59a"
  file: "SpaceStation.sol"
  line: 1153
  has: "require(_verify(_hashBatch(_starNFT, _dummyIdArr, _powahArr, msg.sender), _signature), \"Invalid signature\");"
  says: "and so does claimBatch"
  for: [what, notes]
- id: no-1271
  bytecode: "0x21404f88ad906610bd4548439eca429b41bff59a"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x21404f88ad906610bd4548439eca429b41bff59a"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: real
  call: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  from: "0xab2c71f9793862e897060f2df6e2f5822372b724"
  at: 12818375
  data: "0x2e4dbe8f000000000000000000000000000000000000000000000000000000000000001800000000000000000000000091410a819cc37d80b1a6d5459e260b52362d862500000000000000000000000000000000000000000000000000000000000000e8000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041694ae5207e090cf85f7a9400ae989f7a8fb0ccac91e9a391d3b6fb01b684fdd821aebdf4a1c01da6ce785f238f871bc621eddb1bab49a62d97ba99f519a8912b1c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "a real claim, replayed one block before it ran"
  for: [what, evidence-1, justification, notes]
- id: real-other
  call: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  from: "0xab2c71f9793862e897060f2df6e2f5822372b724"
  at: 12818375
  data: "0x2e4dbe8f000000000000000000000000000000000000000000000000000000000000001800000000000000000000000091410a819cc37d80b1a6d5459e260b52362d862500000000000000000000000000000000000000000000000000000000000000e8000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041694ae5207e090cf85f7a9400ae989f7a8fb0ccac91e9a391d3b6fb01b681fdd821aebdf4a1c01da6ce785f238f871bc621eddb1bab49a62d97ba99f519a8912b1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Invalid signature"
  says: "the same claim is refused when the signature isn't the manager's"
  for: [what, evidence-1, justification, notes]
- id: real-tx
  tx: "0x278563b396ab4cf199a3bcd6a6b2dd67d6110e2a764f15745f73d7a5fba70351"
  to: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  ok: true
  says: "that call succeeded"
  for: [evidence-1, notes]
- id: manager
  call: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  fn: "manager()(address)"
  is: "0xf1ec1e40b31d12531a20ff346849e4032421e1db"
  says: "the stored manager"
  for: [what, evidence-2, notes]
- id: manager-key
  code: "0xf1ec1e40b31d12531a20ff346849e4032421e1db"
  is: "empty"
  says: "the manager is an account without code"
  for: [what, evidence-2, notes]
- id: manager-key-live
  nonce: "0xf1ec1e40b31d12531a20ff346849e4032421e1db"
  min: 40
  says: "it has sent transactions"
  for: [notes]
- id: paused
  call: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  fn: "paused()(bool)"
  is: false
  says: "claims are not paused"
  for: [notes]
- id: setter
  source: "0x21404f88ad906610bd4548439eca429b41bff59a"
  file: "SpaceStation.sol"
  lines: [1242, 1244]
  has: "manager = newAddress;"
  says: "updateManager stores the new manager"
  for: [evidence-2, action, notes]
- id: gate
  source: "0x21404f88ad906610bd4548439eca429b41bff59a"
  file: "SpaceStation.sol"
  line: 1542
  has: "require(msg.sender == manager, \"Only manager can call\");"
  says: "it asks only that the caller be the manager"
  for: [justification, action, notes]
- id: replace
  call: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  data: "0x58aba00f00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0xf1ec1e40b31d12531a20ff346849e4032421e1db"
  is: "0x"
  says: "the manager names another signer by a direct call to updateManager"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  data: "0x58aba00f00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: logic
  storage: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000021404f88ad906610bd4548439eca429b41bff59a"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x85543da0db5cf305f0522f0be2edaa105c72b0cf"]
  is: "50000000000000000"
  says: "the contract holds 0.05 ETH, all of the value"
  for: [whose, notes]
- id: paid-1
  tx: "0xfd85c86df006f530fabfbe97fe313d870825e6524bc6f97c129cd48ae80014c8"
  to: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  ok: True
  says: "a claim by the manager paid 0.015 of it"
  for: [whose, notes]
- id: paid-2
  tx: "0x4b96a6e2bd161761a8bfd5bc9cf0352996f6029e830d89680b2950fd2b405dc8"
  to: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  ok: True
  says: "a second claim by the manager paid 0.015"
  for: [whose, notes]
- id: paid-3
  tx: "0x5d22e6c4fb059e2d6f2e8a37d642c16c1698909c5ed97e37a2521c5480631997"
  to: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  ok: True
  says: "a third claim by the manager paid 0.01"
  for: [whose, notes]
- id: paid-4
  tx: "0xe032f3fbb753356df1191e3b6b4240a6ef4af5eebb337a55a076c936a31e4e77"
  to: "0x85543da0db5cf305f0522f0be2edaa105c72b0cf"
  ok: True
  says: "another account's claim paid the last 0.01, as a claim fee"
  for: [whose, notes]
- id: fee-to-manager
  source: "0x21404f88ad906610bd4548439eca429b41bff59a"
  file: "SpaceStation.sol"
  line: 1494
  has: "treasury_manager.call{value : feeConf.platformFee}"
  says: "claim fees are the treasury manager's"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Users claim campaign NFTs here only with an ECDSA signature of the contract's manager, an account without code. If that account takes real code, claims are refused until it names another manager; an EIP-7702 delegation keeps working.

## Evidence

- A [real claim](https://etherscan.io/tx/0x278563b396ab4cf199a3bcd6a6b2dd67d6110e2a764f15745f73d7a5fba70351) passes with the manager's signature and is refused with another one.
- [The manager](https://etherscan.io/address/0xf1ec1e40b31d12531a20ff346849e4032421e1db) has no code and can hand its role to another key with updateManager.

## Reviewer notes

### Mechanism

The proxy runs 0x21404f88ad906610bd4548439eca429b41bff59a. claim (line 1135) and claimBatch (line 1153) hash the claim with the caller's address and require _verify, which recovers the signer with ECDSA and compares it with the stored manager (line 1436). Under EIP-8151 a manager with real code recovers to nothing, so claims revert; a delegated account still recovers. updateManager (line 1242) asks only that the caller be the manager, so the account can hand over its role after it has taken code too.

### Checks

- eth_getCode at block 26,732,540: 2,194 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x21404f88ad906610bd4548439eca429b41bff59a
- EIP-1967 admin slot at block 26,732,540: 0xeb0109daeb60e6f88f01efd0414cb5f293a2b4a5
- Sourcify for 0x85543da0db5cf305f0522f0be2edaa105c72b0cf: verified, name SpaceStationProxy
- Sourcify for 0x21404f88ad906610bd4548439eca429b41bff59a: verified, name SpaceStation
- value at block 26,732,540: 0.05 ETH + 0 priced tokens = $79
- The code the proxy runs has an entry of its own, `spacestation-21404f88-rotate-signer-before-migrating`; the manager here is this address's own.
- In use: the last claim ran in block 12,818,376. A claim also needs a campaign the manager has activated; which are active now was not read.
- Whose it is: four claims in blocks 12,451,513 to 12,451,842 paid the 0.05 ETH, 0.04 of it from the manager itself. Fees are the operator's.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
