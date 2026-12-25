---
id: contract-8aef4c03-signer-key
format: 2
title: "Humanode import trusts one fixed key's forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "A forged import moves no funds here; the proxy's admin can upgrade the code to replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8aef4c03d8cca88387b9228869fddeeb40ee5926#code
  proxy_of: "0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x16722f796138d17437eab3a72c1f623eaee448f9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the contract to check a post-quantum import signature."
evidence_level: bytecode
checks:
- id: "impl-const"
  bytecode: "0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  has: "6001600160a01b037f000000000000000000000000986053f60ed661b45afe12e2bddec884b575189c81169116036110a657"
  says: "the recovered address is compared with the constant 0x986053f60ed661b45afe12e2bddec884b575189c; a mismatch jumps to the revert at 0x10a6"
  for: [evidence-1, what, justification, action, notes]
- id: "impl-ecdsa"
  bytecode: "0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  has: "60015afa1561165f5781516001600160a01b03811615611659579190565b5060019056"
  says: "the ecrecover precompile (0x01) is called with GAS, and a zero result is returned as an invalid signature"
  for: [evidence-1, what, justification, action, notes]
- id: "impl-revert"
  bytecode: "0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  has: "45434453413a20696e76616c6964207369676e6174757265"
  says: "the ECDSA library reverts with 'ECDSA: invalid signature' when recovery returns nothing or zero"
  for: [evidence-1, what, notes]
- id: "impl-type"
  bytecode: "0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  has: "427269646765496d706f72744d6573736167652861646472657373206163636f"
  says: "the signed message is an EIP-712 BridgeImportMessage whose first field is an account address"
  for: [evidence-1, what, notes]
- id: "impl-selector"
  bytecode: "0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  has: "632cabd2e5"
  says: "selector 0x2cabd2e5 is in the implementation's dispatch"
  for: [evidence-1, what, notes]
- id: "impl-slot"
  storage: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000f0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  says: "the proxy's EIP-1967 implementation slot holds 0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  for: [what, justification, notes]
- id: "admin-slot"
  storage: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000016722f796138d17437eab3a72c1f623eaee448f9"
  says: "the proxy's EIP-1967 admin slot holds 0x16722f796138d17437eab3a72c1f623eaee448f9"
  for: [what, justification, notes]
- id: "upgrade-admin"
  call: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  data: "0x3659cfe6000000000000000000000000f0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  from: "0x16722f796138d17437eab3a72c1f623eaee448f9"
  is: "0x"
  says: "an upgrade call from the admin succeeds"
  for: [what, justification, notes]
- id: "upgrade-other"
  call: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  data: "0x3659cfe6000000000000000000000000f0e556a573dd384bfc42102fe84eb66aaa7e7a11"
  from: "0x5def3fd2ec2707ee02ccc6022e9f39361b367525"
  reverts: true
  says: "the same upgrade call from another account reverts"
  for: [what, justification, notes]
- id: "proxy-admin-const"
  bytecode: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  has: "b53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  says: "the proxy code reads the EIP-1967 admin slot"
  for: [justification, notes]
- id: "proxy-impl-const"
  bytecode: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  has: "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  says: "the proxy code reads the EIP-1967 implementation slot"
  for: [justification, notes]
- id: "proxy-upgraded"
  bytecode: "0x8aef4c03d8cca88387b9228869fddeeb40ee5926"
  has: "bc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b"
  says: "the proxy code emits the Upgraded event of its upgrade path"
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: humanode import trusts one fixed key's forgeable ECDSA signature."
  claims: "63dde30c813955b933f6d93a55008dfb2ad4b4615c89fc770c06532e9ec7a749"
related:
- contract-8aef4c03-signer-upgrade-only
---

## What happens

This contract stores biometric identity mappings from the Humanode chain that one key, fixed in its code, signed with ECDSA. A quantum attacker who derives that key can import false mappings. The contract holds nothing.

## Evidence

- The [implementation](https://etherscan.io/address/0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11#code) recovers each bridge-import message with ECDSA and compares the signer with the fixed address 0x9860…189c.

## Reviewer notes

### Mechanism

Unverified code. 0x2cabd2e5 takes a signature, source blocks, generations and mappings, builds an EIP-712 BridgeImportMessage, recovers the signer with ecrecover, requires the constant 0x9860189c and stores the mappings. The proxy's admin, one account, upgrades it. The signed path is live: the implementation recovers a signer and stores mappings; the proxy admin can upgrade. Rated LOW (exposure rubric): nothing the contract holds can be taken; an app that pays on a mapping is a case of its own.

### Checks

- eth_getCode at block 26,700,000: 2,148 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11
- EIP-1967 admin slot at block 26,700,000: 0x16722f796138d17437eab3a72c1f623eaee448f9
- Sourcify and Etherscan for 0x8aef4c03d8cca88387b9228869fddeeb40ee5926: not verified
- Sourcify and Etherscan for 0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a payout on an import: the function only stores data.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
