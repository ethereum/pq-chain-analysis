---
id: supervalidator-5c563ba4-rotate-signer-before-migrating
format: 2
title: An intent validator's stored owner stops validating once its account takes code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when the stored owner's account takes real code; the account can install a
  new owner first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x5c563ba4881e3c2710babe76282895efe5c8247d'
  name: SuperValidator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c563ba4881e3c2710babe76282895efe5c8247d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Install the validator again with a new owner key before the old owner's account takes real code.
evidence_level: source
sources:
- who: skylenet:T-01a29136-bee6-748f-af52-d3fa5856667e
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: no-vouch
checks:
- id: recover
  source: '0x5c563ba4881e3c2710babe76282895efe5c8247d'
  file: SuperValidatorBase.sol
  lines:
  - 199
  - 204
  has: signer = ECDSA.recover(ethSignedMessageHash, sigData.signature);
  says: for an account whose stored owner has no code or a 7702 delegation, the signature is recovered
    with plain ECDSA against the merkle root
  for:
  - what
  - evidence-1
  - justification
- id: owner-compare
  source: '0x5c563ba4881e3c2710babe76282895efe5c8247d'
  file: SuperValidatorBase.sol
  lines:
  - 240
  - 245
  has: return signer == _accountOwners[sender] && isValid;
  says: the recovered signer must equal the owner stored for the account
  for:
  - what
- id: owner-code-branch
  source: '0x5c563ba4881e3c2710babe76282895efe5c8247d'
  file: SuperValidatorBase.sol
  lines:
  - 168
  - 182
  has: address owner = _accountOwners[sender];
  says: an owner with other real code goes to Safe-style or ERC-1271 validation instead, so only the stored-key
    branch is carded
  for:
  - what
  - notes
- id: install
  source: '0x5c563ba4881e3c2710babe76282895efe5c8247d'
  file: SuperValidatorBase.sol
  lines:
  - 71
  - 82
  has: _accountOwners[msg.sender] = owner;
  says: the calling account sets the owner at install, and can replace it by uninstalling and installing
    again
  for:
  - justification
  - action
- id: installer-code
  code: '0x0904a871947c955a3d99cc19eb8a5d96006cd354'
  is: contract
  says: one installing account holds contract code at the block (all six do; none is a 7702-delegated
    EOA), so the stored-owner branch governs
  for:
  - what
- id: stored-owner
  call: '0x5c563ba4881e3c2710babe76282895efe5c8247d'
  fn: getAccountOwner(address)(address)
  args:
  - '0x0904a871947c955a3d99cc19eb8a5d96006cd354'
  is: '0xb68b86b3e8a1e4c0542a0183191b92cde885a4b1'
  says: the account's stored owner is a plain key with no code at the block, read for the branch decision
  for:
  - notes
- id: validate-entry
  selector: '0x5c563ba4881e3c2710babe76282895efe5c8247d'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
---
## What happens

Cross-chain intent accounts install this validator: a signed merkle root authorizes their operations, and for an account whose stored owner is a plain key the signature must recover to that owner. Once the owner's account takes code, the account stops validating.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x5c563ba4881e3c2710babe76282895efe5c8247d#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

validateUserOp decodes a SignatureData (merkle root, proofs, signature) and calls
`_createLeafAndVerifyProofAndSignature`, which verifies the source proof and then calls
`_processSignatureForAccountType` (SuperValidatorBase lines 157–182). For a 7702 account the signer must be the
account itself (that branch waits for the owners' own-key ruling, #3673, and is not judged here). For a non-7702
account whose owner has no code or a 7702 delegation, `_processECDSASignature` recovers the merkle root's eth-signed
hash with Solady `ECDSA.recover` (lines 199–204) and `_isSignatureValid` requires
`signer == _accountOwners[sender]` (line 244) — the plain precompile, no ERC-1271 branch for that owner. An owner
with other real code goes to Safe-style chain-agnostic validation or ERC-1271, where the owner's own code answers,
so that branch is not affected. The check runs where the owner's code cannot have run first, so no vouch helps
(`unfixed: no-vouch`). The account replaces the owner by uninstalling and installing the module (its own calls).

### Checks

- eth_getCode at block 26,660,000: 8,640 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x5c563ba4881e3c2710babe76282895efe5c8247d: verified, name SuperValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- all six installing accounts are 107-byte contracts at the block (none is a 7702-delegated EOA), and
  getAccountOwner returns a stored owner with no code for each of them (0xb68b…a4b1 for two of them), so every
  installing account takes the stored-owner branch
- ruled out: an ERC-1271 path for the stored-key branch; the recovery is the plain precompile call

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 6 accounts by the block,
  XATU logs).
