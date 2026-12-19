---
id: mevhookupgradeablev10-99d32f38-rotate-signer-before-migrating
format: 2
title: Swap hook refuses signed swaps if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99d32f38aa4d1ec911420cba3b52d11cb9f0b0c0'
  name: MevHookUpgradeableV10
  code: verified
  code_url: https://etherscan.io/address/0x81e723bb842050ea7a9e4d368c398803e3dcf60b#code
  proxy_of: '0x81e723bb842050ea7a9e4d368c398803e3dcf60b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x99d32f38aa4d1ec911420cba3b52d11cb9f0b0c0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000081e723bb842050ea7a9e4d368c398803e3dcf60b'
  says: the proxy runs the MevHookUpgradeableV10 implementation
  for:
  - notes
- id: recover
  source: '0x81e723bb842050ea7a9e4d368c398803e3dcf60b'
  file: src/MevHookUpgradeable.sol
  line: 317
  has: address recoveredSigner = ECDSA.recover(structHash, signature);
  says: the swap signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x81e723bb842050ea7a9e4d368c398803e3dcf60b'
  file: src/MevHookUpgradeable.sol
  lines:
  - 319
  - 320
  has: if (!hasRole(SIGNER_ROLE, recoveredSigner))
  says: the recovered address must hold the signer role, else the swap reverts
  for:
  - evidence-1
  - what
- id: signed
  source: '0x81e723bb842050ea7a9e4d368c398803e3dcf60b'
  file: src/MevHookUpgradeableV9.sol
  lines:
  - 125
  - 135
  has: _verifySwapSignature(
  says: a swap with hook data is checked by _verifySwapSignature
  for:
  - what
- id: locked
  source: '0x81e723bb842050ea7a9e4d368c398803e3dcf60b'
  file: src/MevHookUpgradeableV9.sol
  lines:
  - 106
  - 122
  has: revert Locked();
  says: a swap without hook data passes only in the unlocked block, else reverts
  for:
  - what
- id: unlock
  source: '0x81e723bb842050ea7a9e4d368c398803e3dcf60b'
  file: src/MevHookUpgradeableV4.sol
  lines:
  - 77
  - 80
  has: function unlock(uint256 deadline) external onlyRole(SIGNER_ROLE) {
  says: only the signer role unlocks a block
  for:
  - what
- id: setsigner
  source: '0x81e723bb842050ea7a9e4d368c398803e3dcf60b'
  file: src/MevHookUpgradeableV6.sol
  lines:
  - 104
  - 117
  has: function setSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: 'the admin replaces the signer: the old one loses the role, the new one gets it'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x99d32f38aa4d1ec911420cba3b52d11cb9f0b0c0'
  fn: signer()(address)
  is: '0x149b72d7bceccba9d6bf5dd4cc99dfa15b7203a5'
  says: the stored signer at the block
  for:
  - what
- id: signerrole
  call: '0x99d32f38aa4d1ec911420cba3b52d11cb9f0b0c0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x149b72d7bceccba9d6bf5dd4cc99dfa15b7203a5'
  is: true
  says: the stored signer holds the signer role
  for:
  - what
- id: signercode
  code: '0x149b72d7bceccba9d6bf5dd4cc99dfa15b7203a5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: admin
  call: '0x99d32f38aa4d1ec911420cba3b52d11cb9f0b0c0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1d8b1182fc5fe1b674254a6180b71e086ebb1fd8'
  is: true
  says: 0x1d8b...1fd8 holds the admin role at the block
  for:
  - evidence-2
  - justification
  - what
- id: admingrant
  logs: '0x99d32f38aa4d1ec911420cba3b52d11cb9f0b0c0'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22197013
  to: 22197013
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000001d8b1182fc5fe1b674254a6180b71e086ebb1fd8'
  count: 1
  says: the admin role was granted to 0x1d8b...1fd8 at deployment
  for:
  - notes
- id: rotate
  call: '0x99d32f38aa4d1ec911420cba3b52d11cb9f0b0c0'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1d8b1182fc5fe1b674254a6180b71e086ebb1fd8'
  is: 0x
  says: setSigner called by the admin at the block succeeds
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-99d32f38, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x81e723bb, ran 0x7f347ffd earlier). PQ-17 INFORMATIONAL: the Uniswap v4
    MEV hook sends every swap carrying data through ECDSA.recover and requires the signer role; the stored signer
    is keyless (nonce 1776) and the admin (EIP-7702 delegated) can setSigner, passing at the block. Later role grants
    not listed (2,000-block log cap); the card claims none. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "3794511c862420ad1478b8dc57c0fccfda322ad45fb5b7fbd7a91728675d03b6"
related: []
---

## What happens

This swap hook lets a swap that carries data through only if an ECDSA signature recovers the signer. Other swaps pass only in a block the signer unlocked. If the signer's account takes real code, signed swaps fail until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0x81e723bb842050ea7a9e4d368c398803e3dcf60b#code) recovers each swap signature with ECDSA and requires the signer role.
- [setSigner](https://etherscan.io/address/0x81e723bb842050ea7a9e4d368c398803e3dcf60b#code) lets the admin replace the signer, and an admin holds that role at the block.

## Reviewer notes

### Mechanism

The proxy runs MevHookUpgradeableV10 (EIP-1967 slot). Its _beforeSwap (inherited from V9, lines 80-144) reverts Locked for a swap without hookData unless unlockedBlock is the current block, set by unlock() (SIGNER_ROLE only). A swap with hookData goes to _verifySwapSignature (MevHookUpgradeable.sol 287-323): OpenZeppelin ECDSA.recover of the EIP-712 swap hash, then hasRole(SIGNER_ROLE, recovered). The stored signer 0x149b...03a5 holds SIGNER_ROLE and has no code (nonce 1776). setSigner (V6, 104-120, DEFAULT_ADMIN_ROLE) revokes the old signer's role and grants the new one; grantRole/revokeRole do the same. DEFAULT_ADMIN_ROLE was granted at deployment (block 22,197,013) to 0x1d8b...1fd8, an EOA with an EIP-7702 delegation that still holds the role; setSigner called from it at the block returns without revert. The admin also controls upgrades (_authorizeUpgrade, DEFAULT_ADMIN_ROLE). The receive function also sends the basefee refund to the signer with a plain call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySwapSignature uses ECDSA.recover only (line 317).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through the precompile with all gas; no constant gas.
- Ruled out: a direct path for the same act: unlock() by the signer opens the pool to every swap for one block; it does not authorise one named swapper's swap, so it is not the same act.
- Ruled out: an unused address: the proxy is initialized, has a stored signer with SIGNER_ROLE and a live admin; whether swaps still use it is not established (no SwapSignatureUsed log in blocks 26,437,000 to 26,438,999).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
