---
id: nativerfqpool-9af2f3c0-rotate-signer-before-migrating
format: 2
title: Native pool quote signers must be rotated before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed quote signer moves its account to real code; Native's Safe can list a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  name: NativeRFQPool
  code: verified
  code_url: https://etherscan.io/address/0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: List the market maker's new key with setSigner before its current signing account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: src/NativeRFQPool.sol
  has: require(quote.signer == ECDSA.recover(digest, quote.signature), ErrorsLib.InvalidSignature());
  says: the market maker's quote signature must recover, by ECDSA, to quote.signer
  line: 233
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: src/NativeRFQPool.sol
  has: require(rfqSigners[quote.signer], ErrorsLib.InvalidSigner());
  says: quote.signer must be on the pool's list
  line: 212
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: src/NativeRFQPool.sol
  has: function setSigner(address signer, bool isSigner) external onlyOwner {
  says: the owner adds or removes quote signers
  line: 167
  for:
  - action
  - evidence-1
  - justification
- id: own
  call: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner is Native's Safe
  for:
  - action
  - justification
- id: rt
  call: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  fn: router()(address)
  is: '0x0f9f2366c6157f2acd3c2bfa45cd9031c152d2cf'
  says: the only router that can call tradeRFQT
  for:
  - what
- id: rtp
  call: '0x0f9f2366c6157f2acd3c2bfa45cd9031c152d2cf'
  fn: paused()(bool)
  is: 'true'
  says: that router's paused state
  for:
  - what
- id: no1271
  bytecode: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: safethr
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs 3 owner signatures
  for:
  - action
  - justification
- id: safever
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Native pool quote signers must be rotated before taking real code. This Native pool pays out
    a trade only when the market maker''s quote signature recovers, by ECDSA, to a signer on the pool''s list. It
    is paused at the block; once Native''s Safe unpauses it, a listed signer whose account takes real code fails
    here (EIP-7702 delegations keep working). List the market maker''s new key with setSigner before its current
    signing account takes real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry. Refuter
    agreed.'
related: []
---

## What happens

This Native pool pays out a trade only when the market maker's quote signature recovers, by ECDSA, to a signer on the pool's list. It is paused at the block; once Native's Safe unpauses it, a listed signer whose account takes real code fails here (EIP-7702 delegations keep working).

## Evidence

- [tradeRFQT](https://etherscan.io/address/0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c#code) requires a listed quote.signer and an ECDSA signature that recovers to it; owner-only setSigner edits the list.

## Reviewer notes

### Mechanism

tradeRFQT is callable only by the router 0x0f9f2366c6157f2acd3c2bfa45cd9031c152d2cf (paused at the block). _verifyPMMSignature requires rfqSigners[quote.signer] (line 212) and quote.signer == ECDSA.recover(digest, quote.signature) (line 233); there is no ERC-1271 path. setSigner (line 167) is onlyOwner; the owner is Native's Safe 1.3.0 (3 signatures). The pool holds no ETH; payouts come from its treasury.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a quote signer with code: the pool has no 0x1626ba7e selector.
- Ruled out: The router's own widget-fee signer is the router's row.

### Questions

- Which addresses are on this pool's quote-signer list at block 26,438,999 (setSigner logs), and do any have real code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
