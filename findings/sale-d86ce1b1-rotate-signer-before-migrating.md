---
id: sale-d86ce1b1-rotate-signer-before-migrating
format: 2
title: Cuties presale refuses signed-rate bids if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the rate signer moves to real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  name: Sale
  project: blockchain-cuties
  code: verified
  code_url: https://etherscan.io/address/0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the rate signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: title
  source: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  file: Sale.sol
  line: 216
  has: /// @title BlockchainCuties Presale
  says: the verified source names the contract BlockchainCuties Presale
  for:
  - project
  - what
- id: bidreq
  source: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  file: Sale.sol
  lines:
  - 533
  - 538
  has: require(isValidSignature(rate, expireAt, _v, _r, _s));
  says: a RATE_SIGN bid requires a valid signature over the rate
  for:
  - evidence-1
  - what
- id: compare
  source: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  file: Sale.sol
  line: 554
  has: return getSigner(rate, expireAt, _v, _r, _s) == signerAddress;
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  file: Sale.sol
  line: 560
  has: return ecrecover(msgHash, _v, _r, _s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  file: Sale.sol
  lines:
  - 548
  - 549
  has: function setSigner(address _newSigner) public onlyOwner {
  says: an owner replaces the signer with setSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: signerAddress()(address)
  is: '0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8'
  says: the stored signer at the block
  for:
  - notes
- id: signercode
  code: '0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: paused
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
- id: creation
  tx: '0xeb18273649c6c00b522034f1b71ab64b898dd472b37d0ec36dd031e4522427f3'
  ok: true
  says: the transaction from 0x45f2...8d67 that created the sale
  for:
  - evidence-2
- id: owner
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: isOwner(address)(bool)
  args:
  - '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: true
  says: the deployer holds the owner role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  min: 616
  says: the owner has sent 616 transactions
  for:
  - evidence-2
- id: lot0
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: isAvailable(uint32)(bool)
  args:
  - 0
  is: false
  says: lot 0 is not available at the block
  for:
  - notes
- id: lot2-expired
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: getLot(uint32)(uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - 850000
  - 1
  - 1585612800
  - 0
  says: lot 2 is a signed-rate lot that expired on 2020-03-31
  for:
  - what
- id: lot30-expired
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: getLot(uint32)(uint256,uint256,uint256,uint256)
  args:
  - 30
  is:
  - 35000
  - 1000000
  - 1564531200
  - 0
  says: lot 30 is a signed-rate lot that expired on 2019-07-31
  for:
  - what
- id: lot2-unavail
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: isAvailable(uint32)(bool)
  args:
  - 2
  is: false
  says: lot 2 is not available at the block
  for:
  - what
- id: lot10-unavail
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: isAvailable(uint32)(bool)
  args:
  - 10
  is: false
  says: lot 10 is not available at the block
  for:
  - notes
- id: lot30-unavail
  call: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  fn: isAvailable(uint32)(bool)
  args:
  - 30
  is: false
  says: lot 30 is not available at the block
  for:
  - what
- id: setlot
  source: '0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654'
  file: Sale.sol
  line: 274
  has: function setLot(uint32 lotId, uint128 price, uint128 count, uint32 expireTime, uint128 priceMul, uint128
    priceAdd, uint32 lotKind) external onlyOperator
  says: an operator or owner can set a lot's count, expiry and kind with setLot
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d86ce1b1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the sale is dormant (every lot read expired in 2019-2020, none available) and the card
    must say so, e.g. ''Its lots expired in 2020; an owner could open new ones.'' (the card was edited after this
    answer)'
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (open lot IDs not established): BlockchainCuties presale bids check
    the stored signerAddress; an owner can setSigner. Corrected after a refuter: the card now says its lots expired
    in 2019-2020 and an owner could open new ones. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "87ba8ea5bc45c3964b3648b808af9315fdf8e34d785d17aac87330f399fc2c9c"
related: []
---

## What happens

This BlockchainCuties presale sold lots at a rate a stored key signs with ECDSA; the lots read expired in 2019 and 2020, and an owner could open new ones. If the signer's account moves to real code, signed-rate bids fail until an owner calls setSigner; an EIP-7702 delegation still works.

## Evidence

- [bid](https://etherscan.io/address/0xd86ce1b1c1bbdbf6f4bfeb108e2fd8389501f654#code) recovers the signed rate with ecrecover and requires the stored signerAddress; setSigner, owner only, replaces it.
- The [deployer](https://etherscan.io/address/0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67), an account without code, still holds the owner role.

## Reviewer notes

### Mechanism

bid (lines 533-546) requires lotKind RATE_SIGN, then isValidSignature (line 554), which compares getSigner's ecrecover over keccak256(abi.encode(rate, expireAt)) (line 560) with the stored signerAddress, then requires expireAt >= now and payment of rate * price, and calls _bid, which is whenNotPaused and requires isAvailable (leftCount > 0 and expireTime >= now). setSigner (lines 548-550) is onlyOwner; owners are a mapping set in the constructor and by addOwner. At the block: signerAddress is 0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8, an account without code with nonce 16,851; paused is false; the deployer 0x45f2...8d67 holds the owner role, has no code and nonce 616.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares the ecrecover result with signerAddress (lines 552-561).
- Ruled out: a pause closing the path: paused() is false at the block.
- Ruled out: the signed path is not the only way to buy: bidNative takes lots of kind NATIVE without a signature, and bidWithPlugin is open to operators (line 446); a RATE_SIGN lot still needs the signer.
- Ruled out: an unset signer: signerAddress is set and has no code at the block.

### Questions

- Is any lot open at the block? Lots 0 to 15, 30, 100 and 1000 are not available; lots 2 to 15 expired on 2020-03-31 and lot 30 on 2019-07-31. The full list of lot ids needs the contract's LotChange logs.
- Who holds the signer key 0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8? The source calls hashArguments a function 'used also in backend', which suggests the team's backend, but no check names its holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
