---
id: validatorcontainerproofverifier-2309c45d-bls-validator-format
format: 2
title: Linea's validator proof verifier fails once keys turn post-quantum
status: confirmed
severity: LOW
justification: Permissionless unstaking of Linea's staked ETH stops at the fork; Linea can upgrade the yield manager that relies on it.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2309c45d44105928b483f608dd6140fb65f3ebde"
  name: "ValidatorContainerProofVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2309c45d44105928b483f608dd6140fb65f3ebde#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a verifier for the nine-field validator record and a yield provider that uses it, and switch the yield manager to them.
evidence_level: source
checks:
- id: eight-leaves
  source: '0x2309c45d44105928b483f608dd6140fb65f3ebde'
  file: contracts/yield/libs/vendor/lido/SSZ.sol
  line: 174
  has: bytes32[8] memory nodes = [
  says: the validator record is rebuilt from eight leaves
  for:
  - what
  - evidence-1
- id: bls-key
  source: '0x2309c45d44105928b483f608dd6140fb65f3ebde'
  file: contracts/yield/libs/vendor/lido/SSZ.sol
  line: 160
  has: mcopy(0x00, add(offset, 32), 48)
  says: the public key leaf is hashed from a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: record-built
  source: '0x2309c45d44105928b483f608dd6140fb65f3ebde'
  file: contracts/yield/libs/ValidatorContainerProofVerifier.sol
  line: 169
  has: Validator memory validator = Validator({
  says: verifyActiveValidatorContainer rebuilds the record from the caller's key and credentials
  for:
  - what
- id: beacon-roots
  source: '0x2309c45d44105928b483f608dd6140fb65f3ebde'
  file: contracts/yield/libs/ValidatorContainerProofVerifier.sol
  line: 108
  has: address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: proofs are checked against EIP-4788 beacon block roots
  for:
  - what
- id: provider-uses
  source: '0x486d8cadc10489b30b64c890aec747f1220eeec3'
  file: contracts/yield/LidoStVaultYieldProvider.sol
  line: 358
  has: VALIDATOR_CONTAINER_PROOF_VERIFIER.verifyActiveValidatorContainer(
  says: the Lido stVault yield provider checks a permissionless unstake request with this verifier
  for:
  - what
  - evidence-2
- id: provider-unstake
  source: '0x486d8cadc10489b30b64c890aec747f1220eeec3'
  file: contracts/yield/LidoStVaultYieldProvider.sol
  line: 302
  has: function unstakePermissionless(
  says: the request it checks is the permissionless unstake
  for:
  - what
  - evidence-2
- id: provider-points-here
  call: '0x486d8cadc10489b30b64c890aec747f1220eeec3'
  fn: VALIDATOR_CONTAINER_PROOF_VERIFIER()(address)
  is: '0x2309c45d44105928b483f608dd6140fb65f3ebde'
  says: the yield provider is fixed to this verifier
  for:
  - what
- id: manager-admin
  storage: '0xeb63cabdd78537b9b72a2afb573f7caa91bd8d94'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000f5058616517c068c7b8c7ebc69ff636ade9066d6'
  says: the yield manager that runs the provider is a proxy with a live admin, so it can be upgraded
  for:
  - justification
  - action
- id: linea-src
  source: '0x2309c45d44105928b483f608dd6140fb65f3ebde'
  file: contracts/yield/libs/ValidatorContainerProofVerifier.sol
  line: 15
  has: security-report@linea.build
  says: the verified source names Linea as its security contact
  for:
  - what
- id: reserve-doc
  source: '0x486d8cadc10489b30b64c890aec747f1220eeec3'
  file: contracts/yield/LidoStVaultYieldProvider.sol
  line: 290
  has: Permissionlessly requests beacon chain withdrawal via EIP-7002 withdrawal contract when reserve is under minimum threshold.
  says: the permissionless unstake is for when the withdrawal reserve is under its minimum
  for:
  - what
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e7b-2be0-72dd-9716-1233215a3dcb, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the verified source rebuilds the Validator from the caller's 48-byte key and the vault's 0x02 withdrawal credentials, merkleises eight nodes with a 48-byte key copy, and proves the container against an EIP-4788 parent block root; the yield provider holds this verifier as an immutable and calls it in the permissionless unstake path, so a third party can force the unstake through it; the yield manager's proxy admin slot names a live ProxyAdmin, so Linea can switch providers; the pinned pq spec gives the record nine fields with a 32-byte XMSS key and the credentials third, so every container proof fails after the fork. No other card covers this address."
  claims: "8fe5881709a56fe03f2e3b4f4b498dc12c4f5b8d7f56676e3a61a8f49c4e0846"
related: []
---

## What happens

This contract proves that a validator staked with Linea's reserve is active, so its unstake can be forced by a third party when the reserve runs low. It rebuilds the validator as eight fields with a 48-byte BLS key. After EIP-8530 records have nine fields, so every proof fails.

## Evidence

- The [verifier](https://etherscan.io/address/0x2309c45d44105928b483f608dd6140fb65f3ebde#code) rebuilds a validator from eight leaves, the first hashed from a 48-byte BLS key.
- The [yield provider](https://etherscan.io/address/0x486d8cadc10489b30b64c890aec747f1220eeec3#code) accepts a permissionless unstake only with this proof, and is fixed to this verifier.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, so the withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

verifyActiveValidatorContainer (line 155) rebuilds a Validator from the caller's 48-byte key and the vault's 0x02 withdrawal credentials (lines 169-181), hashes it with SSZ.hashTreeRoot (vendored from Lido: a 48-byte key copied at line 160, eight nodes at line 174), and proves it under the state root of an EIP-4788 parent block root (line 108). LidoStVaultYieldProvider 0x486d8cad holds the verifier as an immutable and calls it in _validateUnstakePermissionlessRequest (line 358), behind unstakePermissionless (line 302). Linea's YieldManager proxy 0xeb63cabd runs that provider by delegatecall (XATU traces: 122 delegatecalls up to block 26,636,278). The verifier's admin can only change the first-validator gindex, not the record format. Under the pq feature the record has nine fields with a 32-byte key, so the permissionless unstake stops until Linea deploys a new verifier and provider; the yield manager's proxy admin can switch it. Nothing has called the verifier yet.

### Checks

- eth_getCode at block 26,660,000: 9,701 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x2309c45d44105928b483f608dd6140fb65f3ebde: verified, name ValidatorContainerProofVerifier
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified sources of the verifier, of LidoStVaultYieldProvider 0x486d8cad and the names of YieldManager 0x751236a1 and ProxyAdmin 0xf5058616 on Etherscan. XATU traces show no call to the verifier up to block 26,660,000.
- Found from the scan for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3678.
- 2026-12-19: confirmed for issue #3699; every check re-read at block 26,660,000, the proof path and the provider's unstake flow re-read in the verified source. The pending-partial-withdrawals proof beside it proves a state list, not a validator record, and its gindex is admin-updatable.
