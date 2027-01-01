---
id: claimxfatoken-151298e4-fixed-signer
format: 2
title: "Buyers' XFA locks if this contract's fixed signer takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, buyers can't claim the XFA they paid for; nothing replaces the key or pays without it."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  name: ClaimXFAToken
  code: verified
  code_url: https://etherscan.io/address/0x151298e448e02ce363d659d8f30eadad57dc4df4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Pay every buyer the XFA still owed before the signer's account takes real code; no function replaces the signer."
evidence_level: source
checks:
- id: immutable
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  line: 10
  has: address immutable private signer;
  says: the signer is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  lines:
  - 18
  - 23
  has: signer = _signer;
  says: the constructor sets it once
  for:
  - justification
  - what
- id: claim
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  line: 25
  has: function claimTokens(bytes calldata _params, bytes calldata _messageLength, bytes calldata _signature) external
    {
  says: anyone submits a claim with its signature
  for:
  - evidence-2
  - justification
  - what
- id: compare
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  lines:
  - 28
  - 29
  has: require(_signer == signer, "BadSigner");
  says: the recovered signer must be the fixed key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  line: 134
  has: return ecrecover(messageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: listed
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  line: 26
  has: require(block.timestamp >= tokenListingDate, "TokenNoListedYet");
  says: claims open at the listing date; there is no other switch
  for:
  - what
- id: pay
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  lines:
  - 63
  - 64
  has: require(IERC20(token).transfer(_user, maxTokensAllowed));
  says: the tokens go to the user the claim names
  for:
  - what
  - whose
- id: owner-out
  source: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  file: contracts/distribution/ClaimXFAToken.sol
  lines:
  - 69
  - 74
  has: IERC20(_token).transfer(owner, tokenBalance);
  says: the owner can take out the whole balance of a token
  for:
  - action
  - evidence-3
  - what
- id: signer
  bytecode: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  has: '0x7f0000000000000000000000008b05c63b0ff955c92b6fdb95bd5739efce66d7a4'
  says: the signer in the runtime code
  for:
  - notes
- id: date
  bytecode: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  has: '0x7f000000000000000000000000000000000000000000000000000000006216bc70'
  says: 'the listing date in the runtime code: 1645657200, 23 February 2022'
  for:
  - what
- id: signercode
  code: '0x8b05c63b0ff955c92b6fdb95bd5739efce66d7a4'
  is: delegation
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: ownercode
  code: '0x1ef7f06bb20a8ebf23da0e8d6e5589c1e726eb18'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownerin
  bytecode: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  has: '0x7f0000000000000000000000001ef7f06bb20a8ebf23da0e8d6e5589c1e726eb18'
  says: the owner in the runtime code
  for:
  - notes
- id: held
  call: '0x1e29aeb6c45840354fae1c143ff9b92543c37e8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  is: 865070244527285757215000
  says: the contract holds about 865,070 XFA
  for:
  - what
  - whose
- id: symbol
  call: '0x1e29aeb6c45840354fae1c143ff9b92543c37e8c'
  fn: symbol()(string)
  is: XFA
  says: the token is XFA
  for:
  - what
- id: used
  tx: '0x60f5a61f90652adac775f3faf939809061c80acb5094b5243e660e999f8cbbe4'
  to: '0x151298e448e02ce363d659d8f30eadad57dc4df4'
  ok: true
  says: a claim of October 2023 went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-151298e4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ClaimXFAToken: claims of bought XFA need a signature of one immutable key, and claimants submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Claims are open; the owner
    can withdraw the tokens, so they do not lock. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: ClaimXFAToken: claims of bought XFA need a signature of one immutable key, and claimants submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-"
  claims: "1dd951ef63375c99597a53bf0f90fb9dbdb2b46cf2cdd5766ae7722132ace2cd"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer compared to ecrecover, claim pays the named user, 865,070 XFA held, claims open since 2022, owner can withdraw only to itself."
  claims: "50743f4dfa3762685c1f79e736f9f8c91ed5d799f56530e55b72dba50ee06828"
---

## What happens

Buyers get the XFA they paid for only on a claim signed by one key fixed at deployment. Claims are open, and about 865,000 XFA is held. If that key's account takes real code, claims fail for good and buyers can't make it vouch. The owner can take the tokens out, but only to itself.

## Evidence

- [claimTokens](https://etherscan.io/address/0x151298e448e02ce363d659d8f30eadad57dc4df4#code) reverts with BadSigner unless ECDSA recovers the fixed signer.
- [This claim](https://etherscan.io/tx/0x60f5a61f90652adac775f3faf939809061c80acb5094b5243e660e999f8cbbe4) of October 2023 paid a user on the signer's signature.
- [emegercyWithdraw](https://etherscan.io/address/0x151298e448e02ce363d659d8f30eadad57dc4df4#code) lets the owner take every token out with no signature.

## Reviewer notes

### Mechanism

claimTokens (lines 25-67) takes the encoded user and bought balance with a signature. _decodeSignature (116-135) calls ecrecover and the result must equal signer (29), an immutable set in the constructor (10, 20). The contract then pays the user the vested part not yet claimed (63-64). There is no setter, and the address is not a proxy. Anyone can submit a claim for the user it names, but whoever submits it, the claimant cannot make the signer's account vouch: third-party. Should the owner act, emegercyWithdraw (69-74) moves all tokens to it, so they are not locked.

State: open. The listing date is 23 February 2022, so the whole bought balance is vested, and nothing pauses claims. The signer, 0x8b05...d7a4, is named in the bytecode and holds an EIP-7702 delegation, not real code. The latest claim found is of October 2023 (a lead from XATU).

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): the balance signed for is what buyers bought; it leaves only on the signature or to the owner, and nothing can be updated.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 29).
- Ruled out: a setter or upgrade for the key: signer is immutable and the address is not a proxy.
- Ruled out: locked funds: the owner can withdraw any token; its account has no code.
- Ruled out: covered because the signer could submit a claim itself: the claim is open to anyone, and the claimants are the ones who lose.
- Ruled out: a signature relied on earlier and checked later (a rated issue): nothing here shows that a buyer paid on the strength of a claim signature; the purchase happened elsewhere.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
