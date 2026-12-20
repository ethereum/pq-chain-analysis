---
id: gatedecdsavalidator-d076ac7e-rotate-signer-before-migrating
format: 2
title: A gated root validator's owner key stops validating once its account takes code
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
  address: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  name: GatedECDSAValidator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd076ac7e59b0d79442bbc2b478d9843b7a55db62#code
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
action: Install this validator again with a new owner key before the old owner's account takes real code.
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
  source: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  file: GatedECDSAValidator.sol
  lines:
  - 135
  - 142
  has: if (owner == ECDSA.recover(hash, sig)) return true;
  says: the owner check recovers the signature with plain ECDSA against the owner stored for the calling
    account
  for:
  - what
  - evidence-1
  - justification
- id: validate-entry
  source: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  file: GatedECDSAValidator.sol
  lines:
  - 70
  - 83
  has: function validateUserOp(PackedUserOperation calldata userOp, bytes32 userOpHash)
  says: validation runs in the account's user-operation validation and calls the plain-recover owner check
  for:
  - what
- id: install
  source: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  file: GatedECDSAValidator.sol
  lines:
  - 43
  - 47
  has: function onInstall(bytes calldata data) external payable override {
  says: the calling account sets the owner at install, and can replace it by uninstalling and installing
    again
  for:
  - justification
  - action
- id: validate-selector
  selector: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code
  for:
  - what
---
## What happens

Kernel-style accounts install this validator as their root: one stored owner key signs their operations, and a root-binding gate refuses extra validators. Validation recovers the signature with plain ECDSA against the stored owner. Once that owner's account takes code, the account stops validating.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xd076ac7e59b0d79442bbc2b478d9843b7a55db62#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

validateUserOp (line 70) gates on `RootBinding.isRootOf(msg.sender, address(this))` and then calls `_isOwner`
(lines 135–142), which tries the raw hash and the eth-signed hash with Solady `ECDSA.recover` against
`ecdsaValidatorStorage[msg.sender]` (the precompile, no ERC-1271 branch). The same comparison covers the module's
ERC-1271 answer (line 112). An owner whose account takes real code stops validating; the check runs where the
owner's code cannot have run first, so no vouch helps (`unfixed: no-vouch`). The account replaces the owner by
uninstalling (which the root-binding guard allows only when the account is not a root of another module) and
installing again. The module's comment says it is deployed immutably by CREATE2 with the address in the salt, so
the fix is per-account rotation, not an upgrade.

### Checks

- eth_getCode at block 26,660,000: 4,971 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xd076ac7e59b0d79442bbc2b478d9843b7a55db62: verified, name GatedECDSAValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 branch in the owner check; the recoveries are plain precompile calls

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 1 account by the block,
  XATU logs).
