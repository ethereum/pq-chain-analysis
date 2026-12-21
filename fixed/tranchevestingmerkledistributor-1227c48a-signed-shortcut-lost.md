---
id: tranchevestingmerkledistributor-1227c48a-signed-shortcut-lost
format: 2
title: Vesting beneficiaries whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a beneficiary that moves its account to real code loses delegation by signature; a direct call
  still delegates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1227c48a6eae9175c00d49f509b44feebe3cec1f'
  name: TrancheVestingMerkleDistributor
  code: verified
  code_url: https://etherscan.io/address/0x819f3f505d2aa0957a86fa0ecdc0f970db6a70ec#code
  proxy_of: '0x819f3f505d2aa0957a86fa0ecdc0f970db6a70ec'
  copies: 8
  family: 3d21914065d8664aeb69f9f726ab67ee
  upgradeable: 'no'
  admin: '0x2a0f89150e8cdffa54b699c2aa5d557b9e968cf5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell beneficiaries to delegate their votes with a direct delegate call once their accounts take real code.
evidence_level: source
checks:
- id: delegate-by-sig
  source: '0x819f3f505d2aa0957a86fa0ecdc0f970db6a70ec'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 142
  - 150
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and moves that signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x819f3f505d2aa0957a86fa0ecdc0f970db6a70ec'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: delegate-direct
  source: '0x819f3f505d2aa0957a86fa0ecdc0f970db6a70ec'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 126
  - 128
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-dead
  source: '0x819f3f505d2aa0957a86fa0ecdc0f970db6a70ec'
  file: contracts/claim/factory/AdvancedDistributorInitializable.sol
  lines:
  - 203
  - 205
  has: revert("disabled for voting power");
  says: _approve always reverts, so permit never succeeds
  for:
  - notes
- id: balance
  call: '0x5fc429110a64bc51b57ca86dce1714fd0fbec303'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1227c48a6eae9175c00d49f509b44feebe3cec1f'
  is: '0'
  says: the distributor holds none of its token
  for:
  - what
- id: token
  call: '0x1227c48a6eae9175c00d49f509b44feebe3cec1f'
  fn: token()(address)
  is: '0x5fc429110a64bc51b57ca86dce1714fd0fbec303'
  says: the distributor's token is set, so the clone was initialized
  for:
  - notes
- id: claimed
  call: '0x1227c48a6eae9175c00d49f509b44feebe3cec1f'
  fn: claimed()(uint256)
  is: '0'
  says: nothing has been claimed
  for:
  - what
- id: votes
  call: '0x1227c48a6eae9175c00d49f509b44feebe3cec1f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no votes exist yet
  for:
  - what
- id: owner-live
  nonce: '0x2a0f89150e8cdffa54b699c2aa5d557b9e968cf5'
  is: 759
  says: the owner is an account that has sent transactions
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
- who: r-1227c48a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An initialized clone of TrancheVestingMerkleDistributor whose vote delegation by signature (delegateBySig)
    uses plain ecrecover with no ERC-1271 path; a beneficiary whose account takes real code keeps the direct delegate
    call. Kept as an INFORMATIONAL PQ-19 migration notice; the card states the distributor is dormant at the block
    (it holds none of its token, nothing claimed, no votes) while its merkle root is set. Correction by the author
    of the old claim: permit was counted as a lost path, but _approve always reverts, so permit fails for everyone
    today and is not cited. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: delegateBySig recovers the signer with ecrecover (ERC20Votes.sol:142-150) so real code at the signer reverts it, while delegate(_msgSender()) (126-128) still works; node checks ok."
  claims: "93b8c6a87c6d8953bd3322940f7fa617ceb2b44f4d7ba9e426ae987c16a55933"
related: []
---

## What happens

This vesting distributor gives beneficiaries votes they can delegate by an ECDSA signature or by a direct call. A beneficiary whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. It holds none of its token, and nothing has been claimed.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x819f3f505d2aa0957a86fa0ecdc0f970db6a70ec#code) delegates for the address its ECDSA signature recovers; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The address is a minimal clone of the verified TrancheVestingMerkleDistributor. Its internal vote token inherits ERC20Votes: delegateBySig (ERC20Votes.sol lines 140-151) recovers the signer with ECDSA.recover, which calls ecrecover, uses the signer's nonce and moves the signer's votes to the delegatee; delegate (lines 126-128) does the same for msg.sender. permit is also present, but it ends in _approve, which the distributor overrides to revert (AdvancedDistributorInitializable.sol lines 203-205), so permit never succeeds and is not a lost path. At the block the clone is initialized (owner 0x2a0f…8cf5, an account with no code and nonce 759), its token is Pencils Protocol Token (DAPP), total is 121,541 DAPP, but it holds no DAPP, claimed is 0 and no votes exist (totalSupply 0): it is dormant until someone funds it.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for delegators with code: delegateBySig has none (lines 140-151).
- Ruled out: permit as the lost shortcut: _approve reverts for every call (AdvancedDistributorInitializable.sol lines 203-205), so permit already fails today.
- Ruled out: a fixed gas amount: the recovery goes through Solidity ecrecover, which forwards all gas.
- Ruled out: the clone being unused: owner, token, total, uri and tranches are set at the block, so it was initialized with its own state.
- Ruled out: other copies of the code: the row names 8 addresses in the family; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
