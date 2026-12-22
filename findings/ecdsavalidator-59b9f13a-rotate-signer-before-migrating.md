---
id: ecdsavalidator-59b9f13a-rotate-signer-before-migrating
format: 2
title: A Kernel-style owner key stops validating once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the stored owner's account takes real code; the account can install a
  new owner first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x59b9f13a38833d8765b18bb95bfb8e962699f29f'
  name: ECDSAValidator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x59b9f13a38833d8765b18bb95bfb8e962699f29f#code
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: module installed as a validator on a live account (isModuleInstalled true at the block); the key is recovered with plain ECDSA inside validateUserOp, where no vouch can be set (unfixed: no-vouch); every check re-ran ok on the node; INFORMATIONAL migration notice per the protocol-change rubric; no duplicate card for this address and pattern"
  claims: "2997180d8033e390e433e072ef061fc0cbe9507e6397324361a60f3ac9e50ad9"
related:
- ecdsavalidator-8475a584-rotate-signer-before-migrating
unfixed: no-vouch
checks:
- id: installed
  call: "0x24ca01a120bb6a81bb859d7f26583e7d835792bb"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0x59b9f13a38833d8765b18bb95bfb8e962699f29f", "0x"]
  is: true
  says: account 0x24ca…92bb has this module installed as a validator at the block
  for: [notes]
- id: recover
  source: '0x59b9f13a38833d8765b18bb95bfb8e962699f29f'
  file: ECDSAValidator.sol
  lines:
  - 55
  - 65
  has: address owner = ecdsaValidatorStorage[msg.sender].owner;
  says: validation recovers the signature with ECDSA and accepts only the owner stored for the calling
    account
  for:
  - what
  - evidence-1
  - justification
- id: no-1271
  source: '0x59b9f13a38833d8765b18bb95bfb8e962699f29f'
  file: ECDSAValidator.sol
  lines:
  - 57
  - 63
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: the validation path compares the recovery with the stored owner and has no ERC-1271 branch for
    a key with code
  for:
  - what
- id: install
  source: '0x59b9f13a38833d8765b18bb95bfb8e962699f29f'
  file: ECDSAValidator.sol
  lines:
  - 26
  - 29
  has: function onInstall(bytes calldata _data) external payable override {
  says: the calling account sets the owner at install, and can replace it by uninstalling and installing
    again
  for:
  - justification
  - action
- id: validate-entry
  selector: '0x59b9f13a38833d8765b18bb95bfb8e962699f29f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
---
## What happens

Kernel-style accounts install this validator so one stored owner key signs their user operations. Validation recovers the operation's signature with plain ECDSA and accepts only the owner stored for the calling account. Once that owner's account holds real code, the account stops validating.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x59b9f13a38833d8765b18bb95bfb8e962699f29f#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

Same verified source as the carded 0x8475a584 build (identical ECDSAValidator file, a different compiler output:
1,694 runtime bytes against 1,707). The account calls the module's validateUserOp, which reads the owner stored for
`msg.sender`, tries the raw userOpHash and its eth-signed form with Solady `ECDSA.recover`, and accepts only the
stored owner. Solady's `recover` uses the precompile and never asks the key's contract, so an owner whose account
takes real code stops validating. The module's ERC-1271 answer (`isValidSignatureWithSender`, lines 73–84) makes
the same comparison. The check runs where the owner's code cannot have run first, so no vouch helps
(`unfixed: no-vouch`). The account replaces the owner only by uninstalling and installing the module again.

### Checks

- eth_getCode at block 26,660,000: 1,694 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x59b9f13a38833d8765b18bb95bfb8e962699f29f: verified, name ECDSAValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- the verified source is line-for-line the file verified for 0x8475a584; the runtime bytes differ (a different
  build), so each address is carded on its own

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 1 account by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0x24ca01a120bb6a81bb859d7f26583e7d835792bb (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
