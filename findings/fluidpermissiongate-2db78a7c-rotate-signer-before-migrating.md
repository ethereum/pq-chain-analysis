---
id: fluidpermissiongate-2db78a7c-rotate-signer-before-migrating
format: 2
title: Fluid permission gate must replace its bot signer before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the bot signer's account takes real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2db78a7ce712ae4c5436d3d61676e613646f1e32'
  name: FluidPermissionGate
  project: fluid
  code: verified
  code_url: https://etherscan.io/address/0x72a457ffa1feb6e87636130953241da1fa9a2fa1#code
  proxy_of: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  copies: 2
  family: df585c537afcf914fea037e91858e065
  upgradeable: 'yes'
  admin: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Add a new bot signer with setBotSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  file: contracts/permissioned/permissionGate/main.sol
  line: 77
  has: address signer_ = ECDSAUpgradeable.recover(digest_, sig_);
  says: the bot signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: botcheck
  source: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  file: contracts/permissioned/permissionGate/main.sol
  line: 78
  has: if (_botSigners[signer_] != 1) {
  says: the recovered address must be an approved bot signer, else the action reverts
  for:
  - evidence-1
  - justification
  - what
- id: classes
  source: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  file: contracts/permissioned/permissionGate/main.sol
  lines:
  - 201
  - 202
  has: _validateBotSignature(digest_, sig_);
  says: class 1 and 2 user actions need a bot signature
  for:
  - what
  - whose
- id: setter
  source: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  file: contracts/permissioned/permissionGate/main.sol
  lines:
  - 382
  - 386
  has: function setBotSigner(address signer_, bool allowed_) external onlyOwner {
  says: the owner sets or clears bot signers
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2db78a7ce712ae4c5436d3d61676e613646f1e32'
  fn: owner()(address)
  is: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
  says: the owner that can call setBotSigner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x2db78a7ce712ae4c5436d3d61676e613646f1e32'
  fn: isBotSigner(address)(bool)
  args:
  - '0x02391fd1689e97675b1c2f6659f6ac9407baf60c'
  is: true
  says: a bot signer is approved at the block
  for:
  - evidence-1
- id: signer-eoa
  code: '0x02391fd1689e97675b1c2f6659f6ac9407baf60c'
  is: empty
  says: the approved bot signer has no code at the block
  for:
  - notes
- id: no1271
  bytecode: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - notes
- id: no1271s
  bytecode: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the implementation
  for:
  - notes
- id: project
  source: '0x72a457ffa1feb6e87636130953241da1fa9a2fa1'
  file: contracts/permissioned/permissionGate/main.sol
  line: 17
  has: /// @notice Permissioned Fluid permission gate
  says: the verified source names Fluid
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2db78a7c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fluid permission gate: actions by class 1 and 2 users need an ECDSA bot signature (ecrecover only,
    no ERC-1271); the owner, a live 6-of-12 Avocado multisig, can add a new signer with setBotSigner. PQ-17, INFORMATIONAL;
    project fluid from the verified source. Kept; the refuter agreed and confirmed the owner can act and the users''
    funds pass through gated actions.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateBotSignature recovers with ECDSA and requires an approved bot signer (main.sol:77-78) for class 1-2 actions; onlyOwner setBotSigner (382-386) can replace it."
  claims: "b75400216b7e13eda6b92207abfb2e2a9e37f0e6ba96edb19c3744cbd1529b8f"
related: []
---

## What happens

This gate approves actions of class 1 and 2 users on Fluid's permissioned protocols only with an ECDSA signature from an approved bot signer. If the signer's account takes real code, those actions are refused; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x72a457ffa1feb6e87636130953241da1fa9a2fa1#code) recovers the bot signature with ECDSA and requires an approved bot signer.
- The [owner](https://etherscan.io/address/0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e) can add or remove bot signers with setBotSigner.

## Reviewer notes

### Mechanism

verifyUserAction and verifyUserActionAndRequireAllowlisted call _verifyUserAction (main.sol 187-208): the user's class is read; for class 1 or 2, _validateBotSignature (73-81) recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and requires _botSigners[signer] == 1. Class 3 users skip the signature. setBotSigner (382-388, onlyOwner) sets or clears entries; the owner at the block is contract 0x4f6f...d49e, and renounceOwnership is disabled. At the block, 0x02391f...f60c is an approved bot signer, has no code and nonce 0; it was recovered in this address's latest transactions (redeemDelegations calls).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a bot signer with code: neither 1626ba7e nor 0b135d3f is in the implementation's bytecode, and _validateBotSignature has none (lines 73-81).
- Ruled out: the EIP-7702 branch in _effectiveUser concerns the user, not the bot signer.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas; no replay of this code is recorded.
- Ruled out: copies: the study counts one more address with this code; this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
