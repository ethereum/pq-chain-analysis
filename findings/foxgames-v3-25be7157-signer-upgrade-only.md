---
id: foxgames-v3-25be7157-signer-upgrade-only
format: 2
title: FoxGames stakers' tokens lock if the game's signer takes real code
status: confirmed
severity: HIGH
justification: "If the signer's account takes real code, stakers' tokens stay locked unless the live admin upgrades the game."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  name: FoxGames_v3
  code: verified
  code_url: https://etherscan.io/address/0xce13fb959146e53ea1d1d54edd6fe995b7410578#code
  proxy_of: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  copies: 2
  family: d6a8d20aea98b560eb769eb4cdccd45e
  upgradeable: 'yes'
  admin: '0x4ecb02d0c0a40bb0d2688618765a0913626338fb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Upgrade the game to a new signing key before the signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: proxy-slot
  storage: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ce13fb959146e53ea1d1d54edd6fe995b7410578'
  says: the EIP-1967 implementation slot names FoxGames_v3 at 0xce13fb959146e53ea1d1d54edd6fe995b7410578
  for:
  - evidence-3
- id: proxy-code
  code: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  is: contract
  bytes: 2141
  says: the address holds 2,141 bytes of proxy code, not an EIP-7702 delegation
  for:
  - notes
- id: signer-slot
  storage: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  slot: '0xcd'
  is: '0x000000000000000000000000e05dec2128847b0b994d083f4abb26d1f849f671'
  says: slot 205 holds the stored signer 0xe05dec2128847b0b994d083f4abb26d1f849f671
  for:
  - action
  - evidence-2
  - what
- id: signer-read
  call: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  fn: isValidClaimSignature(address,uint16[],bool,uint32[],uint256[],bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - - 7
  - false
  - - 123
  - - 456
  - '0x3e5be74942f52ca4329d6cf53da2cfd20fdbd677c6978b33629a2258ff9cc39a75e60ea998d47013a9815170211419634d461ec616c4abd6a4baa792888a579b1c'
  is: true
  override:
    '0x25be71572ddf57ff57de4744f27a83d15f083303':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000cd': '0x0000000000000000000000000139f13a24af5d2cd538f9005d99d8719a6da074'
  says: with slot 205 set to a test key, the claim check accepts that key's signature over the claim
  for:
  - evidence-2
  - justification
- id: signer-reject
  call: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  fn: isValidClaimSignature(address,uint16[],bool,uint32[],uint256[],bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - - 7
  - false
  - - 123
  - - 456
  - '0x3e5be74942f52ca4329d6cf53da2cfd20fdbd677c6978b33629a2258ff9cc39a75e60ea998d47013a9815170211419634d461ec616c4abd6a4baa792888a579b1c'
  is: false
  says: against the storage at the block the same signature is refused, so the stored signer is another key
  for:
  - notes
- id: decl
  source: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  file: contracts/FoxGames_v3.sol
  line: 106
  has: address private signVerifier;
  says: the trusted signer is one private variable of this contract, with no getter or setter
  for:
  - evidence-2
  - what
- id: recover
  source: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  file: contracts/FoxGames_v3.sol
  line: 258
  has: return ECDSAUpgradeable.recover(message, sig) == signVerifier;
  says: the claim signature must recover with ECDSA to the stored signer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the check goes to the ecrecover precompile, and a recovery that returns nothing is an error
  for:
  - what
- id: recover-error
  source: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is reported as an invalid signature, which recover turns into a revert
  for:
  - notes
- id: claim-gate
  source: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  file: contracts/FoxGames_v3.sol
  line: 437
  has: require(isValidClaimSignature(msg.sender, tokenIds, unstake, blocknums, seeds, sig), "invalid signature");
  says: claimRewardsAndUnstake reverts unless the signature check passes
  for:
  - justification
  - evidence-1
  - what
- id: stake-exit
  source: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  file: contracts/FoxGames_v3.sol
  line: 520
  has: nftContract.safeTransferFrom(address(this), msg.sender, tokenId, "");
  says: unstaking sends the staked token back to the staker, inside the signed claim
  for:
  - evidence-1
  - what
  - whose
- id: stakers
  source: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  file: contracts/FoxGames_v3.sol
  line: 495
  has: require(stake.owner == msg.sender, "not owner");
  says: only the account recorded as the staker can unstake, so the held tokens are theirs
  for:
  - justification
  - whose
- id: held-fox
  call: '0x322f5577807185adaf3fa6512a7ccbbc32670c55'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25be71572ddf57ff57de4744f27a83d15f083303'
  is: 8115
  says: the proxy holds 8,115 tokens of the foxNFT collection
  for:
  - what
- id: held-gen1
  call: '0x6aac4b68638dc65083e7d1c9cc0af0781a98baf1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25be71572ddf57ff57de4744f27a83d15f083303'
  is: 7235
  says: the proxy holds 7,235 tokens of the foxNFTGen1 collection
  for:
  - what
- id: no-setter
  selector: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  fn: setSignVerifier(address)
  absent: true
  says: the code has no function that replaces the stored signer
  for:
  - action
  - evidence-2
  - what
- id: no-setter-2
  selector: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  fn: setSigner(address)
  absent: true
  says: no setSigner function either; the signer is written by no function of this code
  for:
  - notes
- id: signer-eoa
  code: '0xe05dec2128847b0b994d083f4abb26d1f849f671'
  is: empty
  says: the signer's account has no code at the block, so it still signs with ECDSA today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xce13fb959146e53ea1d1d54edd6fe995b7410578'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so a signer with code is never asked
  for:
  - notes
- id: admin-slot
  storage: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004ecb02d0c0a40bb0d2688618765a0913626338fb'
  says: the proxy's admin is the ProxyAdmin 0x4ecb02d0c0a40bb0d2688618765a0913626338fb
  for:
  - evidence-3
- id: pa-owner
  call: '0x4ecb02d0c0a40bb0d2688618765a0913626338fb'
  fn: owner()(address)
  is: '0xDEADC3c69e54d9108b40cA10540eA446F1f7481E'
  says: the ProxyAdmin is owned by the account that also owns the game
  for:
  - evidence-3
  - justification
- id: pa-upgrade
  selector: '0x4ecb02d0c0a40bb0d2688618765a0913626338fb'
  fn: upgrade(address,address)
  says: the ProxyAdmin can replace the implementation a proxy runs
  for:
  - action
  - justification
  - what
- id: proxy-upgrade
  source: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin replaces the implementation through upgradeTo
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xdeadc3c69e54d9108b40ca10540ea446f1f7481e'
  is: 185
  says: the owner account has sent 185 transactions, so its key is live
  for:
  - action
  - evidence-3
- id: claim-hash
  call: '0x25be71572ddf57ff57de4744f27a83d15f083303'
  fn: getClaimSigningHash(address,uint16[],bool,uint32[],uint256[])(bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - - 7
  - false
  - - 123
  - - 456
  is: '0x9254e6492acca94e1f43e8cec0f103c14dacc8e4554707fa33e3aafde14e78cd'
  says: the code computes the claim hash as the verified source writes it, so the source is what runs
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
- who: r-25be7157, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: This address is a TransparentUpgradeableProxy over FoxGames_v3 that releases staked tokens only
    on a signature from one stored signer key, an account with no code, and no function can replace that key: the
    row therefore moves from rotate-signer-before-migrating to signer-upgrade-only, still PQ-17 INFORMATIONAL as
    a migration notice. The refuter agreed on every part, confirming slot 205 is the signer, that the verified source
    and bytecode hold no setter and the initializer is consumed, and that the ProxyAdmin is owned by a live account
    so an upgrade can replace the key. The proxy holds 15,350 unpriced NFTs and no ETH or priced token; value.usd
    reads 0 and the card says so. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: claims need a signature recovering to the stored signer, no function writes that slot, and the proxy's admin can upgrade to replace it."
  claims: "c77542f54b6eab6d245d9568d3507eb8866bc4a92bc6458333e4506ebc5b68a5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewardsAndUnstake signs over msg.sender and only the recorded staker unstakes (claim-gate, stakers), so stakers send and cannot make the signer vouch; no function writes the signer (decl, no-setter, no-setter-2) and only the ProxyAdmin, owned by a live key, can upgrade (admin-slot, pa-owner, owner-nonce), which the owner ruled is not a setter: unfixed third-party naming the upgrade path. Every check re-ran ok."
  claims: "515a1b5210f1946fda31b7bdcc22cd7898305d8b9558e663c944c6a16700af43"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewardsAndUnstake signs over msg.sender and only the recorded staker unstakes (claim-gate, stakers), so stakers send and cannot make the signer vouch; no function writes the signer (decl, no-setter, no-setter-2) and only the ProxyAdmin, owned by a live key, can upgrade (admin-slot, pa-owner, owner-nonce), which the owner ruled is not a setter: unfixed third-party naming the upgrade path. Every check re-ran ok."
  claims: "2ea803236fdf066a592e2825379a9f399483d907cbeb4b333e58dc2f46ff8598"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: stakers lose; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "0a391ec5daa419cc9ee7db9b6577aecb0fc6cbe073750564d4b8fe9387cb606a"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: stakers' 15,350 tokens lock; the live ProxyAdmin owner can upgrade to replace the signer; checks re-ran at the block."
  claims: "0a391ec5daa419cc9ee7db9b6577aecb0fc6cbe073750564d4b8fe9387cb606a"
related: []
---

## What happens

FoxGames releases staked tokens only through a claim the staker sends with one stored signer's signature. Stakers cannot make that signer vouch, and no function replaces the key; only an upgrade by the live proxy owner can. If the signer's account takes real code, the 15,350 tokens held stay locked.

## Evidence

- [claimRewardsAndUnstake](https://etherscan.io/address/0xce13fb959146e53ea1d1d54edd6fe995b7410578#code) reverts unless a signature recovers to the stored signer; unstaking sends the token back inside that call.
- [0xe05dec…f671](https://etherscan.io/address/0xe05dec2128847b0b994d083f4abb26d1f849f671) is the signer in slot 205, an account with no code; no function writes that slot.
- The [proxy](https://etherscan.io/address/0x25be71572ddf57ff57de4744f27a83d15f083303#code) is upgraded by a ProxyAdmin owned by 0xDEADC3…481E, a live account.

## Reviewer notes

### Mechanism

claimRewardsAndUnstake (FoxGames_v3.sol line 435) requires tx.origin == msg.sender and then, on line 437, isValidClaimSignature(msg.sender, tokenIds, unstake, blocknums, seeds, sig). That function (line 256) hashes the claim and requires ECDSAUpgradeable.recover(message, sig) == signVerifier (line 258); isValidMintSignature (line 254) does the same for mint claims. recover calls ecrecover (ECDSAUpgradeable.sol line 170) and reverts when no address comes back. signVerifier (line 106) is written by no function: the source has no setter and the code has no setSignVerifier or setSigner selector. Slot 205 holds 0xe05dec2128847b0b994d083f4abb26d1f849f671: with that slot overridden to a test key, isValidClaimSignature accepts the test key's signature, and against the real storage it returns false, so slot 205 is what the code compares. The address is a proxy (EIP-1967 implementation slot = 0xce13fb959146e53ea1d1d54edd6fe995b7410578, 2,141 bytes, no delegation); its admin slot holds ProxyAdmin 0x4ecb02d0c0a40bb0d2688618765a0913626338fb, whose owner() is 0xDEADC3c69e54d9108b40cA10540eA446F1f7481E (no code, nonce 185), and the ProxyAdmin has upgrade(address,address). The proxy holds 8,115 foxNFT and 7,235 foxNFTGen1 tokens; the only transfers out are the safeTransferFrom calls inside the claim helpers (lines 520, 577, 642).

### Checks

- Amended EIP-8151: stakers send their own claims (claim-gate, stakers) and cannot make the signer vouch
  (unfixed: third-party); only a proxy upgrade replaces the key, not a setter (owner, 2026-12-19).
- Ruled out: an ERC-1271 or code-size path for a signer with code: the implementation holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and both recover functions compare only with signVerifier.
- Ruled out: an unset or contract signer: slot 205 holds 0xe05dec2128847b0b994d083f4abb26d1f849f671, which has no code and nonce 0 at the block; a key that never sent a transaction is presumed live.
- Ruled out: another exit for staked tokens: every function of the verified source was read; the only transfers out are the three safeTransferFrom calls inside the claim helpers, and there is no sweep or owner withdrawal.
- Ruled out: a direct path for the same act: a staker can claim CARROT without a signature (claimCarrotRewards) but no function unstakes without the signer's signature, so this is not the signed-shortcut notice.
- Ruled out: a signature checked again later: the claim signature is checked in the same call that uses it, so this is not the re-checked-signature case.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #3445: kept with unfixed: third-party; stakers submit the claims and only an upgrade replaces the key.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): stakers lose; only the live admin's upgrade prevents it.
