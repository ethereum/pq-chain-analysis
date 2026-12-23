---
id: turbosafe-4db37c05-signed-shortcut-lost
format: 2
title: Tribe Turbo Safe share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks nothing unless a holder's account takes real code; that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  name: TurboSafe
  code: verified
  code_url: https://etherscan.io/address/0x4db37c056de510db0ba461ecb02fd0b2925f1473#code
  copies: 4
  family: e3bc51fcf120438e67f0bf3f6ab13188
  upgradeable: 'no'
  admin: '0x64c4bffb220818f0f2ee6dae7a2f17d92b359c5d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to call approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  fn: name()(string)
  is: Tribe Turbo Safe
  says: the Safe's share token is named Tribe Turbo Safe
  for:
  - what
- id: recover
  source: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  file: TurboSafe.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with Solidity's ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  file: TurboSafe.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: a zero recovery or any address other than the named owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  file: TurboSafe.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: an accepted permit sets the owner's allowance for the spender
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  file: TurboSafe.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintline
  source: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  file: TurboSafe.sol
  lines:
  - 589
  - 596
  has: _mint(receiver, shares);
  says: deposit mints shares to the receiver
  for:
  - what
- id: afterdep
  source: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  file: TurboSafe.sol
  line: 1679
  has: function afterDeposit(uint256 assetAmount, uint256) internal override nonReentrant requiresAuth {
  says: a deposit needs an authorized caller
  for:
  - what
- id: authowner
  source: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  file: TurboSafe.sol
  line: 759
  has: '|| user == owner;'
  says: the owner is authorized
  for:
  - what
- id: supply
  call: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Safe shares exist at the block
  for:
  - justification
  - what
- id: owner
  call: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  fn: owner()(address)
  is: '0x64c4bffb220818f0f2ee6dae7a2f17d92b359c5d'
  says: the Safe's owner at the block
  for:
  - what
- id: ownercode
  code: '0x64c4bffb220818f0f2ee6dae7a2f17d92b359c5d'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x64c4bffb220818f0f2ee6dae7a2f17d92b359c5d'
  is: 849
  says: the owner has sent 849 transactions
  for:
  - what
- id: depsim
  call: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  fn: deposit(uint256,address)(uint256)
  args:
  - '1000000000000000000'
  - '0x64c4bffb220818f0f2ee6dae7a2f17d92b359c5d'
  from: '0x64c4bffb220818f0f2ee6dae7a2f17d92b359c5d'
  override:
    '0xc7283b66eb1eb5fb86327f08e1b5816b0720212b':
      stateDiff:
        '0x47396a11d7ee3fc82fa8a83d49a8b32d5fb94944fe47d3fedfb9e700904a3e60': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x7f53b4483fd4ebe1b4b97bac1b1beaa80870522e5efa6601faf52bd90aa0b7e7': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '1000000000000000000'
  says: with 1 TRIBE and its allowance given to the owner by storage override, the owner's deposit mints 1e18 shares
  for:
  - what
- id: mintpaused
  call: '0x1d9eee473cc1b3b6d316740f5677ef36e8f0329e'
  fn: mintGuardianPaused(address)(bool)
  args:
  - '0x1fd6712e66263436877271b87d6ef20ec6ae5f43'
  is: 'false'
  says: the pool does not pause mints of the Safe's TRIBE cToken
  for:
  - what
- id: ctoken
  call: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  fn: assetTurboCToken()(address)
  is: '0x1fd6712e66263436877271b87d6ef20ec6ae5f43'
  says: the Safe's collateral cToken
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  is: '0'
  says: the Safe holds no ETH
  for:
  - notes
- id: tribe
  call: '0xc7283b66eb1eb5fb86327f08e1b5816b0720212b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  is: '0'
  says: the Safe holds no TRIBE
  for:
  - notes
- id: fei
  call: '0x956f47f50a910163d8bf957cf5846d573e7f87ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  is: '0'
  says: the Safe holds no FEI
  for:
  - notes
- id: cbal
  call: '0x1fd6712e66263436877271b87d6ef20ec6ae5f43'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  is: '0'
  says: the Safe holds no TRIBE cToken
  for:
  - notes
- id: boosted
  call: '0x4db37c056de510db0ba461ecb02fd0b2925f1473'
  fn: totalFeiBoosted()(uint256)
  is: '0'
  says: the Safe has no FEI boosted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4db37c05, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TurboSafe ''Tribe Turbo Safe'' 0x4db37c05: share-token permit recovers the EIP-712 Permit digest
    with ecrecover (line 130), requires a non-zero result equal to the named owner (line 154) and sets the allowance
    (line 156); no ERC-1271 path. Under EIP-8151 a holder whose account has real code recovers as zero and permit
    reverts; approve (lines 68-69) sets the same allowance by a direct call. At block 26438999 totalSupply is 0,
    so no shares exist, but owner 0x64c4...9c5d (no code, nonce 849) can deposit and mint them: afterDeposit needs
    owner/authority, and a simulated owner deposit of 1 TRIBE mints 1e18 shares; pool mint not paused. Holds no
    ETH, TRIBE, FEI or TRIBE cToken, no FEI boosted. Dormant, standalone. Rated INFORMATIONAL, PQ-19 confirmed (signed
    shortcut lost; approve remains). A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit and direct approve; pinned checks establish zero supply and an owner deposit that can mint shares; no duplicate is filed."
  claims: "86e8fa869783c2469c1a68e58a69e01dbe2b866a0c51077283b3e8e62aaca268"
related: []
---

## What happens

This Tribe Turbo Safe's shares take an EIP-2612 permit checked only with ECDSA; a holder can also approve directly. It is dormant: no shares exist, but its owner can deposit and mint them. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x4db37c056de510db0ba461ecb02fd0b2925f1473#code) sets an allowance only when ecrecover returns the named owner and not zero.
- [approve](https://etherscan.io/address/0x4db37c056de510db0ba461ecb02fd0b2925f1473#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (lines 116-160) recovers the EIP-712 Permit digest with Solidity's ecrecover (line 130), requires a non-zero result equal to the named owner (line 154) and sets allowance[owner][spender] (line 156). Under EIP-8151 a holder whose account has real code recovers as zero, so its permits revert with INVALID_SIGNER. approve (lines 68-74) sets the same allowance for msg.sender with no signature. At the block totalSupply is 0, so no holder exists. deposit (lines 589-600) mints shares to any receiver, and afterDeposit (line 1679) requires the caller to be the owner or allowed by the authority (line 759). The owner 0x64c4...9c5d has no code and has sent 849 transactions; a simulated deposit of 1 TRIBE from the owner, with TRIBE balance and allowance set by storage override, mints 1e18 shares. The pool's mint guardian is not paused for the Safe's TRIBE cToken.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only runs ecrecover (lines 130-154).
- Ruled out: breaks by itself: Solidity's ecrecover forwards all gas; no fixed gas amount.
- Ruled out: closed for good: the owner is a live account with no code, and a simulated owner deposit mints shares.
- Ruled out: a removal: this is a standalone Safe, not a proxy and not implementation code.
- Ruled out: value: it holds no ETH, no TRIBE, no FEI and no shares of the pool's TRIBE cToken, has no FEI boosted and no shares outstanding, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
