---
id: paymentgatewayupgradeable-a6fdf214-rotate-signer-before-migrating
format: 2
title: Payment gateway refuses payments if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc'
  name: PaymentGatewayUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x257f1a9b55bcbcc3862f6634899b8171b95b28c7#code
  proxy_of: '0x257f1a9b55bcbcc3862f6634899b8171b95b28c7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0e7110b4feff80180ea0698c3a978acc2bafc48e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: pay
  source: '0x257f1a9b55bcbcc3862f6634899b8171b95b28c7'
  file: contracts/PaymentGatewayUpgradeable.sol
  lines:
  - 72
  - 75
  has: external whenAuthorized(request_, signature_) whenNotPaused nonReentrant {
  says: pay runs only after the whenAuthorized signature check
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x257f1a9b55bcbcc3862f6634899b8171b95b28c7'
  file: contracts/PaymentGatewayUpgradeable.sol
  lines:
  - 86
  - 93
  has: SafeERC20.safeTransferFrom(
  says: pay moves each listed amount from the caller to its recipient
  for:
  - what
- id: ecdsa
  source: '0x257f1a9b55bcbcc3862f6634899b8171b95b28c7'
  file: contracts/PaymentGatewayUpgradeable.sol
  line: 176
  has: address recoveredSigner = ECDSA.recover(digest, signature_);
  says: the request signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x257f1a9b55bcbcc3862f6634899b8171b95b28c7'
  file: contracts/PaymentGatewayUpgradeable.sol
  lines:
  - 177
  - 179
  has: if (recoveredSigner != signer()) {
  says: the call reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x257f1a9b55bcbcc3862f6634899b8171b95b28c7'
  file: contracts/PaymentGatewayUpgradeable.sol
  lines:
  - 124
  - 127
  has: function setSigner(address signer_) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0x257f1a9b55bcbcc3862f6634899b8171b95b28c7'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 82
  has: if (owner() != _msgSender()) {
  says: onlyOwner checks the caller, not a signature
  for:
  - action
- id: signer
  call: '0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc'
  fn: signer()(address)
  is: '0x2A6bb7f9013D333Cd5c32f650A299f4779c546c5'
  says: the stored signer at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc'
  fn: owner()(address)
  is: '0x2A6bb7f9013D333Cd5c32f650A299f4779c546c5'
  says: the gateway owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x2a6bb7f9013d333cd5c32f650a299f4779c546c5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: unpaused
  call: '0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - what
- id: adminowner
  call: '0x0e7110b4feff80180ea0698c3a978acc2bafc48e'
  fn: owner()(address)
  is: '0x2A6bb7f9013D333Cd5c32f650A299f4779c546c5'
  says: the same account owns the ProxyAdmin that can upgrade the gateway
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a6fdf214, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PaymentGatewayUpgradeable proxy (added from implementation 0x257f1a9b): payments need an ECDSA signature
    of one stored signer, the live owner''s own key (no code), no ERC-1271; the owner can set a new signer with
    setSigner by a direct call. Initialized and unpaused. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed;
    no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay's whenAuthorized compares ECDSA.recover to signer() (lines 176-179); owner-only setSigner (124) replaces it; node shows gateway unpaused (path live), signer=owner=admin owner, no code"
  claims: "a0e1a989bc4008a6c70e16ec45c3c177342752f0b3cee6b4b4dc1806c6602d55"
related: []
---

## What happens

This unpaused gateway lets a payer send tokens to an order's recipients when the request carries an ECDSA signature of its stored signer. If that signer's account takes real code, every payment is refused; an EIP-7702 delegation keeps working, and the owner can set a new signer.

## Evidence

- [pay](https://etherscan.io/address/0x257f1a9b55bcbcc3862f6634899b8171b95b28c7#code) recovers the request's signature with ECDSA and reverts unless it matches the stored signer; setSigner replaces it.
- The [signer](https://etherscan.io/address/0x2a6bb7f9013d333cd5c32f650a299f4779c546c5) is also the owner of the gateway and of its upgrade admin, and its account has no code.

## Reviewer notes

### Mechanism

The address is a transparent proxy running PaymentGatewayUpgradeable. pay (lines 72-97) runs the whenAuthorized modifier (lines 170-181): it hashes the request as EIP-712 typed data, recovers the signer with OpenZeppelin ECDSA.recover (line 176) and reverts InvalidPaymentSignature unless the result equals signer() (lines 177-179). pay then requires the request not expired and the order not yet paid, and moves each recipient's amount from msg.sender with safeTransferFrom (lines 86-93). setSigner (line 124) is onlyOwner, a msg.sender check, so the owner can replace the signer even after its own account takes real code. At the block the gateway is unpaused (initialize pauses it, line 68, so the owner has unpaused it), and signer, gateway owner and ProxyAdmin owner are the same account, which has no code. Under EIP-8151 a signer with real code recovers to nothing, so every pay reverts until a new signer is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whenAuthorized uses only ECDSA.recover (lines 176-179), which never asks the signer's code.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses Solidity's ecrecover, which forwards the gas it has.
- Ruled out: a signature another party relied on: the payer's tokens move only in the same call that checks the signature, so a refused request costs the payer nothing.
- Ruled out: an unused address: the proxy is initialized with an owner and a signer and is unpaused at the block, which needed an owner call after initialize.
- Ruled out: holdings: 0 ETH and no priced tokens at the block; pay moves tokens straight from payer to recipients. Other token balances were not listed, so the card makes no claim about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
