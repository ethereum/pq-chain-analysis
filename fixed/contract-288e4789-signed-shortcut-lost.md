---
id: contract-288e4789-signed-shortcut-lost
format: 2
title: A round manager's escrowed officer signature stops for coded accounts
status: confirmed
severity: INFORMATIONAL
justification: The officer's captured signature and each investor's signature stop verifying for coded accounts; recall stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  name: "roundmanager"
  project: metalex
  label:
  code: verified
  code_url: https://etherscan.io/address/0x288e4789d0bff776bb0c670790f5b801ff0198a8#code
  proxy_of:
  copies: 1
  family: "0x1177f8d96bf58b5c3ea6f796ac54b162ae9754f368f1155a6b2e683262b9880a"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Create rounds with an officer whose account stays an EOA; investors recall escrowed EOIs directly if a round stalls.
evidence_level: source
checks:
- id: mgr-code
  code: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  is: contract
  says: the address is a contract, a deployed RoundManager instance
  for: [what, whose]
- id: mgr-project
  source: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  file: src/libs/EIP712Lib.sol
  line: 33
  has: "MetaLeX Labs"
  says: the verified source names the team, MetaLeX Labs
  for: [project]
- id: mgr-library
  bytecode: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  has: "ddc47f47180db5da25609e419beaa77e772f1b1e"
  says: the runtime carries the linked library 0xddc47f47 as a compile-time constant
  for: [what, evidence-1]
- id: mgr-upgradeable
  bytecode: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  has: "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  says: the runtime carries the EIP-1967 implementation-slot constant, so the manager is itself a UUPS upgradeable contract
  for: [upgradeable, what]
- id: mgr-upgrade-sel
  selector: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  fn: upgradeToAndCall(address,bytes)
  absent: false
  says: the deployed manager exposes the UUPS upgrade entry
  for: [upgradeable]
- id: mgr-upgrade-hook
  source: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  file: src/RoundManager.sol
  lines: [730, 739]
  has: "_authorizeUpgrade"
  says: the UUPS hook is owner-gated and accepts only the factory's reference implementation
  for: [upgradeable]
- id: lib-ecrecover
  bytecode: "0xddc47f47180db5da25609e419beaa77e772f1b1e"
  has: "60015afa"
  says: the linked library's deployed code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: lib-typehash
  bytecode: "0xddc47f47180db5da25609e419beaa77e772f1b1e"
  has: "c319e7e6110860f8210e6b61b65d0b638517be3718317c0e6363224e05b4b9ba"
  says: the deployed library carries the escrowed-signature EIP-712 type hash, equal to the verified source's constant
  for: [what, evidence-2]
- id: recover-src
  source: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  file: src/libs/EIP712Lib.sol
  line: 87
  has: "return digest.recover(signature) == signer;"
  says: the recovery is a raw ecrecover compared to the named signer, with no ERC-1271 fallback
  for: [what, evidence-2]
- id: verify-src
  source: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  file: src/storage/RoundManagerStorage.sol
  lines: [888, 913]
  has: "function verifyEscrowedSignature"
  says: the officer's signature is checked over the escrowed round terms, against the signer named in the call
  for: [what, evidence-2]
- id: relay-src
  source: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  file: src/storage/RoundManagerStorage.sol
  lines: [353, 366]
  has: "signContractFor"
  says: each EOI relays the investor's signature and the captured officer signature to the CyberAgreementRegistry
  for: [what, evidence-3]
- id: sel-create
  selector: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  fn: "createRound((bytes32,uint8,uint256,uint256,uint256,uint8,uint256,uint256,bytes32,address[],address,uint256,uint256,uint256,address[],uint256,uint8,uint8,uint8,address,string,string,string[],bytes[],string[],bytes,bool,bool,bool),(string,string,string,uint8,uint8,address,bytes,string[])[])"
  says: the round creation entry that takes the officer's escrowed signature is exposed
  for: [what, evidence-1]
- id: sel-recall
  selector: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  fn: "recallEOI(bytes32)"
  says: the direct recall entry, which refunds the caller without a signature, is exposed
  for: [action, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim is backed: the manager runtime hard-wires the linked library with no EIP-1967 slot, the deployed library carries the ecrecover staticcall and the type hash equal to the verified source's constant, the verified source shows the raw recover compared to the named officer and the relay of both signatures to the registry, and recallEOI backs the direct path"
  claims: "fe7bd25cebbd9ffeda8bbd91c5a6f502bd68b94829a12e3b7bb66c475e5d1c63"
- who: "skylenet:T-01a2633e-06a3-75ad-983c-ed17f7faef1c, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source recovers the officer with raw ecrecover compared to the named signer (EIP712Lib.sol:87) and the linked library staticcalls the precompile; the UUPS hook read changes nothing"
  claims: "b6e621e0d715d827f5d149168037083d5b6b296c2f69b54befcdf303d8417196"
related: []
---

## What happens

The round manager verifies an officer's EIP-712 signature at creation, stores it, and reuses it with each investor's signature to sign agreements at the CyberAgreementRegistry. The recoveries are raw ecrecover, so a round whose officer's account takes real code can no longer add investors.

## Evidence

- The manager's [runtime](https://etherscan.io/address/0x288e4789d0bff776bb0c670790f5b801ff0198a8#code) delegatecalls the linked library [0xddc47f47](https://etherscan.io/address/0xddc47f47180db5da25609e419beaa77e772f1b1e#code), whose deployed code carries the ecrecover precompile call.
- The [verified source](https://etherscan.io/address/0x288e4789d0bff776bb0c670790f5b801ff0198a8#code) checks the officer's signature over the escrowed round terms with a raw ecrecover compared to the named signer, and the deployed library carries the matching type hash.
- The [verified source](https://etherscan.io/address/0x288e4789d0bff776bb0c670790f5b801ff0198a8#code) relays the investor's signature and the captured officer signature to the CyberAgreementRegistry, and recallEOI refunds the caller directly.

## Reviewer notes

### Mechanism

createRound (owner-gated through BorgAuth) takes the round draft carrying the officer's escrowedSignature; the linked RoundManagerStorage library verifies it as the officer's EIP-712 signature over the round terms and stores it. The verification is a raw ecrecover compared to the officer address named in the draft. Each EOI then relays the investor's EIP-712 signature and the captured officer signature to the CyberAgreementRegistry, which records both parties' signatures with its own raw ECDSA recovery. When the officer's or an investor's account takes real code, those recoveries refuse it: a new round for that officer reverts at creation, and the EOIs of an existing round cannot complete. recallEOI refunds the investor by direct call. The registry's own recovery is that contract's concern; this card covers the manager and its library.

### Checks

- Read both runtimes at block 26,590,000: the manager hard-wires the library and is itself a UUPS upgradeable contract
  (EIP-1967 constant, upgradeToAndCall, owner-gated hook); the deployed library carries the ecrecover staticcall and
  the escrowed-signature type hash.
- The deployed library's type hash equals the keccak of the type hash string in the verified source.
- The verification and relay lines were read from the manager's verified source; the entry selectors were taken from the deployed ABI and re-read from the runtime.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: the linked-library delegation, the escrowed-signature verification and the EOI relay through the CyberAgreementRegistry were established from both runtimes and the verified source.
- 2026-12-11: corrected: the manager is itself UUPS-upgradeable (the EIP-1967 constant the old no-slot claim denied,
  upgradeToAndCall, and an owner-gated hook that accepts only the factory's reference implementation), read from the
  verified source and re-run at the block; the old `absent` held a hex string the tool ignored (task #1649).
