---
id: staker-00346845-rotate-signer-before-migrating
format: 2
title: Signed reward claims fail once the admin key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the admin key holder moves that account to real code, and the owner can install
  another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  name: Staker
  project: house-of-panda
  code: verified
  code_url: https://etherscan.io/address/0x00346845fb86aec9d627109ff70cf4a27a6525fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75a056b587113bc5a6017cb9e8d90af439fe21f8'
value:
  usd: 95
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the admin key with changeAdmin before that account moves to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: sigcheck
  source: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  file: Staker.sol
  line: 453
  has: require(_isSigner(admin, message, sig), "x signature");
  says: the signed claim path requires the signature of the stored admin key
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  file: SigVerifier.sol
  lines:
  - 34
  - 39
  has: return ecrecover(message, sig.v, sig.r, sig.s) == account;
  says: the signature is recovered with bare ecrecover and compared with the named account
  for:
  - evidence-1
  - justification
  - what
- id: adminkey
  call: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  fn: admin()(address)
  is: '0x331119be9fe1e34ca823e221192fd8847849adf4'
  says: the signing key the claim path trusts, as stored at the block
  for:
  - evidence-3
  - what
- id: admincode
  code: '0x331119be9fe1e34ca823e221192fd8847849adf4'
  is: empty
  says: the admin key's account has no code, so the path works until that account takes real code
  for:
  - evidence-3
- id: adminnonce
  nonce: '0x331119be9fe1e34ca823e221192fd8847849adf4'
  is: 123
  says: the admin key has sent transactions at the block
  for:
  - notes
- id: rotate
  source: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  file: Staker.sol
  lines:
  - 122
  - 124
  has: function changeAdmin(address newAdmin_) external onlyOwner
  says: the owner alone can install a new admin key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  fn: owner()(address)
  is: '0x75a056b587113bc5a6017cb9e8d90af439fe21f8'
  says: the owner that can call changeAdmin, at the block
  for:
  - action
  - evidence-2
  - what
- id: ownereoa
  code: '0x75a056b587113bc5a6017cb9e8d90af439fe21f8'
  is: empty
  says: the owner is an account without code, able to send the changeAdmin transaction
  for:
  - what
- id: paused
  call: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: direct
  source: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  file: Staker.sol
  lines:
  - 306
  - 309
  has: function collectRewards( uint32 projectId, uint16 rewardType ) external nonReentrant returns (bool) {
  says: the direct claim path takes no signature parameter
  for:
  - what
- id: nometa
  selector: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  absent: true
  says: the runtime code has no meta-transaction entry point; its one recovery is the admin check
  for:
  - notes
- id: pm
  storage: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  slot: '3'
  is: '0xb224d609ec38e01d7caaf731b2465f33b8105229'
  says: the project manager address the claim paths read is set (first slot of the contract's own variables)
  for:
  - notes
- id: coin
  storage: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  slot: '4'
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the reward token in storage is the USDT contract (next slot)
  for:
  - notes
- id: team
  source: '0x00346845fb86aec9d627109ff70cf4a27a6525fe'
  file: Staker.sol
  line: 7
  has: This contract is a part of the House of Panda project.
  says: the verified source names the project this contract belongs to
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00346845, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: House of Panda''s staker pays USDT rewards on a signature from one stored admin key: collectRewardsBy
    requires _isSigner(admin, message, sig) (Staker.sol:453), one bare ecrecover compared with the stored admin
    (SigVerifier.sol:34-39), so under EIP-8151 every signed claim reverts once the admin key''s account takes real
    code, until the owner installs another key with changeAdmin (onlyOwner, Staker.sol:122-124; owner 0x75a056b5
    is an account without code, nonce 9, so a real key can call it). The unsigned paths need no key: stake, unstake,
    collectRewards (pays a caller''s own stake), the owner''s withdrawTo and pause; the contract is not paused at
    the block and holds 94,893,151 USDT (about 95 dollars) of reward money whose claimants the checks could not
    enumerate (stakes are a mapping; the card''s open question, so it files a candidate). The author''s candidate
    card and the refuter''s cold read agree on every part: the refuter''s 13 attempts (12 tried-holds re-run at
    the block - ERC-1271 selectors absent, no meta-transaction module in the runtime code, admin key live EOA, owner-only
    setter, not paused - and 7 does-not-apply) found nothing to correct, so the card settles as written, INFORMATIONAL
    under the migration-notice rubric: nothing breaks unless the admin key holder itself moves that account to code.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source and live reads settle it: bare-ecrecover against the stored admin (line 453), owner-only changeAdmin, admin key codeless but live (123 txs), contract not paused."
  claims: "c618b188e75cf0037734926a5fe6289e3f98b69e18bfe3d7001b18741e0da770"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collectRewardsBy requires the stored admin key's bare-ecrecover signature (sigcheck, ecdsa), changeAdmin is owner-only with the owner and admin live codeless accounts, no ERC-1271 or meta-transaction path exists, and the paused flag and reward token re-read at the block."
  claims: "c618b188e75cf0037734926a5fe6289e3f98b69e18bfe3d7001b18741e0da770"
related: []
---

## What happens

One claim path pays a staker's rewards on a signature from the stored admin key. If that key's account takes real code, its signature stops counting and the path fails until the owner installs another key. The contract is not paused at the block, and stakers can also collect by calling it directly.

## Evidence

- The [verified source](https://etherscan.io/address/0x00346845fb86aec9d627109ff70cf4a27a6525fe#code) recovers the claim's signature with bare ecrecover and compares it with the stored admin key.
- Only the [owner](https://etherscan.io/address/0x75a056b587113bc5a6017cb9e8d90af439fe21f8) can replace that key, with changeAdmin.
- At the block the admin key is [0x331119be…49adf4](https://etherscan.io/address/0x331119be9fe1e34ca823e221192fd8847849adf4), an account without code.

## Reviewer notes

### Mechanism

collectRewardsBy (Staker.sol lines 429-487) is the contract's one signed function: a staker with a non-zero stake (line 446) submits a project id, an amount, a nonce (lines 435-436) and a signature, and the contract pays the accrued amount in USDT. The signed message is the packed project id, caller, amount and nonce, prefixed (lines 449-451); line 453 requires _isSigner(admin, message, sig). SigVerifier._isSigner (SigVerifier.sol lines 34-39) is one bare ecrecover compared with the stored admin address (HasAdmin.sol line 12). admin is set by the constructor (line 98) and replaceable only by changeAdmin (lines 122-124), which is onlyOwner; the admin itself has no function in this contract. Under EIP-8151 an account with real code stops recovering: once the admin's account takes real code, ecrecover returns nothing and the signed claim reverts for every caller until the owner installs another key; an EIP-7702 delegation still recovers. The unsigned paths need no key: stake, unstake, collectRewards (line 306, paying on the caller's own stake when not paused), the owner's withdrawTo and pause, and changeAdmin itself. At block 26,438,999 the contract is not paused; admin is 0x331119be9fe1e34ca823e221192fd8847849adf4 (no code, 123 transactions); owner is 0x75a056b587113bc5a6017cb9e8d90af439fe21f8 (no code); the project manager (storage slot 3) and the USDT reward token (slot 4) are set. Whether any account can claim part of the USDT reward pool is not established (Questions).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an admin whose account has code: the check is bare ecrecover only (SigVerifier.sol lines 34-39); the code has no isValidSignature entry.
- Ruled out: A second recovery in the deployed code: the project's meta-transaction file has one, but this contract inherits none of it (Staker.sol line 74) and its runtime code holds no executeMetaTransaction selector (nometa).
- Ruled out: The signed path closed or dead: at the block the admin key is set, an account without code, and the contract is not paused (adminkey, admincode, paused).
- Ruled out: A real transaction failing on its sender's gas limit: nothing called this contract in the 90 days to the block, and the study's trace window holds no recovery for this code.
- Ruled out: A fixed gas on the recovery: the call is a plain ecrecover that forwards all remaining gas (SigVerifier.sol line 39), no gas constant.
- Ruled out: The earlier row's reading: the signature is not checked against the owner; the stored key is the admin, a separate account (adminkey, owner).

### Questions

- Whether any account holds a claim on the stablecoin held here (and so whose it is): the stakes sit in a mapping the checks cannot enumerate, and only this contract's event logs would show them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
