---
id: shroomies-7c2cc26f-rotate-signer-before-migrating
format: 2
title: Shroomies whitelist mints stop if the owner account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  name: Shroomies
  code: verified
  code_url: https://etherscan.io/address/0x262021e23d2dbe623953df8b8d06695c8f6b2bb2#code
  proxy_of: '0x262021e23d2dbe623953df8b8d06695c8f6b2bb2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa4446ab63221cd3e3bd22a90d577f68a9a316941'
value:
  usd: 144
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Move ownership to a new key with transferOwnership, and sign whitelist passes with it, before the owner
  account takes real code.
evidence_level: source
checks:
- id: checksig
  source: '0x262021e23d2dbe623953df8b8d06695c8f6b2bb2'
  file: Shroomies.sol
  lines:
  - 1071
  - 1077
  has: ) == owner();
  says: _checkSig rejects a used hash and requires the ECDSA-recovered signer to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: wl1
  source: '0x262021e23d2dbe623953df8b8d06695c8f6b2bb2'
  file: Shroomies.sol
  lines:
  - 1043
  - 1049
  has: require(_checkSig(hash, sig), "invalid or used sig/hash!");
  says: the paid whitelist mint requires an owner-signed pass
  for:
  - what
- id: wl2
  source: '0x262021e23d2dbe623953df8b8d06695c8f6b2bb2'
  file: Shroomies.sol
  lines:
  - 1058
  - 1064
  has: function wl2Mint(bytes calldata sig, uint256 amount, uint nonce) external {
  says: the free whitelist mint also requires an owner-signed pass
  for:
  - what
- id: padreq
  source: '0x262021e23d2dbe623953df8b8d06695c8f6b2bb2'
  file: Shroomies.sol
  line: 1050
  has: PAD.balanceOf(msg.sender)
  says: whitelist minters must hold PAD tokens
  for:
  - what
- id: transfer
  source: '0x262021e23d2dbe623953df8b8d06695c8f6b2bb2'
  file: Shroomies.sol
  lines:
  - 161
  - 164
  has: function transferOwnership(address newOwner) external virtual onlyOwner {
  says: the owner can set a new owner, which becomes the pass signer
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x262021e23d2dbe623953df8b8d06695c8f6b2bb2'
  file: Shroomies.sol
  lines:
  - 1127
  - 1131
  has: function withdraw() onlyOwner external {
  says: the ETH the contract holds is mint proceeds that the owner withdraws
  for:
  - whose
- id: owner
  call: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  fn: owner()(address)
  is: '0xa4446ab63221cd3e3bd22a90d577f68a9a316941'
  says: the owner, whose signature the whitelist mints check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xa4446ab63221cd3e3bd22a90d577f68a9a316941'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xa4446ab63221cd3e3bd22a90d577f68a9a316941'
  is: 2
  says: the owner key has sent transactions, so it is live
  for:
  - evidence-2
- id: wl1on
  call: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  fn: wl1Enabled()(bool)
  is: true
  says: the paid whitelist mint is open at the block
  for:
  - what
- id: wl2on
  call: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  fn: wl2Enabled()(bool)
  is: true
  says: the free whitelist mint is open at the block
  for:
  - what
- id: pubon
  call: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  fn: mintingEnabled()(bool)
  is: true
  says: the public mint is open at the block
  for:
  - notes
- id: minted
  storage: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  slot: '0x1'
  is: '0x00000000000000000000000000000000000000000000000000000000000004b9'
  says: 'idTracker: 1,209 tokens minted'
  for:
  - what
- id: cap
  call: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  fn: maxTotalSupply()(uint256)
  is: '7777'
  says: the supply cap is 7,777, not reached
  for:
  - what
- id: pad
  call: '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  fn: getContractAddrs()(address,address)
  is:
  - '0x3311371d64a285cafec845b1f50cd6e6437fb412'
  - '0xd7ac080800566d42ab9789a99b7ed0dd5ecbe594'
  says: the PAD token whose holders may mint on the whitelist
  for:
  - what
- id: padname
  call: '0xd7ac080800566d42ab9789a99b7ed0dd5ecbe594'
  fn: name()(string)
  is: Psychonaut Ape Division
  says: the PAD token is Psychonaut Ape Division
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c2cc26fd62c72d839dc050e3e6f414774e7465b'
  is: '80000000000000000'
  says: the proxy holds 0.08 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7c2cc26f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Shroomies proxy running the removed implementation 0x262021e2 (verified): both whitelist mints (one
    paid, one free) accept a pass only if it recovers to owner(), no ERC-1271; open. The owner (0xa4446ab6, no code,
    nonce 2, also proxy admin) can rotate with transferOwnership. 0.08 ETH mint proceeds (operator). PQ-17, INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Shroomies proxy running the removed implementation 0x262021e2 (verified): both whitelist mints (one paid, one free) accept a pass only if it recovers to owner(), no ERC-1271; open. The owner (0xa44..."
  claims: "f44a030ca7061aff459f69476fb8114575f30d3921d0765d217b20e499b267d5"
related: []
---

## What happens

Shroomies sells NFTs to Psychonaut Ape Division holders through two whitelist mints, both open, each needing a pass the owner signs with ECDSA. If the owner account takes real code, no pass verifies; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSig](https://etherscan.io/address/0x262021e23d2dbe623953df8b8d06695c8f6b2bb2#code) accepts a whitelist pass only if its ECDSA signature recovers to owner().
- [transferOwnership](https://etherscan.io/address/0x262021e23d2dbe623953df8b8d06695c8f6b2bb2#code) lets the owner, an account without code, hand the role to another key.

## Reviewer notes

### Mechanism

The proxy delegates to the Shroomies implementation. wl1Mint (paid, lines 1043-1055) and wl2Mint (free, lines 1058-1069) build a hash of a tag, msg.sender, amount and nonce, and call _checkSig (lines 1071-1077), which rejects a used hash and requires ECDSA.recover of the eth-signed hash to equal owner(). Both also require the minter to hold at least as many Psychonaut Ape Division tokens (PAD, read through getContractAddrs) as it has minted. owner() is the stored Ownable owner; transferOwnership (lines 161-164) lets the current owner set a new one. At block 26,438,999 the owner and proxy admin are the same account without code (nonce 2), wl1Enabled, wl2Enabled and mintingEnabled are all true, and 1,209 of a 7,777 cap are minted, so both signed paths are open; the owner can shut or reopen each with toggleW1Mint, toggleW2Mint or toggleAll (lines 1141-1153). The public mint (lines 1033-1040) needs no signature and stays open at the public price.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: _checkSig has none (lines 1071-1077).
- Ruled out: a closed path: wl1Enabled, wl2Enabled and mintingEnabled are true and the cap (7,777) is not reached (1,209 minted, storage slot 1) at the block.
- Ruled out: a direct path for the same act: the public mint needs no signature but charges the public price (0.08 ETH against 0.04 ETH for wl1, wl2 is free), so whitelist minters lose their terms, not all minting. mintingEnabled is true at the block.
- Ruled out: a rated finding for passes already handed out: a minter holding a pass has not acted on it yet, and the owner can already shut both whitelist mints with toggleW1Mint, toggleW2Mint or toggleAll without migrating.
- Ruled out: a gas amount fixed in the code on the recovery: ECDSA.recover calls the precompile with all gas; withdraw (lines 1127-1132) forwards 3,000 gas to the owner, which is a value transfer, not a recovery, and the proxy admin (the same account) can upgrade the code.
- Ruled out: other copies: the dossier lists none; the implementation 0x262021e23d2dbe623953df8b8d06695c8f6b2bb2 has no owner() answer of its own (removed row), and this proxy is the copy in use.
- Ruled out: project: the source's @author line names a developer (Roi Di Segni of thecoredevs), not shown to be the team that runs this contract, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
