---
id: btcdminting-d22fff18-rotate-signer-before-migrating
format: 2
title: BTCD minting orders signed with ECDSA stop if the signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; a benefactor can then use ERC-1271 or replace its
  delegate.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  name: BTCDMinting
  code: verified
  code_url: https://etherscan.io/address/0xd22fff18b5e25ef1f07f8e194b89966652d44f5b#code
  copies: 2
  family: ec85fa6369ace387ea8524d06c0755ec
  upgradeable: 'no'
  admin: '0x64fe9dcfe7de6e68bce8948a570bde72e6bd7308'
value:
  usd: 20693
  basis: held
activity:
  txs_90d: 200
impact: liveness
action: 'Benefactors: replace a delegated signer (removeDelegatedSigner, then a new one) or sign by ERC-1271 before
  an account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  file: src/BTCDMinting.sol
  line: 576
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP-712 branch recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  file: src/BTCDMinting.sol
  lines:
  - 580
  - 581
  has: delegatedSigner[order.benefactor][signer] == DelegatedSignerStatus.CONFIRMED
  says: the recovered signer must be the order's benefactor or a delegate the benefactor confirmed
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  file: src/BTCDMinting.sol
  line: 612
  has: if (!_whitelistedBenefactors.contains(order.benefactor)) {
  says: the benefactor must be on the whitelist
  for:
  - what
- id: erc1271
  source: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  file: src/BTCDMinting.sol
  lines:
  - 590
  - 593
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: a benefactor can instead choose the ERC-1271 type, which asks the benefactor's own code
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  file: src/BTCDMinting.sol
  lines:
  - 405
  - 410
  has: delegatedSigner[msg.sender][_removedSigner] = DelegatedSignerStatus.NOTINITIATED;
  says: a benefactor removes one of its delegates itself
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x7debe7da57d8a00b37a8317f87b1ec71b6250c727848ad04e945a7e4c3903ef6'
  to: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  ok: true
  says: a real mint call to this contract succeeded
  for:
  - evidence-2
- id: delegated
  code: '0x3d3235f6ef3fac8b6340b28d2eeed96e014fc328'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the benefactor that signed that mint is an account with an EIP-7702 delegation
  for:
  - evidence-2
- id: iswl
  call: '0xd22fff18b5e25ef1f07f8e194b89966652d44f5b'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x3d3235f6ef3fac8b6340b28d2eeed96e014fc328'
  is: true
  says: that account is a whitelisted benefactor at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d22fff18, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Read the card, checks and refuter''s attempts: _verifySignature (BTCDMinting.sol 570-603) recovers
    by ECDSA for the benefactor or a confirmed delegate; ERC-1271 type and delegate replacement exist; the real
    mint''s signer holds an EIP-7702 delegation; migration notice as filed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check ok: _verifySignature recovers by ECDSA (lines 576-581), ERC-1271 and removeDelegatedSigner alternatives exist"
  claims: "1abb58571b08a70a3aa7fba1217435869b8914f6b0caedbbc6e5dbf097cb5f87"
related: []
---

## What happens

BTCD Minting mints and redeems against orders signed by a whitelisted benefactor or a delegate it confirmed. It recovers the signer with ECDSA. A signer whose account takes real code stops counting there; an EIP-7702 delegation keeps working. A benefactor can sign by ERC-1271 or replace a delegate.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd22fff18b5e25ef1f07f8e194b89966652d44f5b#code) recovers the signer with ECDSA and accepts the benefactor or a confirmed delegate.
- [A real mint](https://etherscan.io/tx/0x7debe7da57d8a00b37a8317f87b1ec71b6250c727848ad04e945a7e4c3903ef6) was signed by a benefactor whose account holds an EIP-7702 delegation.

## Reviewer notes

### Mechanism

_verifySignature (BTCDMinting.sol 570-603): for signature type EIP712 it recovers the signer with ECDSA.recover and requires signer == order.benefactor or delegatedSigner[benefactor][signer] == CONFIRMED. verifyOrder first requires the benefactor to be in the whitelist set (admin adds and removes). A delegate is set by a whitelisted benefactor (setDelegatedSigner), confirmed by the delegate (confirmDelegatedSigner) and removed by the benefactor (removeDelegatedSigner). Type EIP1271 asks order.benefactor's code through isValidSignature. A signer with real code recovers nothing under EIP-8151, so the EIP712 branch rejects it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the benefactor's own account: the ERC-1271 branch (lines 590-597) asks its code, so a benefactor that takes real code still signs if the new code answers isValidSignature.
- Ruled out: a failure with nobody migrating: the replay of a real mint under EIP-8151 alone gives the same result as today, so this is a notice.
- Ruled out: which delegates are confirmed at the block: only event logs show that, so the card does not claim any exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
