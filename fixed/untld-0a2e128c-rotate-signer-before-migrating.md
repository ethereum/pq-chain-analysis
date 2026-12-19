---
id: untld-0a2e128c-rotate-signer-before-migrating
format: 2
title: UNTLD mints stop if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves to real code, and it can transfer ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  name: UNTLD
  code: verified
  code_url: https://etherscan.io/address/0x0a2e128c8d9839c28a89341e68bce9e4454ecb08#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  file: contracts/UNTLD.sol
  lines:
  - 49
  - 50
  has: address actualSigner = ecrecover(messageHash, v, r, s);
  says: verify recovers the signer with ecrecover and requires it to equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  file: contracts/UNTLD.sol
  line: 61
  has: require(verify(msg.sender, uri, owner(), v, r, s), "Not the right signature");
  says: mint requires the signature to come from owner()
  for:
  - evidence-1
  - justification
  - what
- id: enabled
  call: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  fn: isPublicMintEnabled()(bool)
  is: 'true'
  says: public minting is enabled at the block
  for:
  - what
- id: price
  call: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  fn: price()(uint256)
  is: '20000000000000000'
  says: a mint costs 0.02 ETH at the block
  for:
  - what
- id: setters
  source: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  file: contracts/UNTLD.sol
  lines:
  - 90
  - 101
  has: function setIsPublicMintEnabled(bool _isPublicMintEnabled) public onlyOwner {
  says: the owner can switch minting on or off and set the price
  for:
  - what
- id: rotate
  source: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 69
  - 72
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  fn: owner()(address)
  is: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  says: the owner whose signature mint requires
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
  - justification
- id: crossmint
  source: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  file: contracts/UNTLD.sol
  lines:
  - 35
  - 41
  has: msg.sender == _crossmintAddress,
  says: crossmint, which mints without a signature, is open only to the Crossmint address
  for:
  - what
- id: cmaddr
  call: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  fn: _crossmintAddress()(address)
  is: '0xdab1a1854214684ace522439684a145e62505233'
  says: the Crossmint address set at the block
  for:
  - what
- id: withdraw
  source: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  file: contracts/UNTLD.sol
  lines:
  - 94
  - 97
  has: payable(msg.sender).transfer(balance);
  says: the owner withdraws the mint proceeds
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  is: '40000000000000000'
  says: the contract holds 0.04 ETH of mint proceeds
  for:
  - whose
- id: tx
  tx: '0xcb5a96f019772a191669f2d754ec475ffa35e366988b88a30fc8c5e06a26a3bd'
  to: '0x0a2e128c8d9839c28a89341e68bce9e4454ecb08'
  ok: true
  says: a buyer's signed mint succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a2e128c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17, liveness; owner with code can still transferOwnership, so the
    ETH is not locked.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (UNTLD.sol:61) requires ecrecover to equal owner(); owner is a codeless EOA, minting enabled at 0.02 ETH (live), transferOwnership (Ownable.sol:69) rotates the key"
  claims: "7f4364612d3b1c525eae52e203979887fe77c60c6f1c39c87d996eb984602447"
related: []
---

## What happens

Public minting is on: each mint costs 0.02 ETH and needs an ECDSA signature from the owner, who can change both settings. If the owner's account takes real code, these mints fail until ownership moves to a new key; Crossmint's address still mints without a signature.

## Evidence

- [mint](https://etherscan.io/address/0x0a2e128c8d9839c28a89341e68bce9e4454ecb08#code) recovers the signature with ecrecover and requires it to come from owner().
- [A buyer's signed mint](https://etherscan.io/tx/0xcb5a96f019772a191669f2d754ec475ffa35e366988b88a30fc8c5e06a26a3bd) succeeded on this contract.
- The [owner](https://etherscan.io/address/0xda73e638c1caef2a8e52574f0c7f6e5543e98673) has no code at the block and can hand ownership to a new address with transferOwnership.

## Reviewer notes

### Mechanism

mint (UNTLD.sol, lines 56-66) is gated by isAvailable (isPublicMintEnabled, true at the block) and requires msg.value == price (0.02 ETH). verify (lines 45-52) hashes abi.encode(to, uri) with the eth_sign prefix, calls ecrecover and requires the result to equal owner(). Under EIP-8151 ecrecover returns nothing once the owner's account has real code, so every signed mint reverts; an EIP-7702 delegation still recovers. Ownable.transferOwnership (lines 69-72, onlyOwner) sets a new owner, which is then the key mint checks. setIsPublicMintEnabled and setMintPrice (lines 90-101) are onlyOwner. crossmint (lines 68-74) mints to any address without a signature, but only from _crossmintAddress (0xdab1...5233, an account with no code at the block) and only while minting is enabled. withdraw (lines 94-97) sends the whole ETH balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: verify has none (lines 45-52); it compares the ecrecover result with owner() only.
- Ruled out: a break with nobody migrating: ecrecover is called by Solidity with all remaining gas, no fixed amount; the dossier lists no replays.
- Ruled out: locked ETH: withdraw sends the balance with a 2,300-gas transfer to the owner, but an owner that moved to real code can still call transferOwnership and let a new owner withdraw.
- Ruled out: tokens held: Etherscan's tokentx, tokennfttx and token1155tx lists for this address up to block 26,438,999 are empty (a lead only); the card makes no claim that it holds nothing else.
- Ruled out: a dormant path: minting is enabled, the price is set and the owner is an account with no code (nonce 48) at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
