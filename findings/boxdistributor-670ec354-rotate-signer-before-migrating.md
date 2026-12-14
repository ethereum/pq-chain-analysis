---
id: boxdistributor-670ec354-rotate-signer-before-migrating
format: 2
title: Box sale owner must hand over its signing key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves to real code, and transferOwnership can replace its key without
  a signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  name: BoxDistributor
  code: verified
  code_url: https://etherscan.io/address/0x670ec3544786843b9b207cc274968e2b58489ff1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56f679d2a4eca3439e8a76eba22259aaea4789ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a key that stays an ordinary account with transferOwnership before moving the owner account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  file: contracts/BoxDistributor.sol
  line: 101
  has: address signer = ecrecover(ethSignedMessageHash, v, r, s);
  says: openBox recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  file: contracts/BoxDistributor.sol
  line: 102
  has: require(signer == owner, "Invalid signature");
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  file: contracts/BoxDistributor.sol
  lines:
  - 106
  - 110
  has: usdt.safeTransferFrom(msg.sender, address(this), total);
  says: after the signature check the caller's USDT is pulled in and paid to each recipient
  for:
  - evidence-1
  - what
- id: nonzero
  source: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  file: contracts/BoxDistributor.sol
  line: 27
  has: require(newOwner != address(0), "New owner cannot be zero address");
  says: the owner can never be set to zero, so a zero recovery never matches
  for:
  - what
- id: rotate
  source: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  file: contracts/BoxDistributor.sol
  lines:
  - 26
  - 30
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: transferOwnership replaces the owner, which is the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  file: contracts/BoxDistributor.sol
  line: 22
  has: require(msg.sender == owner, "Only owner can call this function");
  says: onlyOwner checks the caller, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  fn: owner()(address)
  is: '0x56f679d2a4eca3439e8a76eba22259aaea4789ed'
  says: the owner, whose signature openBox requires
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x56f679d2a4eca3439e8a76eba22259aaea4789ed'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: price
  call: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  fn: price()(uint256)
  is: '26000000'
  says: a box costs 26 USDT (6 decimals)
  for:
  - what
- id: usdt
  call: '0x670ec3544786843b9b207cc274968e2b58489ff1'
  fn: usdt()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the payment token is USDT
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x670ec3544786843b9b207cc274968e2b58489ff1'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x670ec3544786843b9b207cc274968e2b58489ff1'
  is: '0'
  says: the contract holds no USDT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-670ec354, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoxDistributor 0x670ec354: openBox recovers an ECDSA signature with ecrecover (line 101) and
    requires it to equal owner (line 102) before it pulls 26 USDT (price 26000000) from the caller and pays the
    signed recipients. Owner is 0x56f679d2, an account with no code at block 26438999. It cannot be set to zero
    (lines 16, 27), so under EIP-8151 a zero recovery never matches and no box opens. transferOwnership (onlyOwner,
    checks msg.sender) replaces the signing key. openBox has no pause, so it is live at the block. Holds no ETH
    and no USDT; payments pass through. No ERC-1271 path. The owner cannot do the same act directly. Recovery uses
    all remaining gas. Rated INFORMATIONAL migration notice, PQ-17 rotate-signer-before-migrating. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live openBox requires the replaceable owner's ECDSA signature; pinned checks confirm owner code, price and balances, and no duplicate is listed."
  claims: "3c3dc163de8f5d3870cebf600a2ed9a2af61a41a717e4ab9961be62728abecfc"
related: []
---

## What happens

BoxDistributor lets a user pay 26 USDT to open a box, paid out to recipients the owner approves with an ECDSA signature. If the owner's account moves to real code, no box opens until ownership moves; an EIP-7702 delegation keeps working.

## Evidence

- [openBox](https://etherscan.io/address/0x670ec3544786843b9b207cc274968e2b58489ff1#code) recovers the signature with ecrecover and requires the result to equal owner before it moves any USDT.
- [transferOwnership](https://etherscan.io/address/0x670ec3544786843b9b207cc274968e2b58489ff1#code) lets the owner, an account without code at the block, hand the signing role to a new key.

## Reviewer notes

### Mechanism

openBox (BoxDistributor.sol, lines 75-115) requires the amounts to add up to price (26,000,000, 26 USDT at the block) and the caller to have opened fewer than nine boxes. It hashes the caller, the box number, the recipients and the amounts, recovers the signature with ecrecover (line 101) and requires the result to equal owner (line 102). It then pulls the total in USDT from the caller and pays each recipient. Under EIP-8151 a recovery for an owner whose account has real code returns zero; owner can never be zero (lines 16 and 27), so the check fails with "Invalid signature" and no box opens. openBox has no pause or other switch, so the path is open at the block. transferOwnership (lines 26-30) is onlyOwner, which compares msg.sender with owner (line 22), so the owner can install a new signing key before or after moving its account. The owner 0x56f679d2a4eca3439e8a76eba22259aaea4789ed has no code at the block. The contract holds no ETH and no USDT; payments pass straight through to the recipients.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: openBox has none (lines 91-104).
- Ruled out: the same act by the owner directly: openBox charges and counts the caller (lines 82, 106 and 112), so the owner cannot open a box for a user without a signature.
- Ruled out: a failure with nobody migrating: ecrecover is called through Solidity with all remaining gas, no fixed gas amount (line 101).
- Ruled out: copies of this code: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
