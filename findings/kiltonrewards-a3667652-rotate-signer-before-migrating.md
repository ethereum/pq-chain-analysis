---
id: kiltonrewards-a3667652-rotate-signer-before-migrating
format: 2
title: Kilton hotel exits fail if its rewards signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Hotel exits work until the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  name: KiltonRewards
  code: verified
  code_url: https://etherscan.io/address/0xa36676528337d965b07648a04ef09d99b0f9393a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  file: contracts/KiltonRewards.sol
  lines:
  - 151
  - 158
  has: .recover(signature)
  says: checkSignature recovers the signature with ECDSA and reverts with InvalidSignature unless it equals signer
  for:
  - evidence-1
  - justification
  - what
- id: checksig
  source: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  file: contracts/KiltonRewards.sol
  line: 71
  has: checkSignature(bears, rewardIds, signature);
  says: reward checks the signature on every call, before any reward is paid
  for:
  - what
- id: onlyhotel
  source: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  file: contracts/KiltonRewards.sol
  line: 70
  has: if (msg.sender != kiltonAddress) revert NotAllowed();
  says: only the hotel contract may call reward
  for:
  - what
- id: notallowed
  call: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  data: '0x948be0b700000000000000000000000048cf2a4b8a74974beabf8db1f45f9123edc79c06000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  reverts_with: '0x3d693ada'
  says: reward called by the owner rather than the hotel reverts with NotAllowed
  for:
  - what
- id: hotel
  call: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  fn: kiltonAddress()(address)
  is: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  says: the hotel contract is the one caller reward accepts
  for:
  - notes
- id: rewarder
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  fn: rewardsContract()(address)
  is: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  says: the hotel's rewarder is this contract at the block
  for:
  - what
- id: exitcall
  source: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  file: contracts/KiltonHotel.sol
  line: 148
  has: rewardsContract.reward(msg.sender, bears, rewards, signature);
  says: every hotel exit calls this contract's reward with the staker's signature
  for:
  - evidence-2
  - justification
  - what
- id: escape
  source: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  file: contracts/KiltonHotel.sol
  lines:
  - 156
  - 168
  has: killaBearsContract.transferFrom(address(this), owner, bear);
  says: escape returns a staker's bear and bit with no signature and no reward
  for:
  - evidence-2
  - what
- id: signer
  call: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  fn: signer()(address)
  is: '0x05786e58066663ed36dada118e52063e212daba6'
  says: one signer key is stored at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x05786e58066663ed36dada118e52063e212daba6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: vaultpay
  source: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  file: contracts/KiltonRewards.sol
  line: 85
  has: c.safeTransferFrom(vault, recipient, r.token, r.amount, "");
  says: rewards are paid out of the vault, not out of this contract
  for:
  - what
- id: rewardcfg
  call: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  fn: rewards(uint256)(address,uint8,uint256,uint256)
  args:
  - 1
  is:
  - '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  - 1
  - 175
  - 1
  says: reward 1 is one ERC-1155 token of id 175
  for:
  - what
- id: approved
  call: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x069197b0b4a910fadfeb9893e9bc9c9d60e48617'
  - '0xa36676528337d965b07648a04ef09d99b0f9393a'
  is: true
  says: the vault has approved this contract to move its reward tokens
  for:
  - what
- id: bears
  call: '0xc99c679c50033bbc5321eb88752e89a93e9e83c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  is: 9
  says: the hotel holds nine staked bears
  for:
  - what
- id: lastexit
  tx: '0xe1d6f38c581c3fdf321c95a0653e988618a139ce08ce1574c010ee1d76180724'
  to: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  ok: true
  says: a hotel exit, which calls reward, succeeded
  for:
  - evidence-3
  - what
- id: rotate
  source: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  file: contracts/KiltonRewards.sol
  lines:
  - 104
  - 106
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  fn: owner()(address)
  is: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  min: 1
  says: the owner account has sent transactions
  for:
  - justification
- id: setsig
  call: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  is: 0x
  says: a simulated setSigner from the owner succeeds
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: hotelowner
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  fn: owner()(address)
  is: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  says: the hotel has the same owner
  for:
  - notes
- id: setrewarder
  source: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  file: contracts/KiltonHotel.sol
  lines:
  - 209
  - 210
  has: function setRewarder(address addr) external onlyOwner {
  says: the hotel owner can repoint the rewarder
  for:
  - notes
- id: staking
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  fn: stakingEnabled()(bool)
  is: false
  says: new staking is off at the block
  for:
  - notes
- id: toggle
  source: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  file: contracts/KiltonHotel.sol
  lines:
  - 214
  - 215
  has: function toggleStaking(bool enabled) external onlyOwner {
  says: the hotel owner can turn staking on again
  for:
  - notes
- id: no-1271
  bytecode: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: sim-exit-newkey
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  data: '0xb0297e68000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000051000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418b680be706f53865217ad08494e27890d81c08b2bbacaf1ff45d6f6fd5d390f35eb0ca0afe09e276cba8ae4ba3a30ca890f2e488ba15852967848dae8043a8d61b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd809e5d59657c2283aa076acc69204fd524bf4a7'
  is: 0x
  override:
    '0xa36676528337d965b07648a04ef09d99b0f9393a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: with the signer slot (slot 5, what setSigner writes) set to a new key, bear 81's staker exits through the
    hotel with a signature by that key
  for:
  - notes
- id: sim-exit-oldslot
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  data: '0xb0297e68000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000051000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418b680be706f53865217ad08494e27890d81c08b2bbacaf1ff45d6f6fd5d390f35eb0ca0afe09e276cba8ae4ba3a30ca890f2e488ba15852967848dae8043a8d61b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd809e5d59657c2283aa076acc69204fd524bf4a7'
  reverts_with: '0x8baa579f'
  says: the same exit with the stored key unchanged reverts with InvalidSignature
  for:
  - notes
- id: sim-escape
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  data: '0x9c87e0a8000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000051'
  from: '0xd809e5d59657c2283aa076acc69204fd524bf4a7'
  is: 0x
  says: bear 81's staker can escape with no signature
  for:
  - notes
- id: stake81
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  fn: stakes(uint256)(uint32,address,uint16)
  args:
  - 81
  is:
  - 1662598372
  - '0xd809e5d59657c2283aa076acc69204fd524bf4a7'
  - 81
  says: bear 81 is staked since 2022 by 0xd809...
  for:
  - notes
- id: staketime
  call: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  fn: stakeTime()(uint256)
  is: 2592000
  says: the stake time is 30 days
  for:
  - notes
- id: bit81
  call: '0x64a1c0937728d8d2fa8cd81ef61a9c860b7362db'
  fn: ownerOf(uint256)(address)
  args:
  - 81
  is: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  says: the hotel holds the bit staked with bear 81
  for:
  - notes
- id: vault
  call: '0xa36676528337d965b07648a04ef09d99b0f9393a'
  fn: vault()(address)
  is: '0x069197b0b4a910fadfeb9893e9bc9c9d60e48617'
  says: the vault is the address that approved this contract
  for:
  - notes
- id: vaultbal
  call: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x069197b0b4a910fadfeb9893e9bc9c9d60e48617'
  - 175
  is: 43
  says: the vault holds 43 of reward token 175
  for:
  - notes
- id: nogas
  source: '0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f'
  file: contracts/KiltonHotel.sol
  line: 148
  has: rewardsContract.reward(msg.sender, bears, rewards, signature);
  says: the hotel calls reward with no fixed gas amount
  for:
  - notes
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa36676528337d965b07648a04ef09d99b0f9393a'
  is: 0
  says: the address holds no ETH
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
- who: r-a3667652, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''must be replaced'' asserts an obligation; the key needs replacing only if its holder
    migrates. Say what happens, e.g. ''Kilton rewards stop paying if the signer key''s account takes code''; evidence-2:
    ''with the staker''s signature'' is wrong; the staker submits a signature by the stored signer key. Say ''with
    a signature by the signer key'' (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; exits live; refuter''s wording objections applied (title, signer''s signature not the
    staker''s); escape pays no reward, so not PQ-19'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reward (KiltonRewards.sol:70-71) checks an ECDSA-only signer (151-158); hotel exit always calls it (KiltonHotel.sol:148); setsig, sim-exit and sim-escape calls settle rotation, live path and escape"
  claims: "f2bb9e8bd43371292e5daa8929b24c87e273af728dd68a877e3e833af1c4c117"
related: []
---

## What happens

Kilton hotel exits call this contract, which pays vault rewards only on an ECDSA signature by one stored key. It is live: nine bears stay staked and the vault approves it. If that key's account takes real code, exits revert until the owner sets a new key; escape returns NFTs without rewards.

## Evidence

- [checkSignature](https://etherscan.io/address/0xa36676528337d965b07648a04ef09d99b0f9393a#code) recovers the signature with ECDSA and reverts unless it equals the stored signer.
- The hotel's [exit](https://etherscan.io/address/0x01621c6180d8adfad5b0c8f69d7d4abf49c7868f#code) always calls this contract's reward with a signature from the stored signer key; escape needs none.
- [An exit](https://etherscan.io/tx/0xe1d6f38c581c3fdf321c95a0653e988618a139ce08ce1574c010ee1d76180724) through this path succeeded.

## Reviewer notes

### Mechanism

KiltonHotel.exit (lines 122-151) returns a staker's bear and bit, then always calls rewardsContract.reward (line 148), which is this address at the block. reward reverts for any caller but the hotel (line 70), then checkSignature (lines 151-158) recovers the signature with ECDSA and reverts unless it equals the stored signer, even when no reward id is passed. It then pays each configured reward from the vault (line 85); reward 1 is one token of an ERC-1155 and the vault has approved this contract on that ERC-1155. setSigner (line 104) is owner-only; the owner is an account without code that has sent transactions, and a simulated setSigner from it succeeds. The hotel's owner is the same account and can also repoint the rewarder (setRewarder, line 209). escape (line 156) returns staked NFTs with no signature and no reward. New staking is off (stakingEnabled false); toggleStaking (line 214) is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkSignature (lines 151-158) compares only the ECDSA-recovered address with the signer.
- Ruled out: a direct call to reward without the hotel: a call from the owner reverts with NotAllowed.
- Ruled out: a signer that already has code: the signer account holds no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
