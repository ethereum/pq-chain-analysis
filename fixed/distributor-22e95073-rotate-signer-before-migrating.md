---
id: distributor-22e95073-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x22e95073d7a924660bb7222be327c9a6737dc68f#code
  copies: 4
  family: 13744d7983d78869fc47412a3c3fd06f
  upgradeable: 'no'
  admin: '0xbf9ff6038dc3ea4fc8f70b412a0f40b82f8b9642'
value:
  usd: 538
  whose: operator
  basis: held
activity:
  txs_90d: 188
impact: liveness
action: Replace the claim signer with setSigner before moving the signer's account to real code.
evidence_level: executed
checks:
- id: clique
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/Distributor.sol
  line: 30
  has: Clique Airdrop contract
  says: the verified source calls itself Clique's airdrop contract (Merkle and ECDSA)
  for:
  - what
- id: passes
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/BaseDistributor.sol
  line: 294
  has: _signatureCheck(_amount, _released, _handler, _onBehalfOf, _signature, _root, signer, _extra);
  says: every claim checks its signature against the stored signer before it pays
  for:
  - evidence-1
  - what
- id: recover
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/BaseDistributor.sol
  line: 376
  has: address recoveredSigner = ECDSA.recoverCalldata(prefixedHash, _signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/BaseDistributor.sol
  line: 378
  has: if (recoveredSigner != _signer) revert InvalidSignature();
  says: the claim reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/BaseDistributor.sol
  lines:
  - 134
  - 135
  has: function setSigner(address _signer) external onlyRoles(PROJECT_ADMIN) {
  says: the project admin role can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/BaseDistributor.sol
  line: 231
  has: function withdrawFee(address _recipient) external onlyOwner {
  says: only the owner withdraws the ETH the contract holds
  for:
  - whose
- id: fee
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/BaseDistributor.sol
  line: 276
  has: if (msg.value != fee_) {
  says: a first claim pays a fee in ETH into the contract
  for:
  - whose
- id: signer
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: signer()(address)
  is: '0x2766d329b50fafec41c669f35a4148fa3a878945'
  says: the stored claim signer at the block
  for:
  - what
- id: signer-code
  code: '0x2766d329b50fafec41c669f35a4148fa3a878945'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: owner()(address)
  is: '0xbf9ff6038dc3ea4fc8f70b412a0f40b82f8b9642'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xbf9ff6038dc3ea4fc8f70b412a0f40b82f8b9642'
  is: 6
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
  - justification
- id: admin-role
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: PROJECT_ADMIN()(uint256)
  is: 1
  says: the project admin role is role bit 1
  for:
  - evidence-2
- id: roles
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: rolesOf(address)(uint256)
  args:
  - '0xbf9ff6038dc3ea4fc8f70b412a0f40b82f8b9642'
  is: 1
  says: the owner holds the project admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: active()(bool)
  is: true
  says: claims are open at the block
  for:
  - what
- id: token
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: token()(address)
  is: '0xb1110919016846972056ab995054d65560d5f05e'
  says: the token claimed is BILL (Billions Network Token)
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  is: 298332273000000000
  says: the contract holds 0.298 ETH of claim fees
  for:
  - whose
- id: replay-code
  replay: '0xf3ea6ca30205c3c1360009d152cfdba23c72daa68a2eeca29a114b0d74366e49'
  run: eip8151_signer_code
  ok: false
  says: the claim reverts under EIP-8151 with real code at the signer
  for:
  - evidence-3
  - what
- id: replay-deleg
  replay: '0xf3ea6ca30205c3c1360009d152cfdba23c72daa68a2eeca29a114b0d74366e49'
  run: eip8151_signer_delegated
  ok: true
  says: the claim succeeds under EIP-8151 with an EIP-7702 delegation at the signer
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22e95073, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Clique''s BILL airdrop Distributor (verified): every claim requires an ECDSA signature by the
    stored signer (no ERC-1271), and the admin (owner, nonce 6) can replace it with setSigner. A signer that takes
    real code stops claims until then (a replay with the signer as code reverts): a migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL, impact liveness. In use: 188 transactions in 90 days, claims open. Not PQ-15:
    the admin can void outstanding signatures by rotating. The same address''s sender-gas-limit card (PQ-18) is
    separate. Three other addresses run this code (family 13744d79); the dossier does not name them, so no rows
    were added. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via ECDSA.recoverCalldata and reverts unless it equals signer (BaseDistributor.sol:376-378); setSigner (134) is PROJECT_ADMIN, held by the live owner EOA"
  claims: "52044bec9acad32903a1be2197a559bea3e4d26f12529daca4e010e4d29435d7"
related: []
---

## What happens

This Clique airdrop distributor, open for claims at the block, requires an ECDSA signature by its stored signer key on every claim of BILL tokens. If that signer's account takes real code, claims are refused until the admin installs a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The claim check](https://etherscan.io/address/0x22e95073d7a924660bb7222be327c9a6737dc68f#code) recovers the claim signature with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x22e95073d7a924660bb7222be327c9a6737dc68f#code) lets the project admin role replace the signer; the owner, an account in use, holds that role.
- [A real claim](https://etherscan.io/tx/0xf3ea6ca30205c3c1360009d152cfdba23c72daa68a2eeca29a114b0d74366e49) reverts when replayed with real code at the signer, and succeeds with an EIP-7702 delegation there.

## Reviewer notes

### Mechanism

claim (BaseDistributor.sol, line 294) passes the stored signer to _signatureCheck, which hashes the claim (handler, recipient, amounts, root, this address, chain id, extra), recovers it with Solady ECDSA.recoverCalldata (line 376) and reverts InvalidSignature unless the recovered address equals the signer (line 378). Only then does _execute pay through the configured hooks from the vault. setSigner (lines 134-135) replaces the signer and is gated by the PROJECT_ADMIN role (value 1); at the block the owner 0xbf9f...9642, an EOA with nonce 6, holds that role, and as owner can also grant it. The signer 0x2766...8945 has no code and nonce 0 (it only signs off chain). The fee paid on a first claim stays in the contract and only the owner withdraws it (withdrawFee, line 231).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _signatureCheck has none (lines 376-378), and Solady recoverCalldata calls the precompile only.
- Ruled out: a second signature check in the replayed transaction: the claim was sent straight to this address; its only hook (0xb81a91f5269eb8408143f978190f4e43b72896bf, 925 bytes) makes static calls only to its caller, none to the precompile, and the replay with real code at the signer stops at 107,935 gas against 172,146 for the full claim.
- Ruled out: a dormant contract: active() is true, the window runs to the maximum timestamp, and 188 transactions called it in the 90 days to the block.
- Ruled out: an unset or dead admin: the owner is an EOA with nonce 6 holding PROJECT_ADMIN.
- Ruled out: a sender's gas limit alone: a separate candidate on this same contract already covers a claim that runs out of gas on its sender's own limit; this card is only about the signer key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
