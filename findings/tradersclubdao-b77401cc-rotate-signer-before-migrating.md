---
id: tradersclubdao-b77401cc-rotate-signer-before-migrating
format: 2
title: Whitelist minting stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and the owner can transfer ownership to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  name: TradersClubDAO
  code: verified
  code_url: https://etherscan.io/address/0xb77401ccff7b036b22d7781bfa618e8b2e023244#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf49b0a140bea03b74a85c1ec0fe3f9a6e7679972'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before the current owner's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  line: 2201
  has: return ECDSA.recover(hash, _signature) == owner();
  says: verify recovers the signature with ECDSA and compares it with the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  lines:
  - 2207
  - 2224
  has: if (!verify(_signature))
  says: whitelistMint mints one token only when verify accepts the signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  line: 1786
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - what
- id: rotate
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  lines:
  - 1470
  - 1473
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: transferOwnership lets the current owner replace the owner that verify checks
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  fn: owner()(address)
  is: '0xf49b0a140bea03b74a85c1ec0fe3f9a6e7679972'
  says: the stored owner that verify compares the recovered address with
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0xf49b0a140bea03b74a85c1ec0fe3f9a6e7679972'
  is: empty
  says: the owner's account has no code at this block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xf49b0a140bea03b74a85c1ec0fe3f9a6e7679972'
  is: 6
  says: the owner's account is live at this block
  for:
  - what
- id: start
  call: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  fn: mintWhitelistStartTime()(uint256)
  is: 1672123981
  says: the stored whitelist start time
  for:
  - what
- id: window
  call: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  fn: mintWhitelistEndTime()(uint256)
  is: 1673348400
  says: the stored whitelist end time
  for:
  - evidence-3
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block timestamp is after the stored whitelist end time
  for:
  - evidence-3
  - what
- id: modifier
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  lines:
  - 2153
  - 2158
  has: if (block.timestamp <= mintWhitelistStartTime || block.timestamp >= mintWhitelistEndTime)
  says: whitelistMint reverts unless the current time is inside the stored window
  for:
  - evidence-3
  - what
- id: reopen
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  lines:
  - 2288
  - 2299
  has: external onlyOwner
  says: setWhitelistMintPhase is onlyOwner and rewrites both whitelist times
  for:
  - evidence-3
  - what
- id: supply
  call: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  fn: totalSupply()(uint256)
  is: 172
  says: 172 tokens are minted at this block, so the contract is in use
  for:
  - notes
- id: maxsupply
  call: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  fn: maxSupply()(uint256)
  is: 5000
  says: the maximum supply is 5000
  for:
  - notes
- id: team
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  lines:
  - 2231
  - 2241
  has: onlyTeam
  says: teamMint is gated by teamAddress, not by a signature
  for:
  - notes
- id: setowner
  source: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  file: TradersClubDAO.sol
  lines:
  - 1479
  - 1482
  has: _owner = newOwner;
  says: transferOwnership writes the stored owner that verify checks
  for:
  - what
- id: no1271
  selector: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no1271legacy
  selector: '0xb77401ccff7b036b22d7781bfa618e8b2e023244'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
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
- who: r-b77401cc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): the whitelist mint checks an ECDSA signature
    recovered with ECDSA.recover and compared with the stored owner; no ERC-1271 path. At block 26,438,999 the whitelist
    window has ended (dormant, not closed: setWhitelistMintPhase can reopen it); owner 0xf49b...9972 is a code-less
    live account (nonce 6) that can replace the key with onlyOwner transferOwnership. Fix: replace the key before
    that account takes real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ECDSA and compares with owner(); transferOwnership is onlyOwner; whitelist window closed but setWhitelistMintPhase reopens it; no ERC-1271"
  claims: "2036a6f04aca86941c4d8d4f9d48133e27684327ac2c2781c379aa84969ff93f"
related: []
---

## What happens

Whitelist mints need an ECDSA signature that recovers to the contract owner. The whitelist window is closed at this block, but the owner can reopen it. If the owner's account takes real code, whitelist mints stop until ownership moves to a new key; an EIP-7702 delegation still works.

## Evidence

- [verify](https://etherscan.io/address/0xb77401ccff7b036b22d7781bfa618e8b2e023244#code) recovers the signature with ECDSA and compares it with owner(); whitelistMint mints only when it matches.
- The [owner](https://etherscan.io/address/0xf49b0a140bea03b74a85c1ec0fe3f9a6e7679972) at this block is an account with no code; transferOwnership, onlyOwner, replaces it.
- The [whitelist window](https://etherscan.io/address/0xb77401ccff7b036b22d7781bfa618e8b2e023244#code) ended at timestamp 1673348400, before this block; setWhitelistMintPhase, onlyOwner, can reset it.

## Reviewer notes

### Mechanism

verify (lines 2183-2202) hashes an EIP-712 message over msg.sender and returns ECDSA.recover(hash, _signature) == owner(); ECDSA.recover calls the ecrecover precompile (line 1786). whitelistMint (lines 2207-2225) calls verify and mints one token to msg.sender when it returns true. owner() is the Ownable stored owner; transferOwnership (lines 1470-1473, onlyOwner) replaces it. At block 26,438,999 the owner is 0xf49b0a140bea03b74a85c1ec0fe3f9a6e7679972, an account with no code and nonce 6. mintWhitelistActive (lines 2153-2158) reverts unless block.timestamp is inside the stored window; the window is 1672123981 to 1673348400 and the block timestamp is 1794969479, so whitelistMint is closed at the block, but setWhitelistMintPhase (lines 2288-2299, onlyOwner) can reset it. Under EIP-8151 ecrecover returns nothing once the recovered owner has real code, so verify fails until ownership moves.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: verify only compares ECDSA.recover with owner(), and the verified source has no isValidSignature.
- Ruled out: no other signed path: the only ECDSA.recover call is in verify, called only by whitelistMint; teamMint checks msg.sender against teamAddress (onlyTeam) and withdraw is onlyOwner.
- Ruled out: the signed path is dormant, not closed for good: the whitelist window has ended at this block, but setWhitelistMintPhase is onlyOwner and the owner is a live account with no code (nonce 6).
- Ruled out: the address is in use: totalSupply is 172 at the block; no proxy and no copies run this code.
- Ruled out: no fixed-gas recovery: the ECDSA library forwards all gas to ecrecover, so the fault is the signature check failing, not gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
