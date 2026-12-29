---
id: spacestation-239a883d-rotate-signer-before-migrating
format: 2
title: "Campaign NFT claims stop if the manager's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the manager's account takes real code; it can name another key by a direct call, even afterwards."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x239a883df042b1480e9230082697c67c1afaa46d"
  name: "SpaceStation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x239a883df042b1480e9230082697c67c1afaa46d#code
  proxy_of: "0x21404f88ad906610bd4548439eca429b41bff59a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x999096bbd1b365dbfb9ee3c1308c598bd5bffac4"
value:
  usd: 0
  whose:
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
  call: "0x239a883df042b1480e9230082697c67c1afaa46d"
  from: "0x7b73cd1e51cea643bc201c0c3599b596fc8cc736"
  at: 13103872
  data: "0x2e4dbe8f000000000000000000000000000000000000000000000000000000000000004300000000000000000000000035f5a420ef9bcc748329021fbd4ed0986abdf2010000000000000000000000000000000000000000000000000000000000001a01000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041fc0688a10153a375016b8f5fd6559a9ca3e6b0662c697e2a9e3ea2bfe2eec8cb443690a1fdc2a6b079a84c8aad6f2ce893537d4f07d68257ff50de5e4cc5f9c41c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "a real claim, replayed one block before it ran"
  for: [what, evidence-1, justification, notes]
- id: real-other
  call: "0x239a883df042b1480e9230082697c67c1afaa46d"
  from: "0x7b73cd1e51cea643bc201c0c3599b596fc8cc736"
  at: 13103872
  data: "0x2e4dbe8f000000000000000000000000000000000000000000000000000000000000004300000000000000000000000035f5a420ef9bcc748329021fbd4ed0986abdf2010000000000000000000000000000000000000000000000000000000000001a01000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041fc0688a10153a375016b8f5fd6559a9ca3e6b0662c697e2a9e3ea2bfe2ee18cb443690a1fdc2a6b079a84c8aad6f2ce893537d4f07d68257ff50de5e4cc5f9c41c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Invalid signature"
  says: "the same claim is refused when the signature isn't the manager's"
  for: [what, evidence-1, justification, notes]
- id: real-tx
  tx: "0xb820e33af7bb85917dcf13b3a8134af0fed8a7568336e239fcde0971be0d949e"
  to: "0x239a883df042b1480e9230082697c67c1afaa46d"
  ok: true
  says: "that call succeeded"
  for: [evidence-1, notes]
- id: manager
  call: "0x239a883df042b1480e9230082697c67c1afaa46d"
  fn: "manager()(address)"
  is: "0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a"
  says: "the stored manager"
  for: [what, evidence-2, notes]
- id: manager-key
  code: "0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a"
  is: "empty"
  says: "the manager is an account without code"
  for: [what, evidence-2, notes]
- id: manager-key-live
  nonce: "0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a"
  min: 144
  says: "it has sent transactions"
  for: [notes]
- id: paused
  call: "0x239a883df042b1480e9230082697c67c1afaa46d"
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
  call: "0x239a883df042b1480e9230082697c67c1afaa46d"
  data: "0x58aba00f00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a"
  is: "0x"
  says: "the manager names another signer by a direct call to updateManager"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0x239a883df042b1480e9230082697c67c1afaa46d"
  data: "0x58aba00f00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: logic
  storage: "0x239a883df042b1480e9230082697c67c1afaa46d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000021404f88ad906610bd4548439eca429b41bff59a"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims need the manager's signature (plain key, nonce 144); updateManager is its direct call, others refused; a real 2021 claim replays and another key is refused. INFORMATIONAL, covered."
  claims: "a8c256edce48adc4b5291a07487cbd072e9dbf2a69261df5d6121393d2d940c9"
related: []
---

## What happens

Users claim campaign NFTs here only with an ECDSA signature of the contract's manager, an account without code. If that account takes real code, claims are refused until it names another manager; an EIP-7702 delegation keeps working.

## Evidence

- A [real claim](https://etherscan.io/tx/0xb820e33af7bb85917dcf13b3a8134af0fed8a7568336e239fcde0971be0d949e) passes with the manager's signature and is refused with another one.
- [The manager](https://etherscan.io/address/0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a) has no code and can hand its role to another key with updateManager.

## Reviewer notes

### Mechanism

The proxy runs 0x21404f88ad906610bd4548439eca429b41bff59a. claim (line 1135) and claimBatch (line 1153) hash the claim with the caller's address and require _verify, which recovers the signer with ECDSA and compares it with the stored manager (line 1436). Under EIP-8151 a manager with real code recovers to nothing, so claims revert; a delegated account still recovers. updateManager (line 1242) asks only that the caller be the manager, so the account can hand over its role after it has taken code too.

### Checks

- eth_getCode at block 26,732,540: 2,194 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x21404f88ad906610bd4548439eca429b41bff59a
- EIP-1967 admin slot at block 26,732,540: 0x999096bbd1b365dbfb9ee3c1308c598bd5bffac4
- Sourcify for 0x239a883df042b1480e9230082697c67c1afaa46d: verified, name SpaceStationProxy
- Sourcify for 0x21404f88ad906610bd4548439eca429b41bff59a: verified, name SpaceStation
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `spacestation-21404f88-rotate-signer-before-migrating`; the manager here is this address's own.
- In use: the last claim ran in block 13,103,873. A claim also needs a campaign the manager has activated; which are active now was not read.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
