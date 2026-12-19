---
id: umamirroradapter-36cf95e5-rotate-signer-before-migrating
format: 2
title: UMA mirror initializers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an initializer moves to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  name: UmaMirrorAdapter
  code: verified
  code_url: https://etherscan.io/address/0x36cf95e52e12cbe7932917f387bcef038285b06e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 302
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the initializer role to a new key, and revoke the old one once its questions are settled, before that
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  line: 676
  has: if (ECDSA.recover(digest, signature) != initializer) revert InvalidSignature();
  says: the signature is recovered with ECDSA and must equal the initializer
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  line: 675
  has: if (!hasRole(APPROVED_INITIALIZER_ROLE, initializer)) revert UnauthorizedInitializer();
  says: the initializer must hold the approved initializer role
  for:
  - evidence-1
  - justification
  - what
- id: entries
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  lines:
  - 368
  - 370
  has: _verifyInitializerSignature(digest, initializer, deadline, signature);
  says: every question is created after the initializer's signature is verified
  for:
  - what
- id: bsc
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  line: 28
  has: ETH mirror adapter for BSC cross-chain UMA disputes
  says: the contract mirrors BSC questions to UMA's oracle on Ethereum
  for:
  - what
- id: qid
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  lines:
  - 380
  - 384
  has: AncillaryDataLib._appendAncillaryData(initializer, rawAncillaryData);
  says: the question id is the hash of the data with the initializer's address appended
  for:
  - action
  - evidence-2
  - what
- id: qid2
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  line: 384
  has: if (questionID != expectedQuestionId) revert QuestionIdMismatch();
  says: the id must match the expected question
  for:
  - evidence-2
- id: grant
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant it to a new key
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke it from an old key
  for:
  - action
  - evidence-3
- id: roleadmin
  call: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x3f6326b74cf23a5110d8c23d3bf006037f86b672cddd978a5ecd36226f943bba'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the initializer role is administered by the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: admin
  call: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0709f4dda48ae638c65cc1f53aee2b413618ca1d'
  is: true
  says: 0x0709f4dd...ca1d holds the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: admincode
  code: '0x0709f4dda48ae638c65cc1f53aee2b413618ca1d'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
- id: adminnonce
  nonce: '0x0709f4dda48ae638c65cc1f53aee2b413618ca1d'
  is: 12
  says: the admin account has sent 12 transactions
  for:
  - notes
- id: init1
  call: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3f6326b74cf23a5110d8c23d3bf006037f86b672cddd978a5ecd36226f943bba'
  - '0x7579f930d0f1b7f2c81f517e1a92699fd6d849be'
  is: true
  says: 0x7579...49be is an approved initializer
  for:
  - notes
- id: init2
  call: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3f6326b74cf23a5110d8c23d3bf006037f86b672cddd978a5ecd36226f943bba'
  - '0xf223ddcab03898fd471fb57188997e1c1aa66e95'
  is: true
  says: 0xf223...6e95 is an approved initializer
  for:
  - notes
- id: init3
  call: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3f6326b74cf23a5110d8c23d3bf006037f86b672cddd978a5ecd36226f943bba'
  - '0x0af805230b63eab0f2df2d10cf62ba528c4b0bdb'
  is: true
  says: 0x0af8...0bdb is an approved initializer
  for:
  - notes
- id: init4
  call: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3f6326b74cf23a5110d8c23d3bf006037f86b672cddd978a5ecd36226f943bba'
  - '0x3d517c510cde051f662dab253ac1c635cd3e663b'
  is: true
  says: 0x3d51...663b is an approved initializer
  for:
  - notes
- id: init1code
  code: '0x7579f930d0f1b7f2c81f517e1a92699fd6d849be'
  is: empty
  says: this initializer has no code
  for:
  - notes
- id: init2code
  code: '0xf223ddcab03898fd471fb57188997e1c1aa66e95'
  is: empty
  says: this initializer has no code
  for:
  - notes
- id: init3code
  code: '0x0af805230b63eab0f2df2d10cf62ba528c4b0bdb'
  is: empty
  says: this initializer has no code
  for:
  - notes
- id: init4code
  code: '0x3d517c510cde051f662dab253ac1c635cd3e663b'
  is: empty
  says: this initializer has no code
  for:
  - notes
- id: deposit
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  line: 103
  has: function depositToken(address token, uint256 amount) external onlyRole(TREASURY_ADMIN_ROLE) nonReentrant
    {
  says: the treasury admin deposits the tokens the adapter holds
  for:
  - whose
- id: withdraw
  source: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  file: contracts/UmaMirrorAdapter/contracts/UmaMirrorAdapter.sol
  lines:
  - 112
  - 117
  has: onlyRole(TREASURY_ADMIN_ROLE)
  says: the treasury admin withdraws them without any signature
  for:
  - whose
- id: treasury
  call: '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4ba1c0b393f1850d2175b0f2d7c2d42c3f898b0037de3434dbcee26a67c6df66'
  - '0x0709f4dda48ae638c65cc1f53aee2b413618ca1d'
  is: true
  says: the admin account also holds the treasury admin role
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36cf95e52e12cbe7932917f387bcef038285b06e'
  is: '302500000'
  says: the adapter holds 302.5 USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36cf95e5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UMA mirror adapter: new BSC questions open only with an ECDSA signature from a holder of the
    initializer role, which the admin (a live key) grants and revokes: INFORMATIONAL under PQ-17 (was LOW). A question
    id includes its initializer, so the action asks to revoke an old key only once its questions settle. Refuter
    agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All three entry points reach _verifyInitializerSignature (UmaMirrorAdapter.sol:670-677, ECDSA only, no ERC-1271); question id binds the initializer (380-384); EOA admin holds the role admin"
  claims: "ad67f9f1122de84a7d724ddc04c33a3ab21a17f3fa92d94065051cdab8c363fe"
related: []
---

## What happens

This adapter opens UMA oracle requests that mirror BSC questions, but only with an ECDSA signature from an approved initializer key. If an initializer's account takes real code, its questions can no longer be mirrored; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyInitializerSignature](https://etherscan.io/address/0x36cf95e52e12cbe7932917f387bcef038285b06e#code) requires the approved role and an ECDSA signature from the initializer.
- Each question id includes its initializer's address ([source](https://etherscan.io/address/0x36cf95e52e12cbe7932917f387bcef038285b06e#code)), so a new key cannot sign for an old key's questions.
- The [admin](https://etherscan.io/address/0x0709f4dda48ae638c65cc1f53aee2b413618ca1d), an account without code, can grant and revoke the initializer role.

## Reviewer notes

### Mechanism

mirrorAndDispute (any caller), initializeAndPropose and initialize (OPERATOR_ROLE) all pass through _authorizedInitializeQuestion, which calls _verifyInitializerSignature (lines 670-677): the deadline must not have passed, the initializer must hold APPROVED_INITIALIZER_ROLE, and ECDSA.recover of the EIP-712 digest must equal the initializer. There is no ERC-1271 branch. _initializeQuestion then appends ',initializer:<address>' to the ancillary data and requires keccak256 of it to equal expectedQuestionId (lines 380-384), so each question is tied to one initializer address. APPROVED_INITIALIZER_ROLE's admin role is DEFAULT_ADMIN_ROLE, held at the block by 0x0709f4dd...ca1d, an account without code that has sent 12 transactions; it can grantRole and revokeRole. At the block four initializers hold the role (0x7579...49be, 0xf223...6e95, 0x0af8...0bdb, 0x3d51...663b), all without code and with nonce 0. The adapter holds 302.5 USDC, deposited and withdrawn by TREASURY_ADMIN_ROLE (the same admin account); global config: USDC, reward 0, proposal bond 5 USDC, liveness 0, maxResets 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for initializers with code: _verifyInitializerSignature has none (lines 670-677).
- Ruled out: a direct path without a signature: all three entry points that create a question go through _authorizedInitializeQuestion (lines 128-177); the admin and operator cannot create one without an initializer signature.
- Ruled out: unset or contract keys: four initializers hold the role at the block and none has code; the admin holds DEFAULT_ADMIN_ROLE and has no code.
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA.recover, which forwards all gas to the precompile, and no signature that another party already acted on is checked later; the mirror signature binds the disputer's own address and a deadline, and the disputer submits it itself.
- Ruled out: funds locked: the treasury admin withdraws tokens without any signature (withdrawToken, lines 112-118).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
