---
id: clipperverifiedcaravelexchange-e7b0ce05-fixed-signer
format: 2
title: Clipper old pool stops swaps if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the swap, deposit or one-asset exit and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  name: ClipperVerifiedCaravelExchange
  label: 'Clipper Exchange: Old Pool'
  code: verified
  code_url: https://etherscan.io/address/0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8cc0304de58fce5147796606db14500d94b5ef2'
value:
  usd: 7464
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
unfixed: third-party
action: Keep the designated signer an ordinary account (an EIP-7702 delegation keeps working), or move liquidity
  to a new pool first.
evidence_level: source
checks:
- id: recover
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCommonExchange.sol
  line: 351
  has: address signingAddress = ecrecover(theDigest, theSignature.v, theSignature.r, theSignature.s);
  says: the quote is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCommonExchange.sol
  line: 353
  has: require(signingAddress==DESIGNATED_SIGNER
  says: the recovered address must be the designated signer
  for:
  - evidence-1
  - what
- id: fixed
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCommonExchange.sol
  line: 36
  has: address immutable public DESIGNATED_SIGNER;
  says: the signer is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swap
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCaravelExchange.sol
  line: 286
  has: verifyDigestSignature(digest, theSignature);
  says: swap checks the quote
  for:
  - what
- id: dep
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCaravelExchange.sol
  line: 83
  has: verifyDigestSignature(depositDigest, theSignature);
  says: deposit checks the quote
  for:
  - what
- id: wsa
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCaravelExchange.sol
  line: 142
  has: verifyDigestSignature(withdrawalDigest, theSignature);
  says: withdrawSingleAsset checks the quote
  for:
  - what
- id: burn
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCommonExchange.sol
  lines:
  - 250
  - 259
  has: _proportionalWithdrawal(theFractionBaseTen);
  says: burnToWithdraw pays the caller's share with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: unlock
  source: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  file: contracts/ClipperCommonExchange.sol
  lines:
  - 185
  - 191
  has: _transfer(address(this), msg.sender, poolTokens);
  says: a depositor unlocks vested pool tokens by its own call
  for:
  - justification
  - what
- id: signer
  call: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  says: the designated signer at the block
  for:
  - action
- id: signercode
  code: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  is: empty
  says: the signer is an ordinary account today
  for:
  - action
- id: name
  call: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  fn: name()(string)
  is: ClipperDirect Pool Token
  says: pool token name
  for:
  - whose
- id: symbol
  call: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  fn: symbol()(string)
  is: CLPRDRPL
  says: pool token symbol
  for:
  - whose
- id: totalsupply
  call: '0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c'
  fn: totalSupply()(uint256)
  is: 4874620507368070907342
  says: outstanding LP shares
  for:
  - whose
- id: "who-sends"
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperVerifiedCaravelExchange.sol"
  line: 222
  has: "function sellEthForToken(address outputToken, uint256 inputAmount, uint256 outputAmount, uint256 goodUntil, address destinationAddress, Signature calldata theSignature, bytes calldata auxiliaryData) external override receivedInTime(goodUntil) payable {"
  says: "sellEthForToken doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e7b0ce05-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Clipper Caravel exchange: swaps, deposits and single-asset withdrawals need a quote from DESIGNATED_SIGNER,
    fixed in code (the owner only adds assets); liquidity providers still exit unsigned through burnToWithdraw and
    unlockDeposit, pro rata to the pool token: liveness, whose users. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The
    first refuter''s objection (whose) was applied by the author; a second round agreed.'
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-ran ok; swaps and deposits stop, but burnToWithdraw and unlock pay with no signature, so LP funds are not behind the signature; signer is an immutable."
  claims: "1f7b4318ba4ee7750e0c080d3f24a0d720595e966bde79e52e191f5d7b55c9a4"
related: []
---

## What happens

Clipper's old pool runs swaps, deposits and one-asset withdrawals only with an ECDSA quote from one signer fixed at deployment. If its account takes real code, these stop for good and traders can't make it vouch. LPs still burn pool tokens for their share directly.

## Evidence

- [verifyDigestSignature](https://etherscan.io/address/0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c#code) requires ecrecover to return DESIGNATED_SIGNER, an immutable.
- [burnToWithdraw](https://etherscan.io/address/0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c#code) pays the caller its share with no signature.

## Reviewer notes

### Mechanism

verifyDigestSignature (ClipperCommonExchange.sol 350-354) runs ecrecover on the EIP-712 digest and requires DESIGNATED_SIGNER, an immutable set in the constructor (36, 106). deposit, depositSingleAsset, withdrawSingleAsset, sellEthForToken, sellTokenForEth, swap and the transmit variants call it. The owner can only add assets (addAsset); nothing replaces the signer. burnToWithdraw (250-259) burns the caller's pool tokens and pays its share of every asset; unlockDeposit (185-191) releases vested pool tokens to the depositor. Neither checks a signature. Amended text: traders need the key's signature and lose the swap, deposit or one-asset exit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifyDigestSignature has none.
- Ruled out: a signer setter: the only owner function is addAsset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
