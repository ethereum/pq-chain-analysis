---
id: wadzactionauthorizer-24a600b8-rotate-signer-before-migrating
format: 2
title: 'WadzActionAuthorizer: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Shut at the block: no caller or signer registered. The admin can add them; then a signer with real code is refused.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  name: WadzActionAuthorizer
  code: verified
  code_url: https://etherscan.io/address/0x24a600b827a41e29be4b332829b5eb47ff282e92#code
  copies: 2
  family: 33c55697b42c384edd0bad6c3fb8c32a
  upgradeable: 'no'
  admin: '0xa81705c8c247c413a19a244938ae7f4a0393944e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  line: 160
  has: address signer = ECDSA.recover(_digest(_action), _signature);
  says: verifyAndConsume recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  line: 161
  has: if (!_authorizedSigners[signer]) revert UnauthorizedSigner(signer);
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  line: 120
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller-condition
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  line: 155
  has: if (boundVaultId == 0) revert UnauthorizedCaller(caller);
  says: verifyAndConsume reverts unless the caller is bound to a vault, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: caller-write
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  lines:
  - 132
  - 146
  has: emit CallerUpdated(_caller, emittedVaultId, _authorized);
  says: setCaller, the function that binds a caller to a vault, emits CallerUpdated each time
  for:
  - what
  - evidence-3
  - notes
- id: signer-write
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  lines:
  - 122
  - 123
  has: _authorizedSigners[_signer] = _authorized; emit SignerUpdated(_signer, _authorized);
  says: setSigner emits SignerUpdated each time it writes the signer list
  for:
  - what
  - evidence-3
  - notes
- id: no-callers
  logs: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  topic: '0xcc15019682ee721f8dbf129f73a6e7763a23491937abfdb341ed07f6991634b3'
  from: 25633401
  count: 0
  says: no CallerUpdated event from the deployment block to the block, so no caller is bound to a vault
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-signers
  logs: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  topic: '0xfcaa24b1276bfa7dbf77797c0a984b9df924acbeaabd48cd2f1b0eca379b78fa'
  from: 25633401
  count: 0
  says: no SignerUpdated event from the deployment block to the block, so no signer is on the list
  for:
  - what
  - evidence-3
  - notes
- id: caller-setter
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  line: 132
  has: function setCaller(address _caller, uint256 _vaultId, bool _authorized) external onlyRole(CALLER_REGISTRAR_ROLE) {
  says: a holder of CALLER_REGISTRAR_ROLE can bind a caller to a vault
  for:
  - what
  - evidence-2
  - notes
- id: signer-setter-role
  source: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  file: contracts/platform/authorizer/WadzActionAuthorizer.sol
  line: 120
  has: function setSigner(address _signer, bool _authorized) external onlyRole(SIGNER_ADMIN_ROLE) {
  says: a holder of SIGNER_ADMIN_ROLE can add a signer
  for:
  - what
  - evidence-2
  - notes
- id: admin
  call: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  fn: owner()(address)
  is: '0xa81705c8c247c413a19a244938ae7f4a0393944e'
  says: the default admin at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: admin-registrar
  call: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x23e6e437f96431504da60dc18ea188a319d9e814994ecff8934a783a6614b005'
  - '0xa81705c8c247c413a19a244938ae7f4a0393944e'
  is: true
  says: the admin holds CALLER_REGISTRAR_ROLE at the block
  for:
  - what
  - evidence-2
  - notes
- id: admin-signer-admin
  call: '0x24a600b827a41e29be4b332829b5eb47ff282e92'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6f82f19233637990cc5fee2a338f11530b99de438ca6f1e3226d1410814c055e'
  - '0xa81705c8c247c413a19a244938ae7f4a0393944e'
  is: true
  says: the admin holds SIGNER_ADMIN_ROLE at the block
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin-code
  code: '0xa81705c8c247c413a19a244938ae7f4a0393944e'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
  - notes
- id: admin-live
  nonce: '0xa81705c8c247c413a19a244938ae7f4a0393944e'
  min: 1
  says: the admin's account has sent transactions, so it can bind a caller and add a signer
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAndConsume (line 160-161) recovers via ECDSA against _authorizedSigners with no 1271 path; no events since deploy at 25633401 (code absent before); admin holds both roles, live"
  claims: "93fc14f45f0610727dab69bb657981a89bab8ac715d2e388eff919a8f2b17443"
related: []
---

## What happens

WadzActionAuthorizer checks an ECDSA signature from its signer list, but the path is shut at the block: no caller is registered and no signer is listed. Its admin can register a caller and add a signer; then a signer that takes real code is refused. EIP-7702 delegations still work.

## Evidence

- [verifyAndConsume](https://etherscan.io/address/0x24a600b827a41e29be4b332829b5eb47ff282e92#code) reverts for a caller not bound to a vault, then recovers the signature with ECDSA and accepts only a listed signer.
- [setCaller and setSigner](https://etherscan.io/address/0x24a600b827a41e29be4b332829b5eb47ff282e92#code) register a caller and change who may sign; only role holders, the admin among them, can call them.
- No caller or signer was ever registered; the admin is [0xa817…944e](https://etherscan.io/address/0xa81705c8c247c413a19a244938ae7f4a0393944e), an account without code.

## Reviewer notes

### Mechanism

verifyAndConsume (contracts/platform/authorizer/WadzActionAuthorizer.sol, line 152) recovers a signer on line 160 and tests it on line 161 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/platform/authorizer/WadzActionAuthorizer.sol, line 120) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: verifyAndConsume reverts unless the caller is bound to a vault (line 155), and the recovered signer must be listed (line 161). Only setCaller (line 132, which emits CallerUpdated on line 146) binds a caller, and only setSigner (lines 120 to 123) lists a signer; neither event was emitted from deployment (block 25,633,401) to the block. The admin, an account without code that has sent transactions, holds CALLER_REGISTRAR_ROLE and SIGNER_ADMIN_ROLE and can call both; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states that no caller or signer is registered and the admin's way to register them; migration notice and rating stand.
