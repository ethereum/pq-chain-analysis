---
id: summoningv5-da4a41aa-rotate-signer-before-migrating
format: 2
title: Bezogi summoning stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can authorise a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  name: SummoningV5
  code: verified
  code_url: https://etherscan.io/address/0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344#code
  proxy_of: '0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb0234705bb76f19e44e923d68da13e97ed1ed9b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Authorise a new signer key with updateSignerStatus before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344'
  file: contracts/summoning/mainnetSummoningv4.sol
  lines:
  - 196
  - 197
  has: address msgSigner = recover(prefixedHash, signature_);
  says: bezogiSummon recovers the signer of the prefixed summon hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344'
  file: contracts/summoning/mainnetSummoningv4.sol
  line: 199
  has: require(authorizedSigners[msgSigner], "Invalid Signer");
  says: the recovered address must be an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344'
  file: contracts/summoning/mainnetSummoningv4.sol
  lines:
  - 184
  - 190
  has: msg.sender, mblkUsdVal, nonce
  says: the signed hash covers the sender and the MBLK price
  for:
  - what
- id: rotate
  source: '0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344'
  file: contracts/summoning/mainnetSummoningv4.sol
  lines:
  - 257
  - 259
  has: function updateSignerStatus(address signer, bool status) external onlyOwner
  says: the owner can authorise or remove any signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  fn: owner()(address)
  is: '0x67de4f4e27324a32793034d38a824d43125249fb'
  says: the owner that can rotate the signer
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x67de4f4e27324a32793034d38a824d43125249fb'
  is: 25
  says: the owner is an account that has sent 25 transactions
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x67de4f4e27324a32793034d38a824d43125249fb'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: padmin
  call: '0xb0234705bb76f19e44e923d68da13e97ed1ed9b2'
  fn: owner()(address)
  is: '0x67de4f4e27324a32793034d38a824d43125249fb'
  says: the same account owns the ProxyAdmin that can upgrade the proxy
  for:
  - notes
- id: paused
  call: '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: bpause
  call: '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  fn: bezogiSummonPause()(bool)
  is: false
  says: Bezogi summoning is not paused
  for:
  - what
- id: signer
  call: '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  fn: isSigner(address)(bool)
  args:
  - '0x859bce2cbe6e073dd8bb529133cab77a41d5248d'
  is: true
  says: the key recovered from the real summon is authorised at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x859bce2cbe6e073dd8bb529133cab77a41d5248d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: tx
  tx: '0x50a5de101d1b147ac9b5a0165964f8d2b1f18e7c2c143827f02801323e959963'
  to: '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  ok: true
  says: a real bezogiSummon to the proxy succeeded
  for:
  - evidence-2
- id: no1271
  selector: '0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 entry
  for:
  - notes
- id: nfts
  call: '0x760b5f770caf79f4b2682be70c9602400fb85fee'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  is: 24
  says: the proxy holds 24 Bezogi NFTs
  for:
  - notes
- id: mblk
  call: '0xf47245e9a3ba3dca8b004e34afc1290b1d435a52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda4a41aa0782ee899815652ef8a179a943f9623f'
  is: '395986709914860107254000'
  says: the proxy holds 395,986.7 MBLK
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
- who: r-da4a41aa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SummoningV5 EIP-1967 proxy (added for removed implementation 0x3d3ea1f4): bezogiSummon accepts
    only a 65-byte ECDSA signature from an authorised signer (no ERC-1271 path); the live owner adds keys with updateSignerStatus
    and owns the ProxyAdmin. Live. originBlockSummon is a different act; claimSummon returns escrowed NFTs unsigned,
    so nothing is locked. Re-rated LOW to INFORMATIONAL (migration notice). The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: bezogiSummon ECDSA vs authorised signer, open, owner updateSignerStatus, escrow claimable. PQ-17 INFORMATIONAL fits."
  claims: "b083cffa8004fb2f8f9bdb14e47b33ad80b2e418389b54e28440e32b905837cd"
related: []
---

## What happens

A Bezogi summon needs a signature over the summon and its MBLK price, recovered with ECDSA and accepted only from an authorised signer. Summoning is open at the block. If that signer's account takes real code, summons fail until the owner authorises a new key; an EIP-7702 delegation keeps working.

## Evidence

- [bezogiSummon](https://etherscan.io/address/0x3d3ea1f4f5ad69ddc548c39c2bc025f7f81eb344#code) recovers the signature with ECDSA and requires an authorised signer; the owner sets signers with updateSignerStatus.
- A [real summon](https://etherscan.io/tx/0x50a5de101d1b147ac9b5a0165964f8d2b1f18e7c2c143827f02801323e959963) was signed by a key that is still authorised.

## Reviewer notes

### Mechanism

Proxy 0xda4a…623f delegates to SummoningV5 at 0x3d3e…b344. bezogiSummon (lines 165-235) builds summonId from the two NFT ids, generations, summon counts, sender, mblkUsdVal and nonce, applies the eth-signed-message prefix, recovers with OpenZeppelin ECDSA (lines 196-197, 281-283) and requires authorizedSigners[recovered] (line 199). Payment types 1-3 revert in code; type 4 takes MBLK at the signed price (lines 225-228), then the two NFTs are escrowed. updateSignerStatus (lines 257-259, onlyOwner) sets any key on or off; it emits no event. Guards read at the block: paused() false, bezogiSummonPause false, MblkIdo.currentStage 3, Bezogi isAdmin(proxy) true. originBlockSummon and claimSummon take no signature; claimSummon returns escrowed NFTs without a signature, so nothing locks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature(bytes32,bytes) selector and bezogiSummon calls only ECDSA recover (line 197, 281-283).
- Ruled out: a dead owner: owner 0x67de…49fb has no code and nonce 25 at the block (24 at block 19,787,446), and also owns the ProxyAdmin, so it can rotate the signer or upgrade.
- Ruled out: a closed path: both pauses are off and payment type 4 is accepted at the block.
- Ruled out: an unused address: the proxy is initialized and holds 24 Bezogi NFTs and 395,986.7 MBLK; a real bezogiSummon succeeded at block 19,787,446.
- Ruled out: a full signer list: authorizedSigners is private and updateSignerStatus emits no event, so other authorised keys may exist; 0x859b…248d, recovered from the real summon, is one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
