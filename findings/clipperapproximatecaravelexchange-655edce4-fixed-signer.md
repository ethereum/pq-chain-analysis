---
id: clipperapproximatecaravelexchange-655edce4-fixed-signer
format: 2
title: Clipper Caravel pool stops trading if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the swap, deposit or one-asset exit and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x655edce464cc797526600a462a8154650eee4b77'
  name: ClipperApproximateCaravelExchange
  code: verified
  code_url: https://etherscan.io/address/0x655edce464cc797526600a462a8154650eee4b77#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8cc0304de58fce5147796606db14500d94b5ef2'
value:
  usd: 342139
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before moving the quote signer's account to real code, deploy a new pool with another signer; this pool's
  signer cannot change.
evidence_level: source
checks:
- id: recover
  source: '0x655edce464cc797526600a462a8154650eee4b77'
  file: contracts/ClipperCommonExchange.sol
  line: 362
  has: address signingAddress = ECDSA.recover(theDigest, theSignature.v, theSignature.r, theSignature.s);
  says: the quote signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0x655edce464cc797526600a462a8154650eee4b77'
  file: contracts/ClipperCommonExchange.sol
  lines:
  - 364
  - 369
  has: revert ClipperDataValidation();
  says: a signature that does not recover to DESIGNATED_SIGNER, directly or with tx.origin, reverts
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x655edce464cc797526600a462a8154650eee4b77'
  file: contracts/ClipperCommonExchange.sol
  line: 37
  has: address immutable public DESIGNATED_SIGNER;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x655edce464cc797526600a462a8154650eee4b77'
  file: contracts/ClipperCommonExchange.sol
  line: 117
  has: DESIGNATED_SIGNER = theSigner;
  says: set only in the constructor
  for:
  - action
  - what
- id: swap-sig
  source: '0x655edce464cc797526600a462a8154650eee4b77'
  file: contracts/ClipperApproximateCaravelExchange.sol
  line: 240
  has: verifyDigestSignature(digest, theSignature);
  says: swap checks the signature
  for:
  - what
- id: dep-sig
  source: '0x655edce464cc797526600a462a8154650eee4b77'
  file: contracts/ClipperCaravelExchange.sol
  line: 98
  has: verifyDigestSignature(depositDigest, theSignature);
  says: deposit checks the signature
  for:
  - what
- id: signer
  call: '0x655edce464cc797526600a462a8154650eee4b77'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  says: the signer at the block
  for:
  - what
- id: signer-code
  code: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  is: empty
  says: the signer has no code today
  for:
  - justification
  - what
- id: burn-src
  source: '0x655edce464cc797526600a462a8154650eee4b77'
  file: contracts/ClipperCommonExchange.sol
  lines:
  - 261
  - 270
  has: function burnToWithdraw(uint256 amount) external {
  says: burnToWithdraw pays a holder its share with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: burn-works
  call: '0x655edce464cc797526600a462a8154650eee4b77'
  fn: burnToWithdraw(uint256)()
  args:
  - '0'
  from: '0x0000000000000000000000000000000000000001'
  is: ''
  says: burnToWithdraw runs for a plain address
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x655edce464cc797526600a462a8154650eee4b77'
  fn: totalSupply()(uint256)
  is: '247298810549468591147956'
  says: 247,298 pool tokens exist
  for:
  - whose
- id: "who-sends"
  source: "0x655edce464cc797526600a462a8154650eee4b77"
  file: "contracts/ClipperApproximateCaravelExchange.sol"
  line: 141
  has: "function sellEthForToken(address outputToken, uint256 inputAmount, uint256 outputAmount, uint256 goodUntil, address destinationAddress, Signature calldata theSignature, bytes calldata auxiliaryData) external override marketIsRunning payable {"
  says: "any account can send a swap with the signer's quote"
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
reviews:
- who: r-655edce4, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Clipper Caravel pool stops trading if its fixed signer takes real code. This Clipper pool accepts
    swaps, deposits and single-asset withdrawals only with an ECDSA quote signature of a signer fixed at deployment.
    If that signer''s account takes real code, those calls revert; an EIP-7702 delegation keeps working. burnToWithdraw
    still pays LPs with no signature. Before moving the quote signer''s account to real code, deploy a new pool
    with another signer; this pool''s INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter
    agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Traders bring the key's signature and lose the swap, deposit or one-asset exit; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "a2860cde0063a447a3ac4ac3351b4722a0c2d3e855a54c9518c1a0f1ce88885f"
related: []
---

## What happens

This Clipper pool accepts swaps, deposits and single-asset withdrawals only with an ECDSA quote signature of a signer fixed at deployment. If that signer's account takes real code, those calls revert. burnToWithdraw still pays LPs with no signature. Traders cannot make it vouch.

## Evidence

- [verifyDigestSignature](https://etherscan.io/address/0x655edce464cc797526600a462a8154650eee4b77#code) reverts unless ECDSA recovers DESIGNATED_SIGNER, an immutable.
- [burnToWithdraw](https://etherscan.io/address/0x655edce464cc797526600a462a8154650eee4b77#code) pays a holder its share of every pool asset with no signature.

## Reviewer notes

### Mechanism

verifyDigestSignature (ClipperCommonExchange.sol 361-371) recovers the EIP-712 digest with ECDSA, retries with tx.origin appended, and reverts ClipperDataValidation unless either recovery equals DESIGNATED_SIGNER, an immutable (line 37) set in the constructor (line 117). Swaps, sells, deposits and single-asset withdrawals (ClipperCaravelExchange.sol and ClipperApproximateCaravelExchange.sol) all call it. burnToWithdraw (261-270) burns pool tokens for a pro-rata share of every asset with no signature. At the block the signer 0x0893...f1f8 has no code and nonce 0; the pool holds five assets worth about $342k and 247,298 pool tokens exist. Amended text: traders need the key's signature and lose the swap, deposit or one-asset exit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: burnToWithdraw needs no signature and a simulated call from a plain address succeeds.
- Ruled out: an ERC-1271 path for a signer with code: verifyDigestSignature compares ECDSA recoveries only (lines 362-369).
- Ruled out: a setter or upgrade for the signer: DESIGNATED_SIGNER is immutable and the contract is not a proxy.
- Ruled out: quantum forgery of the signer key: the separate first-study card on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
