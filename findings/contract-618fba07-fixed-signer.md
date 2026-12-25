---
id: contract-618fba07-fixed-signer
format: 2
title: Red-envelope grabs stop if the fixed signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, grabbers lose their share of the envelope and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x618fba07c0e106ef742a6db6e9657f3246a961bb'
  code: bytecode
  code_url: https://etherscan.io/address/0x618fba07c0e106ef742a6db6e9657f3246a961bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5defa9c83085c7f606ceb3b5f75fc107945ed7de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a contract with a replaceable signer before the signing key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x618fba07c0e106ef742a6db6e9657f3246a961bb'
  has: 8a4dc3aacabe67fc6d1231b884ccb283f54a112a
  says: the signer address is a constant in the runtime code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x618fba07c0e106ef742a6db6e9657f3246a961bb'
  has: 855afa
  says: the precompile is called with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: grab
  says: the signed grab function is in the code
  bytecode: '0x618fba07c0e106ef742a6db6e9657f3246a961bb'
  has: 63a007964e
  for:
  - what
- id: final
  says: finalWithdraw, which needs no signature, is in the code
  bytecode: '0x618fba07c0e106ef742a6db6e9657f3246a961bb'
  has: 639f1b5248
  for:
  - what
- id: notransfer
  code: '0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - what
- id: "who-sends"
  call: "0x618fba07c0e106ef742a6db6e9657f3246a961bb"
  data: "0xa007964e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Grab: Not eligible for grab"
  says: "any account can send grab: a plain one is stopped by the signature check, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-618fba07, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified red-envelope contract: grabs pay only with a signature from a signer constant in the
    code (0x8a4d...112a, the same as in this lane''s 0x21b1493f card; plain), recovered with all gas, no setter;
    creators take back the rest a day after creation without a signature. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17; holds 0 ETH. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled grab (0xa007964e) requires ecrecover == PUSH20 0x8a4dc3aa\u2026; no function sets a signer; finalWithdraw pays the creator after 0x15180 s with no signature"
  claims: "231ecaf13e00c8eed911da1fb15105ba760be9c10498385169f1edc52ceaba60"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grabbers hold the key's signature and lose their share of the envelope; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "df7ffe95ae7ea973973f2fa9d26245ea626c70039cc9bf56d07faf6c7634f7fc"
related: []
---

## What happens

This red-envelope contract pays a grab only with an ECDSA signature from one key fixed in its code. No function replaces that key: if its account moves to real code, grabs stop. Grabbers cannot make it vouch. Creators still take back the rest after one day without a signature.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x618fba07c0e106ef742a6db6e9657f3246a961bb#code) compares the recovered address with the constant 0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a.

## Reviewer notes

### Mechanism

From the bytecode (decompiled as a lead): grab (selector 0xa007964e) takes an envelope id, an amount and a 65-byte signature, recovers it through the ecrecover precompile with all remaining gas (GAS before STATICCALL), and requires the result to equal the PUSH20 constant 0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a ('Grab: Not eligible for grab'). It then pays the caller in ETH or the envelope's token. create (0x7bb527ff) and finalWithdraw (0x9f1b5248) need no signature; finalWithdraw lets the envelope's creator take the rest after one day. The owner functions are transferOwnership, renounceOwnership and an ETH rescue; none sets the signer, and the contract is no proxy. Amended text: grabbers send the key's signature and lose their share of the envelope when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery STATICCALL passes GAS (855afa), not a constant.
- Ruled out: ERC-1271: selector 0x1626ba7e does not occur in the code.
- Ruled out: signer already has code: none at the block, nonce 0 (a signing-only key, presumed live).
- Ruled out: the key holder acting by direct call: grabs pay msg.sender and need the signature, so the signer cannot grab for others itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
