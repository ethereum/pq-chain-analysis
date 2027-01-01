---
id: yodlrouter-aedaf330-fixed-signer
format: 2
title: YodlRouter rejects externally priced payments once its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose a payment at an outside rate and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaedaf330ae63926937588e728d9a6c80f033fc77'
  name: YodlRouter
  code: verified
  code_url: https://etherscan.io/address/0xaedaf330ae63926937588e728d9a6c80f033fc77#code
  copies: 3
  family: '9f17bdcacbb4bebfd9e3876a8c0699be'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep RATE_VERIFIER a plain account, or deploy a new router with a new signer first; a delegation keeps working.
evidence_level: source
checks:
- id: const
  source: '0xaedaf330ae63926937588e728d9a6c80f033fc77'
  file: src/AbstractYodlRouter.sol
  lines:
  - 18
  - 19
  has: address public constant RATE_VERIFIER =
  says: the rate signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ext-branch
  source: '0xaedaf330ae63926937588e728d9a6c80f033fc77'
  file: src/AbstractYodlRouter.sol
  lines:
  - 161
  - 164
  has: revert("Invalid signature for external price feed");
  says: an external feed reverts without a valid rate signature
  for:
  - justification
  - what
- id: verify
  source: '0xaedaf330ae63926937588e728d9a6c80f033fc77'
  file: src/AbstractYodlRouter.sol
  lines:
  - 323
  - 325
  has: recoverSigner(ethSignedMessageHash, priceFeed.signature) ==
  says: the recovered address must equal RATE_VERIFIER
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xaedaf330ae63926937588e728d9a6c80f033fc77'
  file: src/AbstractYodlRouter.sol
  line: 334
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the rate signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: empty
  says: the rate signer has no code
  for:
  - action
  - what
- id: "who-sends"
  source: "0xaedaf330ae63926937588e728d9a6c80f033fc77"
  file: "src/routers/YodlTransferRouter.sol"
  line: 96
  has: "require(IERC20(params.token).allowance(msg.sender, address(this)) >= finalAmount, \"insufficient allowance\");"
  says: "yodlWithToken acts for its sender: payers send it with the signature"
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
  rating: MEDIUM
reviews:
- who: r-aedaf330, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YodlRouter: the constant RATE_VERIFIER is needed only for externally-fed payments; unconverted
    and Chainlink payments need no signature; the router holds WETH dust: a migration notice. Re-rated MEDIUM to
    INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant RATE_VERIFIER on lines 18-19, codeless; only feed-priced payments revert, payers keep their tokens, other payments unaffected; INFORMATIONAL and third-party hold; all checks ok"
  claims: "e5d06a87e9e5265ee2f8fc087f8210e95392ed1df11a4164d7d271764c623c61"
related: []
---

## What happens

A payment priced by an external feed needs a rate signed with ECDSA by RATE_VERIFIER, an address fixed in the code. Once that account takes real code, such payments revert. Payers cannot make it vouch; an EIP-7702 delegation keeps working. Chainlink-priced and unconverted payments are not affected.

## Evidence

- [verifyRateSignature](https://etherscan.io/address/0xaedaf330ae63926937588e728d9a6c80f033fc77#code) compares an ecrecover result with the constant RATE_VERIFIER.

## Reviewer notes

### Mechanism

exchangeRate (AbstractYodlRouter.sol line 131), used by yodlWithToken, yodlWithCurve and yodlWithUniswap, reverts with 'Invalid signature for external price feed' when the first feed is EXTERNAL_FEED and verifyRateSignature returns false (lines 161-164). verifyRateSignature (lines 306-326) hashes currency, amount and deadline as an Ethereum signed message, recovers it with ecrecover (line 334) and requires the constant RATE_VERIFIER (line 18). The router has no owner and no setter. Amended text: payers need the key's signature and lose a payment at an outside rate when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: only the ecrecover result is compared (lines 323-325).
- Ruled out: a setter: RATE_VERIFIER is a constant.
- Ruled out: held deposits: sweep (line 247) sends any balance to the treasury; no user balance waits on the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
