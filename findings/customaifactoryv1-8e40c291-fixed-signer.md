---
id: customaifactoryv1-8e40c291-fixed-signer
format: 2
title: Token launches stop if the factory's fixed price signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Creators send the launch with the signer's quote and cannot make that key vouch; the key is immutable.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  name: CustomAIFactoryV1
  code: verified
  code_url: https://etherscan.io/address/0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new factory with a new price signer before moving the signer's account to real code; this factory
  cannot replace it.
evidence_level: source
checks:
- id: recover
  source: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  file: src/custom-ai/CustomAIFactoryV1.sol
  line: 138
  has: if (ECDSA.recover(priceDigest(planHash, price), signature) != priceSigner) revert InvalidSignature();
  says: launch reverts unless the quote's ECDSA signer equals priceSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  file: src/custom-ai/CustomAIFactoryV1.sol
  line: 38
  has: address public immutable priceSigner;
  says: the price signer is an immutable, fixed in the deployed code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  file: src/custom-ai/CustomAIFactoryV1.sol
  line: 77
  has: priceSigner = signer;
  says: the constructor is where the price signer is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: creator
  source: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  file: src/custom-ai/CustomAIFactoryV1.sol
  line: 123
  has: bytes32 planHash = hashPlan(msg.sender, p);
  says: the plan the quote signs is the caller's, so the creator sends the launch
  for:
  - justification
  - what
  - whose
- id: pull
  source: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  file: src/custom-ai/CustomAIFactoryV1.sol
  line: 175
  has: X.pull(quote, msg.sender, address(this), p.initialBuyQuote);
  says: the creator pays the initial buy from its own quote tokens
  for:
  - whose
- id: readback
  source: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  file: src/custom-ai/CustomAIFactoryV1.sol
  lines:
  - 125
  - 127
  has: return r;
  says: a recorded launch returns its stored result without checking a signature
  for:
  - notes
- id: oz
  source: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 149
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, and an empty answer is rejected
  for:
  - what
- id: signer
  call: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  fn: priceSigner()(address)
  is: '0x1406e986f2cf99f8ab25cf73057ad0ab11d5d9c5'
  says: the price signer at the block
  for:
  - action
- id: signer-eoa
  code: '0x1406e986f2cf99f8ab25cf73057ad0ab11d5d9c5'
  is: empty
  says: the price signer's account has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x1406e986f2cf99f8ab25cf73057ad0ab11d5d9c5'
  is: 0
  says: the price signer's account has sent no transaction; it signs off chain
  for:
  - notes
- id: factory-nonce
  nonce: '0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad'
  is: 2
  says: the factory has created one contract, consistent with one launch
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8e40c291, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agreed with no objections; card kept as drafted'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: priceSigner is immutable (lines 38, 77) and checked at line 138 on a plan bound to msg.sender (123); creators submit its quotes, so third-party holds; signer EOA, no code"
  claims: "bc2c2ad9769f1588ed3cd75955adf39bd68529c96e142cb9f6f7366fcbf0bc46"
related: []
---

## What happens

This factory launches a creator's token only with a price quote signed by one key fixed at deployment. If that key's account takes real code, its quotes recover nothing in the creator's transaction and new launches stop; an EIP-7702 delegation keeps working.

## Evidence

- [launch](https://etherscan.io/address/0x8e40c2917bf43f6d93710f8dcc7a449bd76525ad#code) goes ahead only when the quote's ECDSA signer equals the immutable priceSigner, set in the constructor.

## Reviewer notes

### Mechanism

launch (CustomAIFactoryV1.sol, lines 118-170) hashes the creator's plan with msg.sender (line 123), checks the deadline and configuration, then requires ECDSA.recover of the EIP-712 price digest to equal priceSigner (line 138); otherwise it reverts. On a match it validates the quote's prices, deploys the token, hook and liquidity vault, and makes the creator's initial buy, pulling the quote token from msg.sender (line 175). priceSigner is an immutable (line 38) written only in the constructor (line 77); the contract is not a proxy and has no setter, so no function replaces the key. At the block priceSigner is 0x1406e986f2cf99f8ab25cf73057ad0ab11d5d9c5, an account without code that has sent no transaction (quotes are signed off chain). ECDSA.recover calls the ecrecover built-in with all available gas (ECDSA.sol line 148) and reverts on an empty answer, so an empty recovery never matches. A launch already recorded for a creator and salt returns its stored result without a signature (lines 125-127), so past launches are unaffected. Amended text: the creator sends the transaction and pays the initial buy; the signer's code does not run there to vouch, so the creator cannot make it count.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: line 138 compares only the ECDSA recovery with priceSigner.
- Ruled out: a way to replace the key: priceSigner is immutable (line 38), set only in the constructor (line 77), and the contract is not upgradeable.
- Ruled out: a key that is unset or already a contract: priceSigner is a non-zero account with no code at the block.
- Ruled out: a signature another party holds and the contract checks later: the quote is checked in the same call that uses it, so this is a migration notice.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover built-in, which forwards all available gas (ECDSA.sol line 148).
- Ruled out: a launch path without the signature: the only other branch of launch returns an already recorded launch and creates nothing (lines 125-127).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
