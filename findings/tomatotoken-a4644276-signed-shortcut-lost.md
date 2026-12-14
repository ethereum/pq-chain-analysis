---
id: tomatotoken-a4644276-signed-shortcut-lost
format: 2
title: Vote delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain signed delegation is lost; the holder can still delegate by calling directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  name: TomatoToken
  code: verified
  code_url: https://etherscan.io/address/0xa464427671333bbb3111beffb5f8f98b3110f64b#code
  copies: 2
  family: b512e23420b4714cc19561fc50f5d424
  upgradeable: 'no'
  admin: '0x5a5af8362cf6c40fac12148e7abf5e320d7afb50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Delegate votes by a direct call before moving the account to real code, rather than relying on a signed
  delegation.
evidence_level: source
checks:
- id: name
  source: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  file: contracts/TomatoToken.sol
  line: 14
  has: contract TomatoToken is ERC20(
  says: the contract is declared TomatoToken
  for:
  - name
- id: sig-decl
  source: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  file: contracts/TomatoToken.sol
  line: 96
  has: function delegateBySig(
  says: the signed delegation function is declared here
  for:
  - what
- id: recover
  source: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  file: contracts/TomatoToken.sol
  line: 132
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer of a delegation is whatever ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  file: contracts/TomatoToken.sol
  line: 83
  has: function delegate(address delegatee) external {
  says: a holder can delegate directly with no signature
  for:
  - action
  - justification
  - what
- id: direct-call
  call: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000003'
  is: 0x
  says: a direct delegate call from an arbitrary address succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  fn: totalSupply()(uint256)
  is: 46000000000000000000000000000000
  says: total supply reads 46000000000000000000000000000000 base units
  for:
  - notes
- id: ok
  call: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001ccefbe50262cf97a3db99a7f944314dd7851baef3a6eb296d5ee3ae2aa438d461444024b8410ce582a13273342b8a7614e401abf763fa1c8a38d9622b28473b5a'
  is: 0x
  says: a fresh key's signature over nonce 0 is accepted
  for:
  - what
- id: ok-stub
  call: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001ccefbe50262cf97a3db99a7f944314dd7851baef3a6eb296d5ee3ae2aa438d461444024b8410ce582a13273342b8a7614e401abf763fa1c8a38d9622b28473b5a'
  override:
    '0x78a3facf5a0baf0d717fdf64e7ad122dcc75f0de':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: 'same call with ERC-1271-answering code at the signer: still accepted'
  for:
  - notes
- id: bad-nonce-stub
  call: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001ccefbe50262cf97a3db99a7f944314dd7851baef3a6eb296d5ee3ae2aa438d461444024b8410ce582a13273342b8a7614e401abf763fa1c8a38d9622b28473b5a'
  override:
    '0x78a3facf5a0baf0d717fdf64e7ad122dcc75f0de':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: invalid nonce
  says: same signature with nonce 1 is refused even with the stub at the signer
  for:
  - notes
- id: bad-nonce
  call: '0xa464427671333bbb3111beffb5f8f98b3110f64b'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001ccefbe50262cf97a3db99a7f944314dd7851baef3a6eb296d5ee3ae2aa438d461444024b8410ce582a13273342b8a7614e401abf763fa1c8a38d9622b28473b5a'
  reverts_with: invalid nonce
  says: same signature with nonce 1 is refused without the stub
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa4644276, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (TomatoToken.sol:96) recovers the signer by ecrecover at line 132, with no isValidSignature; delegate(address) at line 83 is the direct twin; ok call shows the path live."
  claims: "1621767d584a98b2c84472880c74d31f3954056f0735bcaf1ffa3e6e616913f5"
related: []
---

## What happens

Delegating votes by signature recovers the signer with ecrecover and nothing else; the direct delegate call needs no signature. A holder whose account takes real code can no longer sign a delegation, but can still delegate directly. A fresh key's signed delegation is accepted today.

## Evidence

- [TomatoToken source](https://etherscan.io/address/0xa464427671333bbb3111beffb5f8f98b3110f64b#code) recovers the delegation signer with ecrecover.

## Reviewer notes

### Mechanism

Check recover shows the signer of a signed delegation is the ecrecover result; check sig-decl shows the function. Checks ok, ok-stub, bad-nonce and bad-nonce-stub show that ERC-1271-answering code at the signer changes neither the accepted call nor the refused one. Checks direct and direct-call show the unsigned path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ok-stub and bad-nonce-stub: code at the signer address that answers the ERC-1271 magic value does not change the outcome, so no ERC-1271 path is asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
