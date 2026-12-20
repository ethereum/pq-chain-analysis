---
id: ownerecdsavalidator-26423d1c-rotate-signer-before-migrating
format: 2
title: An acceptance-harness validator's owner stops validating once it takes code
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
  address: '0x26423d1c7eff7f21a56dd3065081eb700cd02f50'
  name: OwnerECDSAValidator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26423d1c7eff7f21a56dd3065081eb700cd02f50#code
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
  source: '0x26423d1c7eff7f21a56dd3065081eb700cd02f50'
  file: OwnerECDSAValidator.sol
  lines:
  - 54
  - 63
  has: address signer = ECDSA.recover(userOpHash, userOp.signature);
  says: validation recovers the signature with plain ECDSA and accepts only the owner stored for the calling
    account
  for:
  - what
  - evidence-1
  - justification
- id: install
  source: '0x26423d1c7eff7f21a56dd3065081eb700cd02f50'
  file: OwnerECDSAValidator.sol
  lines:
  - 30
  - 35
  has: function onInstall(bytes calldata data) external {
  says: the calling account sets the owner at install, and can replace it by uninstalling and installing
    again
  for:
  - justification
  - action
- id: validate-entry
  selector: '0x26423d1c7eff7f21a56dd3065081eb700cd02f50'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
---
## What happens

Accounts install this minimal validator to prove that one funded key controls them: a single stored owner signs every user operation. Validation recovers the signature with plain ECDSA and accepts only the stored owner. Once that owner's account takes real code, the account stops validating.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x26423d1c7eff7f21a56dd3065081eb700cd02f50#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

validateUserOp (line 54) reads `_owners[msg.sender]` and compares Solady `ECDSA.recover(userOpHash, signature)`
(the precompile, no ERC-1271 branch) with it (lines 59–62). The module's ERC-1271 answer
(`isValidSignatureWithSender`, lines 65–75) makes the same plain comparison, so a migrated owner loses message
signatures too. The comment says the module exists for an on-chain acceptance harness; one account installed it.
The check runs where the owner's code cannot have run first, so no vouch helps (`unfixed: no-vouch`). The account
replaces the owner by uninstalling and installing the module again (its own calls).

### Checks

- eth_getCode at block 26,660,000: 1,907 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x26423d1c7eff7f21a56dd3065081eb700cd02f50: verified, name OwnerECDSAValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 branch in validation; the recovery is the plain precompile call

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 1 account by the block,
  XATU logs).
