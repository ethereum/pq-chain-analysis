---
id: boxdistributor-c1be51dc-rotate-signer-before-migrating
format: 2
title: Box openings stop if the owner's signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code; the owner can hand its role to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  name: BoxDistributor
  code: verified
  code_url: https://etherscan.io/address/0xc1be51dc3872f33d8ad2847adeadef1061dd480b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56f679d2a4eca3439e8a76eba22259aaea4789ed'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that stays an ECDSA account before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 99
  has: address signer = ecrecover(ethSignedMessageHash, v, r, s);
  says: openBox recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 100
  has: require(signer == owner, "Invalid signature");
  says: the recovered address must equal the owner, else openBox reverts with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 90
  has: abi.encode(msg.sender, currentBox + 1, recipients, amounts)
  says: the signed message names the caller, the next box number, the recipients and the amounts
  for:
  - what
- id: maxbox
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  lines:
  - 38
  - 81
  has: uint8 public constant MAX_BOX = 9;
  says: each caller can open at most 9 boxes
  for:
  - what
- id: total
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 87
  has: require(total == price, "Total must match the price");
  says: the amounts must add up to the price
  for:
  - what
- id: pull
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 104
  has: usdt.safeTransferFrom(msg.sender, address(this), total);
  says: the caller pays the total in USDT
  for:
  - what
  - whose
- id: pay
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 107
  has: usdt.safeTransfer(recipients[i], amounts[i]);
  says: each recipient is paid its amount
  for:
  - what
  - whose
- id: rotate
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  lines:
  - 26
  - 30
  has: owner = newOwner;
  says: transferOwnership replaces the owner, the only key openBox accepts
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 22
  has: require(msg.sender == owner, "Only owner can call this function");
  says: owner-only functions check the caller is the owner
  for:
  - action
  - evidence-1
  - justification
- id: nonzero
  source: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  file: contracts/BoxDistributor.sol
  line: 27
  has: require(newOwner != address(0), "New owner cannot be zero address");
  says: the owner can never be set to zero, so a zero recovery never matches
  for:
  - what
- id: owner
  call: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  fn: owner()(address)
  is: '0x56f679d2a4eca3439e8a76eba22259aaea4789ed'
  says: the owner, and so the signing key, at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x56f679d2a4eca3439e8a76eba22259aaea4789ed'
  is: empty
  says: the owner has no code at the block, so its signatures count today
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x56f679d2a4eca3439e8a76eba22259aaea4789ed'
  is: 4
  says: the owner has sent 4 transactions
  for:
  - action
  - justification
- id: pricecall
  call: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  fn: price()(uint256)
  is: '26000000'
  says: the price per box is 26,000,000 base units
  for:
  - what
- id: usdtcall
  call: '0xc1be51dc3872f33d8ad2847adeadef1061dd480b'
  fn: usdt()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token paid is USDT
  for:
  - what
- id: decimals
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint256)
  is: '6'
  says: USDT has 6 decimals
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
- who: r-c1be51dc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoxDistributor: openBox accepts a box only if ecrecover returns the owner 0x56f6 (no code, nonce
    4); a zero recovery never matches, so openings revert ''Invalid signature'' once the owner''s account takes
    code. Live: no pause, 26 USDT per box. The owner can rotate with transferOwnership. It holds 0 ETH and 0 USDT.
    LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed after a test call. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: BoxDistributor.sol:99-100 requires the owner's ECDSA signature; transferOwnership rotates it. Pinned reads and guards support a live PQ-17 path, with no equivalent bypass or duplicate."
  claims: "d6c96095442380e6bd825c62e702a5a0cec63ba35e0824b3e480d172f90829f1"
related: []
---

## What happens

BoxDistributor lets each user open up to 9 boxes, paying 26 USDT per box to recipients that the owner approves by ECDSA signature. The path is open at this block. If the owner's account takes real code, every opening reverts with Invalid signature; an EIP-7702 delegation keeps working.

## Evidence

- [openBox](https://etherscan.io/address/0xc1be51dc3872f33d8ad2847adeadef1061dd480b#code) accepts a box only if ecrecover returns the owner; transferOwnership hands that role to another key.

## Reviewer notes

### Mechanism

openBox (BoxDistributor.sol 73-113) requires equal-length recipients and amounts, fewer than 9 boxes opened by the caller (line 81) and amounts summing to price (line 87; price reads 26,000,000, 26 USDT at 6 decimals; setPrice, owner only, changes it). It hashes the caller, the next box number, recipients and amounts with the eth-signed prefix, refuses a used hash, recovers the signer with the ecrecover precompile (line 99) and requires it to equal owner (line 100), else it reverts with Invalid signature. It then pulls the total in USDT (the immutable usdt, read as 0xdac17f...1ec7) from the caller and pays each recipient. The owner can never be zero (lines 16 and 27), so a zero recovery from an account with real code always fails the match. The owner 0x56f679...89ed has no code and has sent 4 transactions; transferOwnership (lines 26-30, owner only) moves the signing role, together with setPrice and withdrawStuckUSDT, to a new key. There is no pause flag, so the signed path is live at the block for any user holding an owner signature and a USDT approval.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: openBox has none, only ecrecover compared with owner (lines 99-100).
- Ruled out: a direct path: openBox is the only function that opens a box (boxesOpened is written only at line 110), and it always needs the owner's signature; the owner has no function to open a box for a user.
- Ruled out: path closed: no pause or window guards openBox; price is 26,000,000 and settable by the owner, the owner is set, has no code and has sent 4 transactions, so the path is live.
- Ruled out: breaks by itself: Solidity's ecrecover forwards all gas; there is no fixed gas amount.
- Ruled out: lost for good after migrating: onlyOwner checks msg.sender (line 22), so an owner account with real code can still call transferOwnership directly and install a new signing key.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
