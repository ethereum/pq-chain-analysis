---
id: toadkens-8cba172c-fixed-signer
format: 2
title: Toadkens presale stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  name: Toadkens
  code: verified
  code_url: https://etherscan.io/address/0x8cba172c65a94892726450ff67b2027e6c352e2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x85b1e628bede3e2e15d2defa2a5b2900c468258c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Sell through the public mint (toggleSale) instead of the presale if the presale signer's account ever takes
  real code.
evidence_level: source
checks:
- id: fixed
  source: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  file: Toadkens.sol
  line: 1382
  has: return (_recover(hash, signature) == 0x8f20d89bEe77ea2AbBaF46b5DEF3Ef109ab9d358);
  says: the recovered address must equal a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  file: Toadkens.sol
  line: 100
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
- id: mint-presale
  source: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  file: Toadkens.sol
  lines:
  - 1418
  - 1420
  has: require(_verify(_hash(msg.sender), signature),
  says: a buyer's presale mint needs a signature over the buyer's address
  for:
  - what
  - whose
- id: toggle-presale
  source: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  file: Toadkens.sol
  lines:
  - 1508
  - 1510
  has: presaleActive = !presaleActive;
  says: the owner can turn the presale on
  for:
  - what
- id: toggle-sale
  source: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  file: Toadkens.sol
  lines:
  - 1512
  - 1514
  has: saleActive = !saleActive;
  says: the owner can open the public mint, which needs no signature
  for:
  - action
  - justification
  - what
- id: presale-off
  call: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - justification
  - what
- id: supply
  call: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - justification
  - what
- id: signer-empty
  code: '0x8f20d89bee77ea2abbaf46b5def3ef109ab9d358'
  is: empty
  says: the fixed signer has no code today
  for:
  - what
- id: owner-live
  nonce: '0x85b1e628bede3e2e15d2defa2a5b2900c468258c'
  min: 131
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: who-sends
  source: '0x8cba172c65a94892726450ff67b2027e6c352e2c'
  file: 'Toadkens.sol'
  line: 1420
  has: 'require(_verify(_hash(msg.sender), signature), "This hash''s signature is invalid.");'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-8cba172c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Toadkens (verified NFT): the presale mint accepts only signatures from one signer fixed in the
    code (no code, nonce 0), no ERC-1271. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice). Never used:
    presale and sale off, nothing minted; the owner (live, nonce 131) can turn either on. The public mint is another
    phase, so a different act (#591): it is named in the action, not as a reason the card does not apply. Refuter
    agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify compares the ecrecover result with a constant (Toadkens.sol:1382) for mintPresale (:1418); presale off, supply 0, signer no code on node"
  claims: "8bd8216f354b85d87c0656d86607a23c58dfad3b895bad5deb6b8666c6acf1d0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "a5cc20645437042e19b7060466a5e6607b012982a7a56197bb2cd773bbee2e64"
related: []
---

## What happens

Toadkens lets listed buyers mint in a presale with an ECDSA signature from one address fixed in the code. If that address takes real code, presale signatures stop counting. The presale is off and no token is minted; the owner can open it or the public mint. Minters can't make the key vouch.

## Evidence

- [_verify](https://etherscan.io/address/0x8cba172c65a94892726450ff67b2027e6c352e2c#code) compares the recovered address with a constant; no function changes it.

## Reviewer notes

### Mechanism

mintPresale (lines 1418-1432) requires _verify(keccak256(msg.sender), signature). _verify (lines 1381-1383) recovers the signer with OpenZeppelin ECDSA (ecrecover, line 100) and compares it with the constant 0x8f20d89bEe77ea2AbBaF46b5DEF3Ef109ab9d358; the contract is not a proxy, so only a new deployment changes it. At block 26,438,999 presaleActive is false, totalSupply is 0, the signer has no code and nonce 0, and the owner is an EOA with nonce 131 that can call togglePresale or toggleSale (public mint at the same price, no signature). Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify has none (lines 1381-1383).
- Ruled out: path closed for good: the owner is a live EOA (nonce 131) and can turn the presale on with togglePresale.
- Ruled out: a rated issue: no fixed gas amount is given to the recovery, and no other party holds a signature checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
