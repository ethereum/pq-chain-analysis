---
id: contract-5108fcbd-committee-signatures
format: 2
title: Vault governance hub accepts upgrades signed by a small ECDSA committee
status: confirmed
severity: MEDIUM
justification: A two-key ECDSA committee approves its upgrades, and only an upgrade it approves can change that.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  name: CredentialManager
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16621e8c419ef1522c123ab73406b6e0f4e25d11#code
  proxy_of: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move committee and council approvals to a post-quantum scheme through an upgrade the committee approves.
evidence_level: source
checks:
- id: impl
  storage: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  says: the EIP-1967 implementation slot points at the verified CredentialManager
  for:
  - what
- id: name
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/CredentialManager.sol
  line: 30
  has: 'contract CredentialManager is TPlusUUPSUpgradeable, CredentialManagerStorage {'
  says: the implementation's verified source declares CredentialManager
  for:
  - name
- id: schedule-upgrade
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/utils/TPlusUUPSUpgradeable.sol
  line: 53
  has: function scheduleUpgrade(
  says: an upgrade is scheduled with committee signer lists and signatures
  for:
  - what
  - evidence-2
  - justification
- id: execute-upgrade
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/utils/TPlusUUPSUpgradeable.sol
  line: 106
  has: upgradeToAndCall(implementation, migrationData);
  says: executeUpgrade installs the scheduled implementation
  for:
  - what
  - evidence-2
  - justification
- id: veto
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/CredentialManager.sol
  line: 885
  has: function vetoOperation(
  says: operations can be vetoed with council signatures
  for:
  - what
- id: rotation
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/CredentialManager.sol
  line: 689
  has: function executeKeyRotation(
  says: operator keys are rotated through the same scheme
  for:
  - what
- id: delay-ops
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/CredentialManager.sol
  line: 834
  has: function scheduleDelayChange(
  says: delay changes are scheduled with signer lists and signatures like upgrades
  for:
  - what
- id: members
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/governance/GovernanceCore.sol
  lines:
  - 721
  - 722
  has: if (!authority.isMember(signer)) revert NotMember(signer); if (!signer.isValidSignatureNowCalldata(digest, signatures[signerIndex])) {
  says: each listed signer must be a member and pass the signature checker
  for:
  - what
  - evidence-2
  - notes
- id: operator-is-key
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/CredentialManager.sol
  line: 1195
  has: if (publicKey.length != 64 || address(uint160(uint256(keccak256(publicKey)))) != operator) {
  says: every operator address must be derived from a secp256k1 public key, so no operator can be a contract account
  for:
  - justification
  - action
  - notes
- id: committee-is-operators
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/CredentialManager.sol
  line: 1177
  has: return isOperator[account];
  says: committee members are the operator addresses
  for:
  - notes
- id: ecdsa-no-code
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 90
  - 104
  has: let recovered := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: a signer without code is checked with the ecrecover precompile
  for:
  - what
  - evidence-2
  - justification
- id: erc1271-with-code
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 110
  has: let f := shl(224, 0x1626ba7e)
  says: a signer with code is asked through ERC-1271 instead
  for:
  - notes
- id: committee-threshold
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  fn: committeeThreshold()(uint256)
  is: 2
  says: two committee signatures schedule an operation
  for:
  - what
  - evidence-1
  - justification
- id: operator-0
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  fn: operators(uint256)(address)
  args: [0]
  is: '0x4319530784947b96f95f78e20a25d66729da39ce'
  says: the first operator
  for:
  - evidence-1
  - notes
- id: operator-1
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  fn: operators(uint256)(address)
  args: [1]
  is: '0xed3e8c32551fee5fa2f0b535889e9460327830ae'
  says: the second operator
  for:
  - evidence-1
  - notes
- id: operator-end
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  fn: operators(uint256)(address)
  args: [2]
  reverts: true
  says: there are only two operators
  for:
  - evidence-1
  - justification
- id: council-threshold
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  fn: securityCouncilThreshold()(uint256)
  is: 1
  says: one council signature can veto or execute early
  for:
  - what
  - evidence-1
- id: council-0
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  fn: securityCouncil(uint256)(address)
  args: [0]
  is: '0xde2ae72a89008acf0f0919d0df40bb080af64b5f'
  says: the council member
  for:
  - evidence-1
  - notes
- id: council-end
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  fn: securityCouncil(uint256)(address)
  args: [1]
  reverts: true
  says: the council has one member
  for:
  - evidence-1
  - justification
- id: no-code-op0
  code: '0x4319530784947b96f95f78e20a25d66729da39ce'
  is: empty
  says: the first operator has no code, so it signs with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: no-code-op1
  code: '0xed3e8c32551fee5fa2f0b535889e9460327830ae'
  is: empty
  says: the second operator has no code
  for:
  - what
  - evidence-1
  - justification
- id: no-code-council
  code: '0xde2ae72a89008acf0f0919d0df40bb080af64b5f'
  is: empty
  says: the council member has no code
  for:
  - what
  - evidence-1
  - justification
- id: vault-admin
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/VaultFacet.sol
  lines:
  - 129
  - 131
  has: abi.encodeCall(IAdminUpdateStrategy.deliverGovernanceSnapshot, (vaultAddress, snapshot))
  says: the hub delivers its governance snapshot to vaults on other chains through each vault's strategy
  for:
  - what
  - justification
- id: impl-uups
  call: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation answers proxiableUUID with the implementation slot, so it carries a UUPS upgrade path itself
  for:
  - justification
  - action
- id: upgrade-auth
  source: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  file: src/utils/TPlusUUPSUpgradeable.sol
  lines:
  - 131
  - 132
  has: revert UpgradeNotAuthorized();
  says: upgradeToAndCall installs only the implementation executeUpgrade armed
  for:
  - justification
  - action
- id: upgrade-guard
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  data: '0x4f1ef286000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a caller outside the committee cannot install an implementation
  for:
  - justification
  - action
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The snapshot fixes committeeThreshold 2 and a one-key council, the implementation answers proxiableUUID with the slot, and upgradeToAndCall rejects a stranger (UpgradeNotAuthorized)."
  claims: "b4293ffddac260296328bcb8962e6c0d676aa07f7f61b93b86bea301122738a1"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The snapshot fixes committeeThreshold 2 and a one-key council, the implementation answers proxiableUUID with the slot, and upgradeToAndCall rejects a stranger (UpgradeNotAuthorized)."
  claims: "6f07d016d7dd5eb1723ac2c566b40685f41235c5a599df6466cc5a311a6ed2b6"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Getters show a 2-of-2 operator committee and a 1-member council, all without code; GovernanceCore 721-722 sends codeless signers to ecrecover, and line 1195 keeps operators key-derived."
  claims: "018e7dc2f3cda6d2b5a581f607f384fca0afaac743b0fd7a78f3db6ecc67ca8b"
related: []
---

## What happens

This hub manages vaults on other chains and pushes their governance settings across. Upgrades, delay changes and key rotations need its two-key operator committee; a one-key council can veto. All three keys sign with ECDSA, which a quantum computer could forge to upgrade the hub.

## Evidence

- The [hub](https://etherscan.io/address/0x5108fcbdd62b56d6b383ed9145b9594c0539d23e#readProxyContract) needs both of its two operators and has a one-member council; none of the three addresses has code.
- Its [verified source](https://etherscan.io/address/0x16621e8c419ef1522c123ab73406b6e0f4e25d11#code) checks each signer through a library that uses ECDSA for an address without code.

## Reviewer notes

### Mechanism

ERC-1967 proxy to CredentialManager (0x16621e8c, verified). scheduleUpgrade, scheduleDelayChange and executeKeyRotation's schedule take committee signer lists; executeUpgrade and vetoOperation take council ones. GovernanceCore._verifySignatures requires each signer to be a member (committee: isOperator) and to pass Solady's SignatureCheckerLib, which asks a signer with code through ERC-1271 and recovers a signer without code with ecrecover. At the block the committee is operators 0x43195307 and 0xed3e8c32 with threshold 2, and the council is 0xde2ae72a with threshold 1; none has code. executeUpgrade arms the implementation and upgradeToAndCall installs only that one, so a stranger cannot upgrade. The hub delivers its governance snapshot to vaults on other chains by delegatecalling each vault's strategy, so its keys reach what those vaults hold. Operators can be added or rotated only as addresses derived from a secp256k1 public key (line 1195), so the committee cannot move to accounts with code; a council member can, and would then be checked through ERC-1271. The fix for the committee is an upgrade the committee itself approves: MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x16621e8c419ef1522c123ab73406b6e0f4e25d11
- EIP-1967 admin slot empty; the implementation upgrades itself (UUPS) through executeUpgrade
- Verified source of the implementation 0x16621e8c419ef1522c123ab73406b6e0f4e25d11 (CredentialManager); the proxy itself has no published source.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Members and thresholds read from the hub's getters at the block; operators(2) and securityCouncil(1) revert, so the lists end there.
- What the vaults on other chains hold is not readable from this chain; the hub holds nothing, and the rating follows the fix, not the amount.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
- 2026-12-13: re-read against the implementation's verified source (#2313): code verified, name CredentialManager, selector and bytecode checks replaced with source checks, members read from getters; corrected: signers with code are checked through ERC-1271, but operators must be key-derived addresses, so the committee still needs an upgrade. MEDIUM stands; whose emptied (holds $0).
