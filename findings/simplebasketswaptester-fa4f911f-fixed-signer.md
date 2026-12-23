---
id: simplebasketswaptester-fa4f911f-fixed-signer
format: 2
title: Basket swaps stop for users if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Swaps need the signer's signature; once its account has real code, users' swaps revert and nothing
  can replace the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  name: SimpleBasketSwapTester
  code: verified
  code_url: https://etherscan.io/address/0xfa4f911f4536478eb52533e4be1aaba40aa96da3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account as an EOA or an EIP-7702 delegation; replacing the fixed signer needs a new deployment.
evidence_level: source
checks:
- id: immutable
  source: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  file: SimpleBasketSwapTester.sol
  line: 328
  has: address public immutable authorizedSigner;
  says: 'the signer is an immutable: no function can change it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  file: SimpleBasketSwapTester.sol
  line: 370
  has: authorizedSigner = _signer;
  says: the constructor sets the signer at deployment
  for:
  - action
- id: recover
  source: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  file: SimpleBasketSwapTester.sol
  lines:
  - 425
  - 433
  has: require(digest.recover(signature) == authorizedSigner, "Invalid signature");
  says: testSwapTyped recovers the quote's signer with ECDSA and requires the immutable authorizedSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  file: SimpleBasketSwapTester.sol
  lines:
  - 150
  - 152
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: the recovery calls the ecrecover precompile and treats a zero answer as an invalid signature
  for:
  - justification
  - what
- id: revert
  source: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  file: SimpleBasketSwapTester.sol
  line: 175
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts the call
  for:
  - justification
  - what
- id: caller
  source: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  file: SimpleBasketSwapTester.sol
  line: 439
  has: require(msg.sender == input.user, "Caller must be the signed user");
  says: only the user named in the signed quote can submit it
  for:
  - evidence-2
  - justification
  - what
- id: swap
  source: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  file: SimpleBasketSwapTester.sol
  lines:
  - 506
  - 513
  has: IUniswapV2Router(router).swapExactETHForTokensSupportingFeeOnTransferTokens
  says: a passing quote swaps the caller's ETH for tokens through the router
  for:
  - what
- id: signer
  call: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  fn: authorizedSigner()(address)
  is: '0xEfe8368250aAb7Edc9ABA636e33da7D1bdE93cd4'
  says: the signer the contract trusts at the block
  for:
  - evidence-3
- id: signercode
  code: '0xefe8368250aab7edc9aba636e33da7d1bde93cd4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-3
- id: swaps
  call: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  fn: getCurrentNonce(address)(uint256)
  args:
  - '0xEfe8368250aAb7Edc9ABA636e33da7D1bdE93cd4'
  is: 5
  says: the signer has completed 5 swaps as the signed user
  for:
  - evidence-3
- id: no1271
  selector: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks the signer's account through ERC-1271
  for:
  - what
- id: noproxy
  storage: '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa4f911f4536478eb52533e4be1aaba40aa96da3'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa4f911f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: SimpleBasketSwapTester 0xfa4f911f (verified, not a proxy): testSwapTyped builds the EIP-712
    quote digest, recovers with ECDSA and requires the immutable authorizedSigner, and requires msg.sender == input.user,
    then swaps the caller''s ETH through the router. PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed:
    third-party: users who submit the signer''s quotes cannot make the fixed signer vouch and lose the swap; the
    signer itself has completed 5 swaps as the signed user and could vouch in its own swap, but that does not cover
    users submitting its quotes. The signer 0xEfe83682... has no code; no ERC-1271 selector; no proxy; contract
    holds 0 ETH. Refuter agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable authorizedSigner, ECDSA recovery reverts on an empty result, callers are the signed user, no ERC-1271 path, and no other card covers it."
  claims: "18e813b3c611010f09ecffe3c5c3d815646b3753e234b719205a19b7b20b82bf"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable authorizedSigner, ECDSA recovery reverts on an empty result, callers are the signed user, no ERC-1271 path, and no other card covers it."
  claims: "18e813b3c611010f09ecffe3c5c3d815646b3753e234b719205a19b7b20b82bf"
related: []
---

## What happens

Swaps here need a quote signed by the immutable authorizedSigner, and the caller must be the user it names. Once that account has real code, ECDSA recovery returns nothing, so users who submit its quotes cannot make it vouch and their swaps revert.

## Evidence

- [The verified source](https://etherscan.io/address/0xfa4f911f4536478eb52533e4be1aaba40aa96da3#code) recovers each quote with ECDSA and requires the immutable authorizedSigner.
- [testSwapTyped](https://etherscan.io/address/0xfa4f911f4536478eb52533e4be1aaba40aa96da3#code) requires the caller to be the user the signed quote names, so users submit the signer's quotes.
- The [signer](https://etherscan.io/address/0xEfe8368250aAb7Edc9ABA636e33da7D1bdE93cd4) has no code at the block and has completed 5 swaps as the signed user.

## Reviewer notes

### Mechanism

testSwapTyped (SimpleBasketSwapTester.sol line 433) calls _verifyAndConsume (lines 425-431). It builds the EIP-712 digest of BSKTInput, which includes input.user and input.nonce (lines 397-423), calls OpenZeppelin ECDSA.recover (line 427; library lines 93-98), which calls ecrecover (line 150) and maps a zero answer to InvalidSignature (lines 151-152); _throwError then reverts ECDSAInvalidSignature (line 175). The recovered address must equal authorizedSigner, an immutable set only in the constructor (lines 328, 370); no function writes it and the contract is not a proxy (EIP-1967 slot zero). After the check, testSwapTyped requires msg.sender == input.user (line 439), then swaps msg.value through the Uniswap V2 router to msg.sender (lines 506-513). Under the amended EIP-8151, ecrecover returns empty for an account with real code unless that account's own code vouched earlier in the transaction. This contract never calls the signer's code (no ERC-1271 selector), and a user who sends the swap cannot run the signer's code first, so a user's swap reverts. The signer itself has completed 5 swaps as the signed user (userNonces(authorizedSigner) = 5) and could vouch in its own swap, but users submitting its quotes cannot make it vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the contract calls only ECDSA.recover and ecrecover, and the isValidSignature selector is absent.
- Ruled out: a setter or upgrade for authorizedSigner: it is immutable (line 328), assigned only in the constructor (line 370), and the EIP-1967 implementation slot is zero.
- Ruled out: the signer already having code: 0xEfe8368250aAb7Edc9ABA636e33da7D1bdE93cd4 is an empty account at the block.
- Ruled out: a fixed gas amount on the recovery: the library calls ecrecover directly with all remaining gas (line 150); no gas cap appears in the source.
- Ruled out: the signer sending a user's swap: testSwapTyped requires msg.sender == input.user (line 439); the signer can send only its own swap, where its wallet could vouch (it has completed 5 such swaps), while a user submitting the signer's quote cannot make it vouch.
- Ruled out: the interim no-vouch reading: the contract holds no ETH at the block (balance 0), the signer loses no funds or rights of its own in it, and the user who submits a quote loses the swap; this is the users-submit-the-fixed-key case (unfixed: third-party) under the PQ-17 rulings of 2026-12-19 (#3442, #3437).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
