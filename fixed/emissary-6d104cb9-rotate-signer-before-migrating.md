---
id: emissary-6d104cb9-rotate-signer-before-migrating
format: 2
title: 'Emissary implementation: rotate an ECDSA signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a sponsor's stored signer moves its own account to real code; the sponsor can store
  a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  name: Emissary
  code: verified
  code_url: https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code
  copies: 4
  family: e257736ab831dda52b05d68f2f63e28b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell sponsors to store a new signer with setConfig before a stored signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 301
  - 303
  has: return (ECDSA.recoverCalldata(digest, signatureData) == signer);
  says: the ECDSA validator compares a recovery with the signer the sponsor stored
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: store
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 114
  - 168
  has: slot.storeAddress(signer);
  says: setConfig stores the signer from the config under the sponsor's config id and lock tag
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 201
  - 205
  has: if (account != msg.sender) {
  says: a sponsor calling setConfig itself needs no signature of its own
  for:
  - action
  - what
- id: allocator
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 162
  - 214
  has: if (!init) {
  says: replacing a signer already stored under the same config id also needs the allocator's signature; a new config
    id does not
  for:
  - action
  - justification
- id: emit
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  line: 217
  has: emit EmissaryConfigUpdated(account, config.validator, lockTag);
  says: every setConfig emits EmissaryConfigUpdated
  for:
  - evidence-2
  - what
- id: impl
  call: '0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263'
  fn: implementation()(address)
  is: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  says: the proxy runs this implementation
  for:
  - what
- id: nologs
  logs: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  topic: '0xea8685e1180d143cf8e858e730853108cb4f6b46f3ab63a29074da66ca1d9e0e'
  from: 24534681
  count: 0
  says: no config was set on the implementation in this range
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d104cb9-q, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: the study lead (2026-12-01): a rotate-signer notice on both the implementation and the proxy (overrides, for
    this contract, the rule that an implementation not used alone has no finding). The Compact Emissary implementation:
    setConfig lets any sponsor store an ECDSA signer for itself; no config set (no EmissaryConfigUpdated logs, blocks
    24,534,681 to 26,438,999); the card names the proxy''s own card. Moved to rotate-signer-before-migrating, PQ-17,
    INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

This is the implementation behind proxy 0x1c61d49e, which has its own card. setConfig lets any sponsor store an ECDSA signer for itself. Once that signer's account takes real code its signatures fail; an EIP-7702 delegation keeps working. No config is set here yet.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) compares an ECDSA recovery with the sponsor's stored signer; [setConfig](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) stores it.
- No EmissaryConfigUpdated logs on this address from block 24,534,681 to 26,438,999 ([code](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code)).

## Reviewer notes

### Mechanism

_validateSignature (Emissary.sol 301-303) loads the signer stored for the sponsor, config id and lock tag and compares ECDSA.recoverCalldata with it, with no ERC-1271 fallback. setConfig (114-218) stores that signer from the first 20 bytes of validatorConfig (167-168); a sponsor calling it itself needs no signature (201), and replacing a signer already stored under the same config id also needs the allocator's ERC-1271 signature (211-214), while a fresh config id does not. Every call emits EmissaryConfigUpdated (217). This address is the implementation that proxy 0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263 delegates to; anyone can also call setConfig here directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a stored ECDSA signer: the ECDSA validator only compares the recovery with the stored address (lines 301-303).
- Ruled out: a closed path: setConfig is open to any sponsor at any time (lines 114-218), so the empty event history does not close it.
- Ruled out: the proxy 0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263 that runs this code: it has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
