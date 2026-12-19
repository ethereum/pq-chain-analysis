---
id: coverpaymentmanager-501ace8e-rotate-signer-before-migrating
format: 2
title: Price signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Price signatures are checked with ECDSA against a stored signer list that governance can change.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  name: CoverPaymentManager
  code: verified
  code_url: https://etherscan.io/address/0x501ace8ea57c0f83de8aeb179f32951181e36fc1#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with addSigner and removeSigner before its account takes real code.
evidence_level: source
checks:
- id: verify-fn
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: verifyPrice is declared on this line
  has: function verifyPrice(
  line: 51
  for:
  - evidence-1
  - what
- id: verify-whole
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: the whole verifyPrice body recovers the signer with ECDSA
  has: address signer = ECDSA.recover(hashTypedData, signature);
  lines:
  - 51
  - 68
  for:
  - evidence-1
  - justification
  - what
- id: verify-issigner
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: verifyPrice returns whether the recovered address is in the signer list
  has: return isSigner(signer);
  line: 67
  for:
  - evidence-1
  - justification
  - what
- id: issigner-body
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: the signer list lookup is a set membership test
  has: return _signers.contains(signer);
  line: 122
  for:
  - what
- id: prem-fn
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: verifyPremium is declared on this line
  has: function verifyPremium(
  line: 77
  for:
  - notes
- id: prem-whole
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: the whole verifyPremium body recovers the signer with ECDSA too
  has: address signer = ECDSA.recover(hashTypedData, signature);
  lines:
  - 77
  - 93
  for:
  - notes
- id: dep-fn
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/payment/CoverPaymentManager.sol
  says: depositNonStable is declared on this line
  has: function depositNonStable(
  line: 195
  for:
  - what
- id: dep-call
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/payment/CoverPaymentManager.sol
  says: depositNonStable passes the price signature on
  has: _depositNonStable(token, msg.sender, recipient, amount, price, priceDeadline, signature);
  line: 203
  for:
  - what
- id: dep-verify
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/payment/CoverPaymentManager.sol
  says: the deposit path calls verifyPrice
  has: require(verifyPrice(token, price, priceDeadline, signature), "invalid token price");
  line: 457
  for:
  - what
- id: wd-fn
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/payment/CoverPaymentManager.sol
  says: withdraw is declared on this line
  has: function withdraw(
  line: 241
  for:
  - what
- id: wd-call
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/payment/CoverPaymentManager.sol
  says: withdraw passes the price signature on
  has: _withdraw(msg.sender, amount, recipient, price, priceDeadline, signature);
  line: 248
  for:
  - what
- id: wd-verify
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/payment/CoverPaymentManager.sol
  says: the withdraw path calls verifyPrice
  has: require(verifyPrice(solace, price, priceDeadline, signature), "invalid solace price");
  line: 520
  for:
  - what
- id: add-fn
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: addSigner is declared with the onlyGovernance modifier
  has: function addSigner(address signer) external override onlyGovernance
  line: 134
  for:
  - action
  - justification
  - what
- id: rm-fn
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/SolaceSigner.sol
  says: removeSigner is declared with the onlyGovernance modifier
  has: function removeSigner(address signer) external override onlyGovernance
  line: 145
  for:
  - action
  - what
- id: gov-mod
  source: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  file: contracts/utils/Governable.sol
  says: onlyGovernance compares the caller with the stored governor
  has: require(msg.sender == _governance, "!governance");
  line: 49
  for:
  - what
- id: count
  call: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  fn: numSigners()(uint256)
  is: 1
  says: the signer list has one entry at the block
  for:
  - evidence-2
  - what
- id: signer
  call: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  fn: getSigner(uint256)(address)
  args:
  - 0
  is: '0x6790db64a2c92c6763df63cbc397090e77320136'
  says: the signer at index 0
  for:
  - evidence-2
  - what
- id: signer-listed
  call: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  fn: isSigner(address)(bool)
  args:
  - '0x6790db64a2c92c6763df63cbc397090e77320136'
  is: true
  says: that address is in the signer list
  for:
  - what
- id: signer-code
  code: '0x6790db64a2c92c6763df63cbc397090e77320136'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x6790db64a2c92c6763df63cbc397090e77320136'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
  - what
- id: gov
  call: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  fn: governance()(address)
  is: '0x501ace0e8d16b92236763e2ded7ae3bc2dffa276'
  says: the governance address at the block
  for:
  - what
- id: gov-code
  code: '0x501ace0e8d16b92236763e2ded7ae3bc2dffa276'
  is: empty
  says: the governance account has no code
  for:
  - notes
- id: add-denied
  call: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  fn: addSigner(address)
  args:
  - '0x6790db64a2c92c6763df63cbc397090e77320136'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '!governance'
  says: addSigner from another caller reverts with !governance
  for:
  - action
  - justification
  - what
- id: add-ok
  call: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  args:
  - '0x6790db64a2c92c6763df63cbc397090e77320136'
  from: '0x501ace0e8d16b92236763e2ded7ae3bc2dffa276'
  reverts: false
  says: the same call from the governance address does not revert
  data: '0xeb12d61e0000000000000000000000006790db64a2c92c6763df63cbc397090e77320136'
  for:
  - action
  - what
- id: unpaused
  call: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  fn: paused()(bool)
  is: false
  says: the contract reads not paused at the block
  for:
  - notes
- id: erc1271
  bytecode: '0x501ace8ea57c0f83de8aeb179f32951181e36fc1'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x501ace8e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Price signatures are checked with ECDSA against a stored signer list that
    governance can change. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verifyPrice ECDSA recovery and isSigner membership (source lines 51-68, 67, 122), deposit/withdraw reach verifyPrice (lines 203/457, 248/520), one signer with no code and nonce 0 read on the node, governance-only addSigner/removeSigner shown by source and by the denied/ok calls. The card is a candidate and states what it read; whether any signed price is submitted and whether verifyPremium is called remain stated open questions."
  claims: "80cad5d94f041402aedbedca31843e23d5e5f1817b13f7cd8d71638741c9168d"
related: []
---

## What happens

depositNonStable and withdraw call verifyPrice, which recovers the price signature with ECDSA and looks the address up in the signer list. The list reads one signer; its account has no code and has sent no transaction. addSigner and removeSigner change the list when called by governance.

## Evidence

- [verifyPrice](https://etherscan.io/address/0x501ace8ea57c0f83de8aeb179f32951181e36fc1#code) recovers the price signature with ECDSA and checks the address against the signer list.
- [The signer list](https://etherscan.io/address/0x501ace8ea57c0f83de8aeb179f32951181e36fc1#code) reads one signer whose account has no code and has sent no transaction.

## Reviewer notes

### Mechanism

dep-fn, dep-call, dep-verify and wd-fn, wd-call, wd-verify reach verify-fn; verify-whole recovers with ECDSA and verify-issigner compares the recovered address with the list (issigner-body). add-fn and rm-fn are guarded by gov-mod; gov names the governance address and add-denied, add-ok show the guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for a signer with code: verify-whole shows one ECDSA recovery and no other path, and erc1271 reads the ERC-1271 selector absent from the runtime code.
- Ruled out: verifyPremium: prem-fn and prem-whole show the same ECDSA recovery.
- Ruled out: The contract being paused: unpaused reads false; gov-code reads the governance account without code.

### Questions

- Whether any signed price is currently submitted is not read: the price, its deadline and the token are caller inputs.
- Whether anything calls verifyPremium is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
