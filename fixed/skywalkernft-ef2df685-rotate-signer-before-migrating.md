---
id: skywalkernft-ef2df685-rotate-signer-before-migrating
format: 2
title: SkyWalker whitelist mint stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  name: SkyWalkerNFT
  code: verified
  code_url: https://etherscan.io/address/0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to the key that will sign whitelist passes before moving the owner account to real code.
evidence_level: source
checks:
- id: compare
  source: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  file: SkyWalkerNFT.sol
  line: 2143
  has: return recoveredAddress == owner();
  says: a pass is valid only when its recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  file: SkyWalkerNFT.sol
  line: 2142
  has: address recoveredAddress = inputHash.toEthSignedMessageHash().recover(signature);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
- id: wl-sig
  source: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  file: SkyWalkerNFT.sol
  line: 2085
  has: require(isValidSignature(msg.sender, signature), "Invalid signature");
  says: whiteListMint requires the owner's pass for the buyer
  for:
  - what
- id: wl-offchain-sig
  source: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  file: SkyWalkerNFT.sol
  line: 2069
  has: require(isValidSignature(receiver, signature), "Invalid signature");
  says: whiteListMintOffChain requires the same pass
  for:
  - what
- id: transfer
  source: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  file: SkyWalkerNFT.sol
  lines:
  - 511
  - 514
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing key, to another address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  fn: owner()(address)
  is: '0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
  says: the owner, whose key signs the passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
  is: 64
  says: the owner has sent 64 transactions
  for:
  - evidence-2
- id: ispublic
  call: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  fn: IsPublic()(bool)
  is: false
  says: the public sale is not on, so the whitelist functions are open
  for:
  - what
- id: batch
  call: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  fn: Batch()(uint256)
  is: 1
  says: the current whitelist batch is 1
  for:
  - what
- id: batchdata
  call: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  fn: BatchData(uint256)(uint32,uint16,uint16)
  args:
  - 1
  is:
  - 4000000
  - 1
  - 5
  says: batch 1 costs 4 USDT, 1 of its 5 tokens minted
  for:
  - what
- id: supply
  call: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  fn: totalSupply()(uint256)
  is: 1
  says: one token minted in all
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  is: 0
  says: the contract holds no USDT
  for:
  - notes
- id: payee
  source: '0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f'
  file: SkyWalkerNFT.sol
  line: 2087
  has: usdt.transferFrom(msg.sender, owner(), BatchData[batch].Price);
  says: whitelist payments go from the buyer to the owner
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
- who: r-ef2df685, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: SkyWalkerNFT whitelist passes must recover to owner(); the owner can transferOwnership.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "5a7f6f8ad0408b15e3d1155c4299dd32c9e1dbf5d5bda54a6f4123aee6f6786f"
related: []
---

## What happens

This NFT sale mints whitelist tokens only with a pass signed by the contract's owner, checked with ECDSA. The whitelist sale is open at the block: batch 1, 1 of its 5 tokens minted. If the owner's account takes real code, every pass fails; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xef2df685fefe8b565d20cd5c37fe2390c8bc7b8f#code) recovers the pass with ECDSA and accepts it only when it recovers owner().
- The [owner](https://etherscan.io/address/0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8), an account without code, can hand ownership over with transferOwnership.

## Reviewer notes

### Mechanism

whiteListMint (lines 2076-2091) requires the sale not to be public, the batch to be the current one, supply below 3,333 and the batch cap, a USDT balance, then isValidSignature(msg.sender, signature). isValidSignature (lines 2135-2144) hashes (addr, Batch), applies the eth_sign prefix, recovers with OpenZeppelin ECDSA and compares with owner(). whiteListMintOffChain (onlyOwner, line 2061) uses the same check for a receiver. The price in USDT is sent from the buyer straight to owner() (line 2087). transferOwnership (line 511, onlyOwner) replaces the owner, and with it the signing key and the payee.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature compares only the ECDSA recovery with owner() (lines 2142-2143).
- Ruled out: a direct path for the same whitelisted act: publicMintOffChain and publicMint need IsPublic true, which is false at the block; the owner could open a public sale with setIsPublic, but that is a different sale without a whitelist.
- Ruled out: a fault with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: funds locked: the contract holds 0 ETH and 0 USDT at the block, and whitelist payments go to the owner in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
