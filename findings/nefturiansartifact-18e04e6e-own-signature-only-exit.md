---
id: nefturiansartifact-18e04e6e-own-signature-only-exit
format: 2
title: Nefturians egg holders who take real code cannot claim artifacts
status: confirmed
severity: INFORMATIONAL
justification: Egg claims need the holder's own signature; a SIGNER_ROLE holder sends them, so a holder with real
  code cannot vouch.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  name: NefturiansArtifact
  code: verified
  code_url: https://etherscan.io/address/0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell egg holders to claim or move their eggs to a fresh account before moving to real code, after adding
  artifact types so claims work.
evidence_level: source
checks:
- id: gate
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  line: 277
  has: require(nefturians.hasRole(SIGNER_ROLE, msg.sender), "AC0");
  says: only a SIGNER_ROLE holder on the parent Nefturians contract can send claimArtifact
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  line: 278
  has: address caller = ECDSALibrary.recover(abi.encodePacked(userSeed), signature);
  says: claimArtifact recovers the signer of the user seed with ECDSALibrary
  for:
  - evidence-1
  - justification
  - what
- id: own-eggs
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  lines:
  - 279
  - 281
  has: require(balanceOf(caller, 0) >= quantity, "NA00");
  says: the recovered address's egg balance must cover the quantity and those eggs are burned
  for:
  - evidence-1
  - what
  - whose
- id: burn
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  line: 281
  has: _burn(caller, 0, quantity);
  says: the burned eggs belong to the recovered address
  for:
  - evidence-1
  - what
- id: reward
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  lines:
  - 282
  - 285
  has: distributeReward(caller, number);
  says: each burned egg mints an artifact to the recovered address
  for:
  - evidence-1
  - what
- id: no-reward
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  line: 315
  has: require(countByRarity[rarity] > 0, "NA02");
  says: the reward mint reverts while no artifact type exists
  for:
  - notes
- id: stake
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  lines:
  - 232
  - 234
  has: stakes[msg.sender] += msg.value;
  says: stakes are the sender's own ETH credited by stake()
  for:
  - action
  - whose
- id: unstake
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  lines:
  - 239
  - 244
  has: payable(msg.sender).transfer(staked);
  says: unstake returns the sender's stake directly, without a signature
  for:
  - notes
- id: add-item
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  lines:
  - 161
  - 173
  has: require(nefturians.hasRole(MINTER_ROLE, msg.sender), "Missing role");
  says: a parent MINTER_ROLE holder can add artifact types with addRareItem
  for:
  - action
- id: use
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  lines:
  - 329
  - 333
  has: _burn(msg.sender, tokenId, quantity);
  says: useArtifact burns the caller's own tokens and mints nothing
  for:
  - notes
- id: mint-sig
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: contracts/NefturiansArtifact.sol
  lines:
  - 195
  - 202
  has: require(nefturians.hasRole(SIGNER_ROLE, ECDSALibrary.recover(abi.encodePacked(msg.sender, nonce, tokenId,
    quantity), signature)), "N6");
  says: mintWithSignature trusts a parent SIGNER_ROLE key, a separate signer-key issue
  for:
  - notes
- id: ecrecover
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: libraries/ECDSALibrary.sol
  line: 184
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, which forwards all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: invalid
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: libraries/ECDSALibrary.sol
  line: 185
  has: if (signer == address(0)) {
  says: an empty recovery becomes the invalid-signature error
  for:
  - evidence-2
  - what
- id: throw
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: libraries/ECDSALibrary.sol
  line: 28
  has: 'revert("ECDSA: invalid signature");'
  says: an empty recovery reverts the call
  for:
  - evidence-2
  - what
- id: lib-recover
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: libraries/ECDSALibrary.sol
  lines:
  - 114
  - 117
  has: return recover(hash, signature);
  says: recover(bytes,bytes) hashes the seed with EIP-191 and calls recover
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  lines:
  - 117
  - 129
  has: from == _msgSender() || isApprovedForAll(from, _msgSender()),
  says: an egg holder can transfer its ERC-1155 tokens to another account
  for:
  - action
- id: mint-zero
  source: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  line: 266
  has: 'require(to != address(0), "ERC1155: mint to the zero address");'
  says: ERC-1155 tokens are never minted to the zero address
  for:
  - whose
- id: parent
  storage: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  slot: 12
  is: '0x0000000000000000000000006ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71'
  says: storage slot 12 holds the parent Nefturians contract
  for:
  - evidence-3
  - what
- id: parent-name
  call: '0x6ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71'
  fn: name()(string)
  is: Nefturians
  says: the parent contract names itself Nefturians
  for:
  - evidence-3
  - what
- id: parent-owner
  call: '0x6ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71'
  fn: owner()(address)
  is: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  says: the parent Nefturians contract's owner is the Safe 0x9ba5
  for:
  - admin
  - evidence-3
- id: role-signer
  call: '0x6ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  is: true
  says: the parent's owner Safe holds SIGNER_ROLE
  for:
  - admin
  - evidence-3
- id: role-minter
  call: '0x6ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  is: true
  says: the parent's owner Safe holds MINTER_ROLE
  for:
  - action
  - admin
  - evidence-3
- id: role-admin
  call: '0x6ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  is: true
  says: the parent's owner Safe holds DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: safe-threshold
  call: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs two signatures
  for:
  - admin
  - evidence-3
- id: safe-owners
  call: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  fn: getOwners()(address[])
  is:
  - '0xbc828be5a7bcb3ed39e37e2fd2d8e58225b01956'
  - '0xe819e9da5925dab8ec31d7517bfb2e1358d22a80'
  - '0x7e0944fca2d30e80e88db0e38c7a3b32f6fc99f1'
  - '0x84c0bb90b546fa2f77918550f3c07311daadfb55'
  says: the Safe has four owners
  for:
  - admin
  - evidence-3
- id: safe-nonce
  call: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  fn: nonce()(uint256)
  is: 64
  says: the Safe has executed 64 transactions
  for:
  - notes
- id: safe-code
  code: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  is: contract
  says: the Safe is a contract
  for:
  - admin
- id: no-proxy
  storage: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the artifact is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - upgradeable
- id: rarity0
  storage: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  slot: '0xec8156718a8372b1db44bb411437d0870f3e3790d4a08526d024ce1b0b668f6b'
  is: 0
  says: countByRarity[0] is zero at the block
  for:
  - action
  - evidence-3
  - what
- id: rarity1
  storage: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  slot: '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a36'
  is: 0
  says: countByRarity[1] is zero at the block
  for:
  - evidence-3
  - what
- id: rarity2
  storage: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  slot: '0x6cde3cea4b3a3fb2488b2808bae7556f4a405e50f65e1794383bc026131b13c3'
  is: 0
  says: countByRarity[2] is zero at the block
  for:
  - evidence-3
  - what
- id: rarity3
  storage: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  slot: '0xc575c31fea594a6eb97c8e9d3f9caee4c16218c6ef37e923234c0fe9014a61e7'
  is: 0
  says: countByRarity[3] is zero at the block
  for:
  - evidence-3
  - what
- id: general-count
  storage: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  slot: 7
  is: 1
  says: generalCount is 1, so no artifact type has been added
  for:
  - action
  - evidence-3
  - what
- id: no-stake
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  is: '0'
  says: the artifact holds no ETH at the block
  for:
  - evidence-3
  - what
- id: eggs-supply
  call: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: '1027'
  says: 1027 egg tokens exist at the block
  for:
  - evidence-3
  - whose
- id: eggs-held
  call: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  - 0
  is: '0'
  says: the artifact itself holds none of the eggs
  for:
  - whose
- id: claim-gate
  call: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: claimArtifact(uint256,bytes4,bytes4,bytes)
  args:
  - 1
  - '0x11223344'
  - '0x55667788'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000034143300000000000000000000000000000000000000000000000000000000000'
  says: a caller without SIGNER_ROLE reverts AC0
  for:
  - notes
- id: claim-safe
  call: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: claimArtifact(uint256,bytes4,bytes4,bytes)
  args:
  - 1
  - '0x11223344'
  - '0x55667788'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  reverts_with: NA00
  says: the Safe passes the role gate and recovery, then fails at the recovered address's egg balance
  for:
  - notes
- id: claim-dormant
  call: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: claimArtifact(uint256,bytes4,bytes4,bytes)
  args:
  - 1
  - '0x11223344'
  - '0x55667788'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x9ba52109eda0b6afb60f0c98265a7457d1b47763'
  override:
    '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98':
      stateDiff:
        '0x172341db92df8ff3f36b7677b4dd45cda58bd608ff92b5a65296b4190bda9841': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb2384e99f6e59f67d5e3edc13fe717cf939eecb0980959109bfefb3538584b89': '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  reverts_with: NA02
  says: with an egg and stake supplied, the claim reaches the reward mint and reverts NA02
  for:
  - action
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches; an EIP-7702
    delegation still works
  for:
  - justification
  - what
- id: artifact-owner
  call: '0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98'
  fn: owner()(address)
  is: '0x84723e16a5762bdfd393bac63a37d882dc06d922'
  says: the artifact's own owner is the EOA 0x8472, which holds no parent role
  for:
  - admin
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18e04e6e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: NefturiansArtifact 0x18e04e6e (verified, not a proxy): claimArtifact (NefturiansArtifact.sol
    271-288) requires a parent SIGNER_ROLE holder (277), recovers the holder from the seed with ECDSALibrary.recover/ecrecover
    (278, 184), requires balanceOf(caller,0) >= quantity (279) and stakes[caller] >= tx.gasprice (280), burns the
    holder''s eggs and mints an artifact. No ERC-1271 path. PQ-16 migration notice, INFORMATIONAL, impact liveness,
    unfixed: no-vouch: the holder whose signature is required loses and a SIGNER_ROLE holder sends the claim, so
    the holder cannot send it or vouch. Dormant at the block: generalCount 1, countByRarity 0, holds 0 ETH; the
    parent owner Safe 0x9ba5... holds MINTER_ROLE and SIGNER_ROLE and stake() is public, so the path can reopen.
    Refuter agreed with no objection; reader reworded two reviewer-note phrases (stake() is public) after the answer.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SIGNER_ROLE-sent claimArtifact recovers ECDSA holder with no ERC-1271 path; path dormant but reopenable; no other card."
  claims: "edb1d577b505343f495e834be4d9ddbc30c02472faff414020cd08750bed58ad"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SIGNER_ROLE-sent claimArtifact recovers ECDSA holder with no ERC-1271 path; path dormant but reopenable; no other card."
  claims: "edb1d577b505343f495e834be4d9ddbc30c02472faff414020cd08750bed58ad"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A signer-role holder sends the call and gets back one gas unit's price only, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "2fcd933e221e83b27d1e24ed65f3f3b8e51e865aa01f6d02d89c37af1149325c"
related: []
---

## What happens

claimArtifact turns a holder's eggs into artifacts on their own ECDSA signature; a parent SIGNER_ROLE holder sends it. Real code at the holder breaks the recovery; nothing calls its account first, so it cannot vouch (an EIP-7702 delegation still works). Dormant: no artifact types exist, no ETH held.

## Evidence

- [claimArtifact](https://etherscan.io/address/0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98#code) lets only a parent SIGNER_ROLE holder send it, recovers the holder's own signature over the seed, and burns that address's eggs for a reward.
- [ECDSALibrary](https://etherscan.io/address/0x18e04e6e3f741eb678afcbaf37a4c95f7e574e98#code) recovers with the ecrecover builtin and reverts when it returns nothing; the code has no ERC-1271 path.
- [Nefturians](https://etherscan.io/address/0x6ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71#code), the parent contract, is owned by a 2-of-4 Safe holding SIGNER_ROLE and MINTER_ROLE; 1027 eggs exist, no artifact types do, and it holds no ETH.

## Reviewer notes

### Mechanism

NefturiansArtifact is an ERC-1155 whose parent is the Nefturians contract 0x6ff7b79ddd9e490bc0bbce64a1dc37e37a6e2d71 (slot 12). claimArtifact (NefturiansArtifact.sol 271-288) requires nefturians.hasRole(SIGNER_ROLE, msg.sender) (277), recovers caller = ECDSALibrary.recover(abi.encodePacked(userSeed), signature) (278), requires balanceOf(caller, 0) >= quantity (279) and stakes[caller] >= tx.gasprice (280), burns the recovered address's eggs (281) and mints an artifact to it via distributeReward (282-285). ECDSALibrary.recover (ECDSALibrary.sol 114-117, 161-190) calls ecrecover (184) and reverts 'ECDSA: invalid signature' when it returns nothing (185-187, 28); no ERC-1271 path exists. Only a holder of the signer role can send claimArtifact. It is sent back tx.gasprice, the price of one unit of gas, which pays for nothing, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. At the block it holds 0 ETH, so all stakes (only stake() 232-234 credits them) are 0; generalCount is 1 and countByRarity[0..3] are 0 (addRareItem 161-173 is the only writer), so distributeReward reverts NA02; 1027 eggs exist and it holds none. The parent's owner is the 2-of-4 Safe 0x9Ba52109EdA0B6aFB60f0c98265a7457d1b47763 (nonce 64), holding DEFAULT_ADMIN_ROLE, MINTER_ROLE and SIGNER_ROLE, so it can call addRareItem and stake() is public, reopening the path; the artifact's own owner() is an EOA without parent roles.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: no isValidSignature selector in the runtime code; only ECDSALibrary.recover (278, 184).
- Ruled out: A direct path: claimArtifact reverts AC0 for a non-SIGNER_ROLE caller; useArtifact burns eggs without minting (329-333); safeTransferFrom only moves them.
- Ruled out: A stored signer key: claimArtifact uses the recovered address as the holder; mintWithSignature (195-202) checks a SIGNER_ROLE key on the parent, a separate issue.
- Ruled out: Covered by the amended text: the holder loses, a SIGNER_ROLE holder sends the claim, and nothing calls the holder's account before the recovery - unfixed no-vouch.
- Ruled out: The path closed for good: dormant at the block, but the parent owner Safe holds MINTER_ROLE and SIGNER_ROLE and can call addRareItem; stake() is public.
- Ruled out: Funds locked: eggs are transferable (ERC1155.sol 117-129) and unstake() returns a stake directly (239-244) - liveness; the check is in the same call that uses it.
- Ruled out: Upgradeable: EIP-1967 slots 0, no upgrade selector; the DELEGATECALLs go to the linked ECDSALibrary 0x4fbaf8986aa4cd331adf4cbbc01f4c105cc46aaa.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: a signer-role holder sends the call and gets back one gas unit's price only, so it stays no-vouch.
