---
id: nativerouter-8a2ddc04-rotate-signer-before-migrating
format: 2
title: Native router fee signers must be rotated before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed signer moves its account to real code; Native's Safe can list a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  name: NativeRouter
  code: verified
  code_url: https://etherscan.io/address/0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00#code
  copies: 1
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with setSigner, and remove the old one, before that signer's account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  file: src/NativeRouter.sol
  has: address recoveredSigner = ECDSA.recover(digest, quote.widgetFeeSignature);
  says: the widget-fee signature is recovered with ECDSA
  line: 349
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  file: src/NativeRouter.sol
  has: require(signers[recoveredSigner], ErrorsLib.InvalidSignature());
  says: the recovered address must be an allowed signer
  line: 351
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  file: src/NativeRouter.sol
  has: function setSigner(address signer, bool isSigner) public onlyOwner {
  says: the owner adds or removes signers
  line: 230
  for:
  - action
  - evidence-1
  - justification
- id: wnp
  source: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  file: src/NativeRouter.sol
  has: external payable override nonReentrant whenNotPaused {
  says: tradeRFQT runs only while the router is not paused
  line: 76
  for:
  - notes
- id: own
  call: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner is Native's Safe
  for:
  - action
  - justification
- id: pause
  call: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  fn: paused()(bool)
  is: 'false'
  says: paused state at the block
  for:
  - notes
- id: no1271
  bytecode: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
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
- id: ext
  source: '0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00'
  file: src/NativeRouter.sol
  has: address recoveredSigner = ECDSA.recover(digest, params.signature);
  says: externalSwap checks the same signer list
  lines:
  - 373
  - 375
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
  note: 're-rated: Native router fee signers must be rotated before taking real code. This Native router passes
    an RFQ trade to a pool only when its widget-fee signature recovers, by ECDSA, to an address on its signer list.
    If that account takes real code, RFQ trades through this router fail (an EIP-7702 delegation keeps working).
    Add a new signer with setSigner, and remove the old one, before that signer''s account takes real code. INFORMATIONAL
    PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This Native router passes an RFQ trade to a pool only when its widget-fee signature recovers, by ECDSA, to an address on its signer list. If that account takes real code, RFQ trades through this router fail (an EIP-7702 delegation keeps working).

## Evidence

- [tradeRFQT](https://etherscan.io/address/0x8a2ddc0461fcf96f81a05529bed540d4f1eb2a00#code) recovers the widget-fee signature with ECDSA and requires an allowed signer; owner-only setSigner edits the list.

## Reviewer notes

### Mechanism

tradeRFQT (whenNotPaused, line 76) calls _verifyRFQSignature, which builds an EIP-712 digest of the quote and widget fee, recovers quote.widgetFeeSignature with ECDSA.recover (line 349) and requires signers[recoveredSigner] (line 351). There is no ERC-1271 path. setSigner (line 230) is onlyOwner; the owner is Native's Safe 1.3.0 (3 signatures). The router is not paused at the block and holds no ETH. externalSwap (lines 373-375) checks the same signer list.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the router has no 0x1626ba7e selector.
- Ruled out: The pools' market-maker quote signatures are checked by each pool and are their own rows.

### Questions

- Which addresses are on this router's signer list at block 26,438,999 (SignerUpdated or equivalent logs), and do any of them have real code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
