---
id: valerian-f971b2d7-rotate-signer-before-migrating
format: 2
title: Valerian whitelist mint refuses passes if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  name: Valerian
  code: verified
  code_url: https://etherscan.io/address/0xf971b2d7a5b4901577577d968185df1c2e9fa277#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd677ce4623f8ca5a06814145a39e9f2b8329ccb9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner account to real code, if
  the whitelist mint reopens.
evidence_level: source
checks:
- id: recover
  source: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  file: contracts/Valerian.sol
  lines:
  - 146
  - 155
  has: ).recover(signature),
  says: wlMint recovers the pass with ECDSA and requires the result to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  source: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  file: contracts/Valerian.sol
  line: 147
  has: owner() ==
  says: the recovered address is compared with the contract owner
  for:
  - evidence-1
  - what
- id: zero
  source: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0)) {
  says: a zero result from ecrecover makes recover revert
  for:
  - what
- id: window
  source: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  file: contracts/Valerian.sol
  line: 139
  has: wlStartTime <= block.timestamp && block.timestamp < wlEndTime,
  says: wlMint is open only inside the whitelist window
  for:
  - what
- id: setwl
  source: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  file: contracts/Valerian.sol
  lines:
  - 57
  - 66
  has: wlEndTime = _wlEndTime;
  says: the owner can set a new whitelist window
  for:
  - action
  - evidence-2
  - what
- id: rotate
  source: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 62
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the owner role, and so the signing key, to another address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  fn: owner()(address)
  is: '0xd677ce4623f8ca5a06814145a39e9f2b8329ccb9'
  says: the owner that signs passes and can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xd677ce4623f8ca5a06814145a39e9f2b8329ccb9'
  is: empty
  says: the owner is an account without code, so it can sign and send today
  for:
  - what
- id: owner-nonce
  nonce: '0xd677ce4623f8ca5a06814145a39e9f2b8329ccb9'
  is: 68
  says: the owner account has sent 68 transactions
  for:
  - what
- id: wlstart
  call: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  fn: wlStartTime()(uint256)
  is: 1657454400
  says: the whitelist window opened at 2022-07-10 12:00 UTC
  for:
  - what
- id: wlend
  call: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  fn: wlEndTime()(uint256)
  is: 1657467000
  says: the whitelist window closed at 2022-07-10 15:30 UTC
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is 2026-11-18, after the window
  for:
  - what
- id: minted
  call: '0xf971b2d7a5b4901577577d968185df1c2e9fa277'
  fn: mintCounter()(uint256)
  is: 2
  says: 2 of the 7,500 sale tokens are minted, so the sale cap leaves room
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
- who: r-f971b2d7, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Valerian NFT: wlMint accepts a pass only when ECDSA recovers owner(), with no ERC-1271 path; transferOwnership
    replaces that key, so the owner hands over or rotates before its account takes real code: PQ-17, INFORMATIONAL,
    liveness. The whitelist window closed on 2022-07-10; the owner, a live account without code, can reopen it with
    setWLTime. The public mint needs no pass. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wlMint requires owner() == ECDSA.recover (Valerian.sol:146-155, no isValidSignature); the owner is a codeless key that can rotate it (Ownable.sol:62-65); the window is dormant and setWLTime can reopen it (57-66)"
  claims: "455924a60eb3a0c74e70c234533c7ae68258ea685fae116040b8782ea68cfd06"
related: []
---

## What happens

Valerian's whitelist mint accepts a buyer only with a pass the contract owner signed with ECDSA. If the owner's account takes real code, every pass is refused; an EIP-7702 delegation keeps working. The whitelist window closed on 2022-07-10; the owner can reopen it.

## Evidence

- [wlMint](https://etherscan.io/address/0xf971b2d7a5b4901577577d968185df1c2e9fa277#code) requires that the owner equals the address recovered from the buyer's pass.
- [setWLTime](https://etherscan.io/address/0xf971b2d7a5b4901577577d968185df1c2e9fa277#code) lets the owner set a new whitelist window; transferOwnership hands the owner role to another key.

## Reviewer notes

### Mechanism

wlMint (Valerian.sol, lines 131-162) checks the sale caps, the whitelist window (wlStartTime <= now < wlEndTime, line 139) and the price, then hashes the caller's address as an Ethereum signed message and requires owner() to equal the address OpenZeppelin ECDSA.recover returns for the given signature (lines 146-155). ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 173-176), so under EIP-8151 an owner account with real code makes every wlMint revert. The signer is the owner; transferOwnership (Ownable.sol lines 62-65) replaces it. At the block the owner is an account without code with nonce 68, wlStartTime is 1657454400 and wlEndTime 1657467000 (2022-07-10 12:00-15:30 UTC), and the block time is 1794969479 (2026-11-18), so the whitelist path is dormant; setWLTime (lines 57-66, onlyOwner) can open a new window. mintCounter is 2 of 7,500 and 3 of 9,999 tokens are minted, so the caps leave room. The public mint (lines 164-186) needs no signature and is open whenever the whitelist window has ended; the owner can also mint directly with mintTo, airdrop and presale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: wlMint compares the ECDSA result with owner() only (lines 146-155), and the verified source has no isValidSignature.
- Ruled out: a path closed for good: the owner is an account without code with nonce 68 and can reopen the window with setWLTime (lines 57-66); the sale caps are far from reached.
- Ruled out: something breaking with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded; no fixed gas amount is in the source.
- Ruled out: a rated finding for buyers: a pass is checked in the same call that uses it, so no other party holds a signature it acted on earlier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
