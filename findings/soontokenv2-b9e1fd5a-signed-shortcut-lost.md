---
id: soontokenv2-b9e1fd5a-signed-shortcut-lost
format: 2
title: Signed token transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain signed route is lost; a holder can still send tokens with a direct transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721'
  name: SoonTokenV2
  code: verified
  code_url: https://etherscan.io/address/0x1d88386607df98af488bbae3fb809052eda09024#code
  proxy_of: '0x1d88386607df98af488bbae3fb809052eda09024'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd60feb76e45700cdefd5a0666564dbe8ef70073f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders who use signed transfer authorisations to send tokens by direct transfer once their account
  takes real code.
evidence_level: source
checks:
- id: auth
  source: '0x1d88386607df98af488bbae3fb809052eda09024'
  file: contracts/EIP3009Upgradeable.sol
  lines:
  - 91
  - 93
  has: _requireValidSignature(from, structHash, v, r, s);
  says: a signed authorisation by the holder moves the holder's tokens
  for:
  - what
  - whose
- id: recover
  source: '0x1d88386607df98af488bbae3fb809052eda09024'
  file: contracts/EIP3009Upgradeable.sol
  lines:
  - 186
  - 188
  has: ECDSA.recover(digest, v, r, s)
  says: the signer is recovered with ECDSA and must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  selector: '0x1d88386607df98af488bbae3fb809052eda09024'
  fn: transfer(address,uint256)
  says: the token code has the ordinary ERC-20 transfer a holder can call directly
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b9e1fd5a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: signed transfer authorisations check the signer with ECDSA
    only, no ERC-1271 branch; direct transfer stays open.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithAuthorization (EIP3009Upgradeable.sol:91-93) needs ECDSA.recover == from (186-188), no ERC-1271 or pause; direct transfer exists, so PQ-19 fits."
  claims: "5140f09df63a4f8303f3f4b479df671203c8f27bd1dbb3d858bb566db85cc793"
related: []
---

## What happens

The token moves a holder's tokens when a signed transfer authorisation is presented, and checks the signer with ECDSA alone. A holder whose account takes real code can no longer sign this way; an EIP-7702 delegation keeps working. A direct transfer still works.

## Evidence

- [_requireValidSignature](https://etherscan.io/address/0x1d88386607df98af488bbae3fb809052eda09024#code) recovers the signer with ECDSA and compares it with the holder.

## Reviewer notes

### Mechanism

transferWithAuthorization and receiveWithAuthorization (EIP3009Upgradeable.sol) call _requireValidSignature, which recovers the signer with ECDSA.recover and reverts unless it equals the holder; no ERC-1271 path. The proxy delegates to this implementation (EIP-1967 slot). A direct ERC-20 transfer by the holder does not use a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _requireValidSignature (lines 178-189) has none.
- Ruled out: a permit function: the source shows only the three authorisation functions with signatures.
- Ruled out: holdings and who controls upgrades were not read; the card says nothing about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
