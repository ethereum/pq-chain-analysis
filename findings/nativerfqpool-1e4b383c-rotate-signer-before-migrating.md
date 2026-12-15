---
id: nativerfqpool-1e4b383c-rotate-signer-before-migrating
format: 2
title: Native pool quote signers must be replaced before moving to real code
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
  address: '0x1e4b383c14d9001460c810565e770950629615ab'
  name: NativeRFQPool
  project: native
  code: verified
  code_url: https://etherscan.io/address/0x1e4b383c14d9001460c810565e770950629615ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: List the market maker's new key with setSigner before its current signing account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x1e4b383c14d9001460c810565e770950629615ab'
  file: src/NativeRFQPool.sol
  line: 255
  has: require(quote.signer == ECDSA.recover(digest, quote.signature), ErrorsLib.InvalidSignature());
  says: the quote signature must recover, by ECDSA, to quote.signer
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1e4b383c14d9001460c810565e770950629615ab'
  file: src/NativeRFQPool.sol
  line: 234
  has: require(isSigner[quote.signer], ErrorsLib.InvalidSigner());
  says: quote.signer must be on the pool's signer list
  for:
  - evidence-1
  - justification
  - what
- id: call
  source: '0x1e4b383c14d9001460c810565e770950629615ab'
  file: src/NativeRFQPool.sol
  lines:
  - 98
  - 99
  has: _verifyPMMSignature(quote);
  says: tradeRFQT verifies the market maker signature before paying out
  for:
  - evidence-1
  - what
- id: set
  source: '0x1e4b383c14d9001460c810565e770950629615ab'
  file: src/NativeRFQPool.sol
  lines:
  - 178
  - 181
  has: isSigner[signer] = _isSigner;
  says: the owner-only setSigner adds or removes quote signers
  for:
  - action
  - evidence-1
  - justification
- id: mm
  source: '0x1e4b383c14d9001460c810565e770950629615ab'
  file: src/NativeRFQPool.sol
  line: 44
  has: Mapping of authorized market makers who can sign RFQ quotes
  says: the signers are market makers
  for:
  - action
- id: own
  call: '0x1e4b383c14d9001460c810565e770950629615ab'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the pool's owner
  for:
  - action
  - justification
- id: thr
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe needing 3 owner signatures
  for:
  - action
  - justification
- id: ver
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: rt
  call: '0x1e4b383c14d9001460c810565e770950629615ab'
  fn: router()(address)
  is: '0x5c0abf0f651613696a5c57efafc6ab59a460b32d'
  says: the only router that can call tradeRFQT
  for:
  - notes
- id: rtp
  call: '0x5c0abf0f651613696a5c57efafc6ab59a460b32d'
  fn: paused()(bool)
  is: 'false'
  says: the router is not paused
  for:
  - notes
- id: rtl
  call: '0x5c0abf0f651613696a5c57efafc6ab59a460b32d'
  fn: isNativePools(address)(bool)
  args:
  - '0x1e4b383c14d9001460c810565e770950629615ab'
  is: 'true'
  says: the router lists this pool
  for:
  - notes
- id: tre
  call: '0x1e4b383c14d9001460c810565e770950629615ab'
  fn: treasury()(address)
  is: '0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca'
  says: payouts come from this treasury vault
  for:
  - notes
- id: no1271
  bytecode: '0x1e4b383c14d9001460c810565e770950629615ab'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no1271l
  bytecode: '0x1e4b383c14d9001460c810565e770950629615ab'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - notes
- id: proj
  call: '0x1e4b383c14d9001460c810565e770950629615ab'
  fn: name()(string)
  is: Native RFQ Pool
  says: the contract names itself a Native RFQ pool on chain
  for:
  - project
  - what
- id: projsrc
  source: '0x1e4b383c14d9001460c810565e770950629615ab'
  file: src/NativeRFQPool.sol
  line: 65
  has: EIP712("Native RFQ Pool", "1")
  says: the verified source signs quotes under the Native RFQ Pool domain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1e4b383c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''pays out a quoted trade only when the signature recovers to a listed key'' is false
    for the pool: fillOrder, which the router calls, pays out of the treasury without checking the signer list;
    the card should say this of RFQ quotes (tradeRFQT) only. (the card was edited after this answer)'
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Native RFQ pool: tradeRFQT pays out an RFQ quote only when the market maker''s ECDSA signature
    recovers to a key on the pool''s signer list, with no ERC-1271 path; the owner, a 3-signature Safe 1.3.0, can
    list a new key with setSigner. PQ-17 migration notice, re-rated LOW to INFORMATIONAL. Correction from the refuter''s
    objection: the first sentence now limits the signed payout to RFQ quotes, because fillOrder also pays from the
    treasury without the signer list. Kept a candidate with the author''s open question (which keys are listed at
    the block, which needs SignerUpdated logs). Project native from the on-chain name and the EIP-712 domain.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tradeRFQT requires isSigner[quote.signer] (line 234) and an ECDSA recover to it (line 255), with no ERC-1271 path; owner-only setSigner (line 178) lets the 3-of-n Safe list a new key."
  claims: "1709b4f1a744b0aa1bfe9f27da9e53aaee310ae920abf2acf3730a526fde4439"
related: []
---

## What happens

This Native pool pays out an RFQ quote (tradeRFQT) only when the market maker's ECDSA signature recovers to a key on the pool's signer list. A listed key whose account moves to real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [tradeRFQT](https://etherscan.io/address/0x1e4b383c14d9001460c810565e770950629615ab#code) requires a listed quote.signer and an ECDSA signature that recovers to it; owner-only setSigner edits the list.

## Reviewer notes

### Mechanism

tradeRFQT (src/NativeRFQPool.sol, line 84) is onlyRouter; the router 0x5c0abf0f651613696a5c57efafc6ab59a460b32d lists this pool (isNativePools true) and is not paused at the block. It calls _verifyPMMSignature (line 99), which requires isSigner[quote.signer] (line 234) and quote.signer == ECDSA.recover(digest, quote.signature) (line 255); no ERC-1271 selector is in the code. The payout is pulled from the treasury, a CreditVault at 0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca (isCreditPool true; lines 210 and 229). setSigner (line 178) is onlyOwner; the owner is a Safe 1.3.0 needing 3 signatures, which also owns the router.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: fillOrder checks no signature in this pool; its order-book signature is checked elsewhere, not here.
- Ruled out: the treasury vault's own settlement signer is that vault's card, not this one.
- Ruled out: copies: the copies table lists this code at this address only.

### Questions

- Which addresses are on this pool's quote-signer list at block 26,438,999 (SignerUpdated logs since deployment), and does any have real code? The vault's signer and the owner Safe and one of its owners are not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
