---
id: octarinerfq-50dc6120-rotate-signer-before-migrating
format: 2
title: Octarine RFQ order signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A registered signer stops counting once its account takes real code; its maker can register another.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50dc61207d62f3899cab918cb99b339e03e15852'
  name: OctarineRFQ
  code: verified
  code_url: https://etherscan.io/address/0x50dc61207d62f3899cab918cb99b339e03e15852#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Replace any registered order signer with registerAllowedOrderSigner before moving that signer's account
  to real code.
evidence_level: source
checks:
- id: delegate
  source: '0x50dc61207d62f3899cab918cb99b339e03e15852'
  file: src/octarine-rfq/OctarineRFQ.sol
  lines:
  - 348
  - 353
  has: ECDSA.tryRecover(digest, signature)
  says: after the maker's check fails, the signature is recovered with ECDSA and matched against the maker's registered
    signers
  for:
  - evidence-1
  - justification
  - what
- id: register
  source: '0x50dc61207d62f3899cab918cb99b339e03e15852'
  file: src/octarine-rfq/OctarineRFQ.sol
  lines:
  - 323
  - 326
  has: orderSigners[msg.sender][signer] = allowed;
  says: a maker sets or revokes its own registered signers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50dc6120, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (OctarineRFQ.sol 344-357) recovers a registered signer by ECDSA only; registerAllowedOrderSigner (323-327) lets the maker rotate it; PQ-17 fits."
  claims: "74f648497e8a483dd1cfd0d243c46cf92c5f9309c273ad4c70ab1b9705e62f49"
related: []
---

## What happens

Octarine RFQ fills a quote signed by the maker's key or by a signer the maker registered. A registered signer is checked with ECDSA only, so it stops counting if its account takes real code; an EIP-7702 delegation keeps working. The maker can register another signer at any time.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x50dc61207d62f3899cab918cb99b339e03e15852#code) accepts a registered signer's ECDSA signature when the maker's own check fails.

## Reviewer notes

### Mechanism

_verifySignature (OctarineRFQ.sol 344-357) first calls OpenZeppelin 5.6 SignatureChecker.isValidSignatureNow, which asks a maker with code through ERC-1271 and a maker without code through ECDSA. If that fails it recovers with ECDSA.tryRecover and accepts recovered == maker or orderSigners[maker][recovered]. Registered signers are only ever recovered, never asked through ERC-1271. registerAllowedOrderSigner (323-327) lets the maker (msg.sender) set or revoke any signer. Under EIP-8151 ecrecover returns nothing for a signer with real code, so that signer's quotes are refused until the maker registers another.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The maker's own key: a maker with code is asked through ERC-1271 first (SignatureChecker 5.6, code-size check), so EIP-8151 changes nothing for it beyond what its code answers.
- Ruled out: A taker is checked the same way with no delegates (line 461).
- Ruled out: The contract holds no ETH or tokens at the block, so no funds are at stake here; it was called 37 times in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
