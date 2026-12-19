---
id: fluidpermissiongate-13e39704-rotate-signer-before-migrating
format: 2
title: Permission gate bot signers must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a bot signer's account takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13e397048395a25573b5096c7e5aca7f9fe12970'
  name: FluidPermissionGate
  project: fluid
  code: verified
  code_url: https://etherscan.io/address/0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637#code
  proxy_of: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  copies: 2
  family: 2e1be90fd0f1662004539d3b980f7d8f
  upgradeable: 'yes'
  admin: '0x0ed35b1609ec45c7079e80d11149a52717e4859a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Add a replacement with setBotSigner and remove the old signer before a bot signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  file: contracts/permissioned/permissionGate/main.sol
  line: 73
  has: ECDSAUpgradeable.recover(digest_, sig_)
  says: the bot signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: botset
  source: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  file: contracts/permissioned/permissionGate/main.sol
  line: 74
  has: _botSigners[signer_] != 1
  says: the recovered address must be in the stored bot signer set
  for:
  - evidence-1
  - what
- id: class12
  source: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  file: contracts/permissioned/permissionGate/main.sol
  lines:
  - 197
  - 199
  has: if (class_ == 1 || class_ == 2) {
  says: the bot signature is checked for class 1 and 2 users
  for:
  - justification
  - what
- id: ecrecover
  source: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - what
- id: throws
  source: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 90
  has: _throwError(error);
  says: recover reverts when no signer comes back
  for:
  - what
- id: setbot
  source: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  file: contracts/permissioned/permissionGate/main.sol
  lines:
  - 378
  - 384
  has: function setBotSigner(address signer_, bool allowed_) external onlyOwner {
  says: the owner can approve or remove a bot signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x13e397048395a25573b5096c7e5aca7f9fe12970'
  fn: owner()(address)
  is: '0x0ed35b1609ec45c7079e80d11149a52717e4859a'
  says: the owner of the gate at the block
  for:
  - action
  - justification
  - what
- id: ownerplain
  code: '0x0ed35b1609ec45c7079e80d11149a52717e4859a'
  is: empty
  says: the owner is an ordinary account with no code, so it can call setBotSigner
  for:
  - action
  - what
- id: team
  source: '0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637'
  file: contracts/permissioned/permissionGate/main.sol
  line: 17
  has: Permissioned Fluid permission gate
  says: the source describes itself as Fluid's permission gate
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-13e39704, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Permission gate bot signers must rotate keys before moving to real code. The gate needs an ECDSA
    signature from an owner-approved bot signer to verify a class 1 or 2 user''s action. A bot signer whose account
    takes real code stops counting; an EIP-7702 delegation keeps working. The owner, an ordinary account, replaces
    signers with setBotSigner. Add a replacement with setBotSigner and remove the old signer before a bot signer''s
    account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 17 of permissionGate/main.sol in the verified source reads \"Permissioned Fluid permission gate\"; Fluid's"
  claims: "a8d8360ae0836c9b5fb9d31d5617288212082e559e4bd147ffb83908ef28d86b"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fluid: main.sol:17 reads \"Permissioned Fluid permission gate\"; all 9 checks and the header facts hold on the node"
  claims: "d1b2669d8b1a914beee1253ee9b328efc851f6a231234e922ae699e0466dcb21"
related: []
---

## What happens

The gate needs an ECDSA signature from an owner-approved bot signer to verify a class 1 or 2 user's action. A bot signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, an ordinary account, replaces signers with setBotSigner.

## Evidence

- [The signature check](https://etherscan.io/address/0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637#code) recovers the signer with ECDSA and rejects one the owner has not approved.
- [setBotSigner](https://etherscan.io/address/0x46f6b38d219e1c08a4283aad0c5b5ef1a4869637#code) lets the owner approve or remove a bot signer.

## Reviewer notes

### Mechanism

_verifyUserAction (main.sol 183-204) resolves the user, then for class 1 or 2 calls _validateBotSignature (69-77): ECDSAUpgradeable.recover on the EIP-712 digest, then requires _botSigners[signer] == 1. Class 3 skips the signature (197-199). previewVerify uses tryRecover and the same mapping (132-134). recover reverts on a zero result (ECDSAUpgradeable 88-92, 152-155), so a signer whose recovery returns nothing is refused. setBotSigner (378-384) is onlyOwner and sets or clears the mapping entry. The owner at the block is 0x0ed35b16..., a plain account with no code. The user_ argument is a typed-data field, never recovered; _effectiveUser treats an EIP-7702 delegation as the account itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for bot signers with code: _validateBotSignature and _previewValidateAction have none (main.sol 69-77, 132-134).
- Ruled out: a direct path without a signature: class 3 users need no bot signature (main.sol 197-199), but a class 1 or 2 user does; auth accounts can reclassify users with allowUser.
- Ruled out: a recovery in real use: the one call to this address in the last 90 days is allowUser (tx 0xb8227ef5...), which recovers nothing; the dossier shows no recoveries by this address.
- Ruled out: a fixed gas amount: the recovery is an ordinary ecrecover in a library with no gas argument, so no rated gas issue here.
- Ruled out: a second address runs the same code (family of 2); its state was not read here.
- Team: line 17 of permissionGate/main.sol in the verified source reads "Permissioned Fluid permission gate"; Fluid's public repository reserves the error IDs 501001-501999, the ones this source uses, for FluidPermissionGateError (Instadapp/fluid-contracts-public, SPEC.md line 243 at 404d73f9).

### Questions

- Is any bot signer approved at block 26,438,999, and is any of them an account that could take real code? The mapping cannot be listed; the LogSetBotSigner logs of this address (and who holds that key) are needed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
