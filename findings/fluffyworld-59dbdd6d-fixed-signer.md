---
id: fluffyworld-59dbdd6d-fixed-signer
format: 2
title: Whitelist mints stop if the stored signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  name: FluffyWorld
  code: verified
  code_url: https://etherscan.io/address/0x59dbdd6d7365c52da6862213693565ca299039fb#code
  copies: 1
  admin: '0x010b50307b00de629bbb647dc4469fcff40dd5aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the stored whitelist signer's account free of real code, or redeploy with a new signer before moving
  it.
evidence_level: source
checks:
- id: name
  source: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  file: FluffyWorld.sol
  has: contract FluffyWorld is Ownable, ERC721A, PaymentSplitter {
  says: the contract is named FluffyWorld
  line: 2349
  for:
  - name
- id: ctor
  source: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  file: FluffyWorld.sol
  has: signerAddressWL = _signerAddressWL;
  says: the constructor stores the signer
  line: 2383
  for:
  - action
  - justification
  - what
- id: wlmint
  source: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  file: FluffyWorld.sol
  has: function WLMint(uint _quantity, bytes calldata signature) external {
  says: WLMint takes a signature
  line: 2408
  for:
  - evidence-1
  - what
- id: recover
  source: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  file: FluffyWorld.sol
  has: ).recover(signature)) revert("You are not in WL whitelist");
  says: WLMint requires the ECDSA recovery to equal the stored signer
  line: 2417
  for:
  - evidence-1
  - justification
  - what
- id: wlstep
  source: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  file: FluffyWorld.sol
  has: if(sellingStep != Step.WhitelistSale) revert("WL Mint not live.");
  says: WLMint requires the whitelist step
  line: 2409
  for:
  - what
- id: setstep
  source: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  file: FluffyWorld.sol
  lines:
  - 2436
  - 2438
  has: sellingStep = Step(_step);
  says: the owner-only setStep sets any sale step, so the whitelist step can reopen
  for:
  - what
  - notes
- id: signer
  storage: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  slot: '0x10'
  is: '0x0000000000000000000000006d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: the stored signer reads this address
  for:
  - justification
  - what
- id: signer-code
  code: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: empty
  says: the signer account has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: 7
  says: the signer account has sent 7 transactions
  for:
  - what
- id: step
  call: '0x59dbdd6d7365c52da6862213693565ca299039fb'
  fn: sellingStep()(uint8)
  is: '1'
  says: the sale step reads 1
  for:
  - what
- id: "who-sends"
  source: "0x59dbdd6d7365c52da6862213693565ca299039fb"
  file: "FluffyWorld.sol"
  line: 2421
  has: "_mint(msg.sender, _quantity);"
  says: "WLMint acts for its sender: allowlisted buyers send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x59dbdd6d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Whitelist mints need the stored signer''s ECDSA signature; real code at
    that account stops them.; the refuter was agree, with no objections. The wording the refuter or reviewer remarked
    on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ctor stores signer (FluffyWorld.sol:2383), WLMint recovers against it (2417), signer code empty, nonce 7, sellingStep 1 (PublicSale), WLMint needs WhitelistSale (2409)"
  claims: "febe3eb14c118da5c0396008237dda42c7a0015479f6de1010805d4d4333cf66"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WLMint compares ECDSA recover to signerAddressWL set only in constructor (lines 2383, 2417), no setter; sale step 1 now, owner setStep can reopen whitelist; signer no code; buyers lose, unfixed third-party"
  claims: "6a4c27369287db7d9c50ae02c1fa7da0074c737b4fd36a52b2106c511dc2749c"
related: []
---

## What happens

Whitelist mints need an ECDSA signature from the signer the constructor stored. The sale is in its public step now; the owner can switch it back to the whitelist step. If that signer's account takes real code, whitelist mints stop, and buyers can't make it vouch; a 7702 delegation still works.

## Evidence

- [WLMint](https://etherscan.io/address/0x59dbdd6d7365c52da6862213693565ca299039fb#code) reverts unless the ECDSA recovery of the message equals the stored signer.

## Reviewer notes

### Mechanism

wlmint, recover: WLMint compares the stored signer with the ECDSA recovery. ctor shows the constructor writing it. signer, signer-code, signer-nonce read the stored signer, its code and its transaction count. step and wlstep show the step guard: the sale is in its public step (1) at the block, and setstep shows the owner-only setStep can switch it back to the whitelist step. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: wlstep: WLMint requires the whitelist step, and step reads 1 (PublicSale) at the block, so the path is not open now; setstep shows the owner can switch it back.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
