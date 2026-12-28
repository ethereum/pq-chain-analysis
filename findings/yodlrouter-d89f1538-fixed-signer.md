---
id: yodlrouter-d89f1538-fixed-signer
format: 2
title: Yodl router's fixed rate signer must keep a plain account to keep rates valid
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose a payment at an outside rate and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd89f15383385a492a86005af4accd9486312a3f3'
  name: YodlRouter
  code: verified
  code_url: https://etherscan.io/address/0xd89f15383385a492a86005af4accd9486312a3f3#code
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
action: Deploy a router with a replaceable rate verifier before the rate signer's account moves to real code.
evidence_level: source
checks:
- id: constant
  source: '0xd89f15383385a492a86005af4accd9486312a3f3'
  file: src/AbstractYodlRouter.sol
  line: 18
  has: address public constant RATE_VERIFIER = 0xc71f6e1e4665d319610afA526BE529202cA13bB7;
  says: the rate signer is a constant in the code, so no function can replace it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd89f15383385a492a86005af4accd9486312a3f3'
  file: src/AbstractYodlRouter.sol
  line: 253
  has: return ECDSA.recover(ethSignedMessageHash, priceFeed.signature) == RATE_VERIFIER;
  says: the rate signature is recovered with ECDSA and must match RATE_VERIFIER
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd89f15383385a492a86005af4accd9486312a3f3'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: external
  source: '0xd89f15383385a492a86005af4accd9486312a3f3'
  file: src/AbstractYodlRouter.sol
  lines:
  - 133
  - 136
  has: if (!verifyRateSignature(priceFeeds[0])) {
  says: an external price feed reverts the conversion unless the rate signature verifies
  for:
  - what
- id: transfer-gate
  source: '0xd89f15383385a492a86005af4accd9486312a3f3'
  file: src/routers/YodlTransferRouter.sol
  lines:
  - 82
  - 86
  has: exchangeRate(params.priceFeeds, params.amount)
  says: a payment converts its amount through exchangeRate when a price feed is given
  for:
  - what
- id: verifier-call
  call: '0xd89f15383385a492a86005af4accd9486312a3f3'
  fn: RATE_VERIFIER()(address)
  args: []
  is: '0xc71f6e1e4665d319610afA526BE529202cA13bB7'
  says: the deployed router checks rates against this signer
  for:
  - what
- id: verifier-code
  code: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: empty
  says: the rate signer has no code at the block, so its signatures still verify
  for:
  - justification
- id: verifier-nonce
  nonce: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: 0
  says: the rate signer has never sent a transaction
  for:
  - notes
- id: not-proxy
  code: '0xd89f15383385a492a86005af4accd9486312a3f3'
  is: contract
  says: the router is a contract of its own (the scaffold found no proxy slots and no upgrade function)
  for:
  - action
- id: sweep
  source: '0xd89f15383385a492a86005af4accd9486312a3f3'
  file: src/AbstractYodlRouter.sol
  lines:
  - 198
  - 206
  has: TransferHelper.safeTransfer(token, yodlFeeTreasury, IERC20(token).balanceOf(address(this)));
  says: whatever the router holds is fees or slippage sent to Yodl's fee treasury
  for:
  - whose
- id: "who-sends"
  source: "0xd89f15383385a492a86005af4accd9486312a3f3"
  file: "src/routers/YodlTransferRouter.sol"
  line: 94
  has: "IERC20(params.token).allowance(msg.sender, address(this)) >= outAmountGross, \"insufficient allowance\""
  says: "yodlWithToken acts for its sender: payers send it with the signature"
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
- who: r-d89f1538, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Settled as before, after the refuter agreed; re-submitted for the rule that a team name carries
    a check: project dropped: no check names the team'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: signed-rate claim settled by source: verifyRateSignature compares plain ecrecover output with constant RATE_VERIFIER (no setter, no ERC-1271); PQ-17 fits a fixed operator key"
  claims: "e3dbc9a9de7518a1a2bd20acd99e7a0b90d9fc554924633ab5611a18b28bf70b"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only payments at an external-feed rate fail; Chainlink and unconverted payments need no signature; sweep sends any balance to the fee treasury; constant signer, so third-party."
  claims: "a59b1dff0b6231a4f149b9e24987a4c346a14f0ea7ab7508aca8c13fb93abb01"
related: []
---

## What happens

Yodl's router converts payment amounts with a signed exchange rate when a payer picks an external price feed. The rate must be signed with ECDSA by one signer fixed in the code, with no setter. If that signer's account takes real code, these payments fail. Payers cannot make it vouch.

## Evidence

- [verifyRateSignature](https://etherscan.io/address/0xd89f15383385a492a86005af4accd9486312a3f3#code) recovers the rate signature with ECDSA and compares it with the constant RATE_VERIFIER.

## Reviewer notes

### Mechanism

yodlWithToken (YodlTransferRouter.sol line 82), yodlWithCurve and yodlWithUniswap call exchangeRate only when a price feed is given. exchangeRate (AbstractYodlRouter.sol lines 133-136) calls verifyRateSignature when the first feed has type EXTERNAL_FEED (2) and reverts on failure. verifyRateSignature (lines 245-254) hashes currency, amount and deadline with the eth_sign prefix, rejects a past deadline, and compares ECDSA.recover (OpenZeppelin, a plain ecrecover, line 142 of ECDSA.sol) with the constant RATE_VERIFIER (line 18). The contract is not a proxy and has no setter for the constant. Chainlink feeds (type 1) and payments without conversion do not touch the signature. Amended text: payers need the key's signature and lose a payment at an outside rate when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a rate signer with code: the source has no isValidSignature call; verifyRateSignature is the only check of the rate signature.
- Ruled out: an upgrade or setter: RATE_VERIFIER is a Solidity constant, and the address is not a proxy (no DELEGATECALL, EIP-1967 slots empty).
- Ruled out: a rate signer that already has code: the address has no code and nonce 0 at the block.
- Ruled out: a rated issue: a signed rate is used in the same transaction it is submitted in, so no party holds a signature it already acted on; nothing is locked, since sweep sends any balance to the fee treasury without a signature.
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover call, which forwards all gas.
- Last use: one call since block 15,000,000, at block 20,711,381. It has no pause or end, so it can still be used.
- Who holds the key 0xc71f…3bb7 is not read, and the finding doesn't rest on it: a payer sends the payment and needs its signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
