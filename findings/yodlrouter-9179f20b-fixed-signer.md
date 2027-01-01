---
id: yodlrouter-9179f20b-fixed-signer
format: 2
title: Yodl router refuses signed rates if its fixed rate key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose a payment at an outside rate and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  name: YodlRouter
  code: verified
  code_url: https://etherscan.io/address/0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new router with a new rate key and move signed-rate payments to it before RATE_VERIFIER's account
  takes real code.
evidence_level: source
checks:
- id: const
  source: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  file: src/AbstractYodlRouter.sol
  line: 17
  has: address public constant RATE_VERIFIER = 0xc71f6e1e4665d319610afA526BE529202cA13bB7;
  says: the rate key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  file: src/AbstractYodlRouter.sol
  line: 242
  has: return recoverSigner(ethSignedMessageHash, priceFeed.signature) == RATE_VERIFIER;
  says: a signed rate counts only when the recovered address is RATE_VERIFIER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  file: src/AbstractYodlRouter.sol
  line: 248
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: external
  source: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  file: src/AbstractYodlRouter.sol
  lines:
  - 125
  - 128
  has: revert("Invalid signature for external price feed");
  says: an external-feed rate whose signature fails the check reverts the payment
  for:
  - evidence-2
  - what
- id: pay
  source: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  file: src/routers/YodlTransferRouter.sol
  line: 134
  has: TransferHelper.safeTransferFrom(params.token, msg.sender, params.receiver, receivedAmount);
  says: a payment moves the payer's tokens to the receiver
  for:
  - what
- id: nofeed
  source: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  file: src/routers/YodlTransferRouter.sol
  line: 82
  has: if (params.priceFeeds[0].feedAddress != address(0) || params.priceFeeds[1].feedAddress != address(0)) {
  says: a payment with no price feed skips the rate conversion
  for:
  - what
- id: vcode
  code: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: empty
  says: the rate key has no code at the block
  for:
  - action
- id: vnonce
  nonce: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: 0
  says: the rate key has never sent a transaction
  for:
  - notes
- id: vcall
  call: '0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd'
  fn: RATE_VERIFIER()(address)
  is: '0xc71f6e1e4665d319610afA526BE529202cA13bB7'
  says: the deployed router returns this rate key
  for:
  - notes
- id: "who-sends"
  source: "0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd"
  file: "src/routers/YodlTransferRouter.sol"
  line: 92
  has: "require(IERC20(params.token).allowance(msg.sender, address(this)) >= finalAmount, \"insufficient allowance\");"
  says: "yodlWithToken acts for its sender: payers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "fees-out"
  source: "0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd"
  file: "src/AbstractYodlRouter.sol"
  line: 195
  has: "TransferHelper.safeTransfer(token, yodlFeeTreasury, IERC20(token).balanceOf(address(this)));"
  says: "what the router holds goes to Yodl's fee treasury: it keeps no payer's money"
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9179f20b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the code makes it certain; it should say: keep the rate key a plain EOA
    (or a 7702 delegation) while this router is used, or deploy a new router with a new key first (the card was
    edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YodlRouter (verified): a signed rate counts only when ecrecover returns the constant RATE_VERIFIER;
    no setter, no upgrade. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL; payments with no rate
    or Chainlink rates keep working. Correction from the refuter: the empty action now says to deploy a new router
    with a new rate key first; the question on who holds the key was dropped. The question whether this router is
    still in use stays, so it stays a candidate.'
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: RATE_VERIFIER is a constant (line 17), compared with ecrecover (242, 248), revert on failure (125-128), unfeed payments skip it; key has no code and nonce 0; INFORMATIONAL fits."
  claims: "2bf1482597333cd89dbf51e7faa17b338b4b69654d78300c1261611bd542b560"
related: []
---

## What happens

This router pays a receiver for a payer and can convert the amount by a rate signed offchain. It accepts that rate only if ECDSA recovers a key fixed in its code. If that account takes real code, payments with a signed rate revert. Payments without one still work. Payers cannot make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd#code) fixes RATE_VERIFIER as a constant and accepts a signed rate only when ECDSA recovers it.
- A payment whose signed rate fails this check reverts with "Invalid signature for external price feed" ([source](https://etherscan.io/address/0x9179f20b028ecbfcb7c3ada495b5a30d4c437ffd#code)).

## Reviewer notes

### Mechanism

yodlWithToken, yodlWithUniswap and yodlWithCurve call exchangeRate when a price feed is given. In exchangeRate (AbstractYodlRouter.sol, lines 119-128), a first feed of type EXTERNAL_FEED (2) goes to verifyRateSignature, and a false answer reverts. verifyRateSignature (lines 235-243) hashes currency, amount and deadline as an eth_sign message, returns false past the deadline, and compares ecrecover's result (line 248, all gas forwarded) with the constant RATE_VERIFIER (line 17). The contract has no owner and is not a proxy, so the key cannot change. Payments with no feed skip exchangeRate (YodlTransferRouter.sol line 82), and Chainlink feeds need no signature. Amended text: payers need the key's signature and lose a payment at an outside rate when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the rate key: verifyRateSignature has none (lines 235-243).
- Ruled out: a setter or upgrade: RATE_VERIFIER is a constant, the address is not a proxy and answers no owner() or admin().
- Ruled out: the key already holding code: RATE_VERIFIER has no code and nonce 0 at the block, so it is an off-chain signing key presumed live.
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover, which forwards all gas, so the higher recovery price breaks nothing here.
- Ruled out: a signature checked later: the rate is checked in the same call that uses it, so it is not a rechecked signature.
- Last use: no transaction or internal call to this address was found from block 15,000,000 to the block. It has no pause or end, so it can still be used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
- 2026-12-28: corrected: only payments with a signed rate revert; the others pass, as the nofeed check shows (the census on #6088).
- 2026-12-28: `whose` is operator, not users: the router holds only fees, like its sibling d89f1538 (the census on #6115).
