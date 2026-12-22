---
id: referrertree-9f91141f-rotate-signer-before-migrating
format: 2
title: Referral tree stops adding tiers if a manager's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a manager's account takes real code; the owner can add a new manager key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  name: ReferrerTree
  code: verified
  code_url: https://etherscan.io/address/0x9f91141fb28abc8d088f6b455576b212d2c3500f#code
  copies: 1
  admin: '0x179d5de78f307ad1ecca99eb25a3db895ff68df5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new manager key with setManager and remove the old one before a manager's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: contracts/ReferrerTree.sol
  line: 65
  has: address signer = _verify(info, signature);
  says: addTier recovers the signer of the approval
  for:
  - evidence-1
  - what
- id: gate
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: contracts/ReferrerTree.sol
  line: 66
  has: 'require(managers[signer], "LC Refer: wrong signature");'
  says: the recovered address must be a manager
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: contracts/ReferrerTree.sol
  line: 263
  has: return ECDSA.recover(digest, signature);
  says: the approval is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 158
  - 159
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature
  for:
  - what
- id: revert
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts
  for:
  - what
- id: setter
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: contracts/ReferrerTree.sol
  lines:
  - 195
  - 196
  has: function setManager(address _account, bool _access) public onlyOwner {
  says: only the owner adds or removes managers
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  fn: owner()(address)
  is: '0x179d5de78f307ad1ecca99eb25a3db895ff68df5'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0x179d5de78f307ad1ecca99eb25a3db895ff68df5'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x179d5de78f307ad1ecca99eb25a3db895ff68df5'
  is: 285
  says: the owner is an account that has sent 285 transactions
  for:
  - action
  - justification
  - what
- id: ownermanager
  call: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  fn: managers(address)(bool)
  args:
  - '0x179d5de78f307ad1ecca99eb25a3db895ff68df5'
  is: 'true'
  says: the owner is a manager at the block
  for:
  - what
- id: total
  call: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  fn: total_referrer()(uint256)
  is: '1'
  says: total_referrer is still at its starting value
  for:
  - what
- id: totalinit
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: contracts/ReferrerTree.sol
  line: 36
  has: uint256 public total_referrer = 1;
  says: total_referrer starts at 1
  for:
  - what
- id: totalinc
  source: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  file: contracts/ReferrerTree.sol
  line: 82
  has: total_referrer ++;
  says: addTier raises total_referrer for each tier it adds
  for:
  - what
- id: referrers
  call: '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  fn: getAllReferrers()(address[])
  is: []
  says: no referrer is registered at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f91141fb28abc8d088f6b455576b212d2c3500f'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9f91141f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ReferrerTree 0x9f91141f: addTier recovers an EIP-712 approval with OZ 4.7 ECDSA.recover and requires
    the signer to be a manager. A manager caller also needs the signature. There is no ERC-1271 path. Under EIP-8151
    a zero recovery reverts with ''ECDSA: invalid signature''. setManager (onlyOwner) replaces managers. The owner
    0x179d...8df5 is a manager, has no code and has nonce 285. At block 26438999 the contract is dormant: total_referrer
    is 1 (its starting value), getAllReferrers is empty and it holds 0 ETH. The owner can start it. Rating: INFORMATIONAL
    migration notice, PQ-17 rotate-signer-before-migrating, liveness; whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms addTier requires a manager's ECDSA signature with no bypass; pinned checks establish an empty tree and a live owner-manager able to start it and rotate keys; no duplicate exists."
  claims: "c512cab10974d89a1b24c1322320e45098827d5505b564977c4d64b9bf31bc9e"
related: []
---

## What happens

This referral tree adds a reward tier only with an approval signed by a manager key and recovered with ECDSA. No tier exists and it holds no ETH at this block; the owner, a manager, can start it. If a manager's account takes real code, its approvals fail; an EIP-7702 delegation keeps working.

## Evidence

- [addTier](https://etherscan.io/address/0x9f91141fb28abc8d088f6b455576b212d2c3500f#code) adds a tier only if ECDSA recovers a manager; the owner sets managers with setManager.

## Reviewer notes

### Mechanism

addTier (ReferrerTree.sol 63-83) decodes an ApproveInfo (id, percent, timestamp), recovers its EIP-712 signature with OpenZeppelin ECDSA.recover in _verify (261-264), and requires the recovered address to be a manager (66). ECDSA.recover calls ecrecover (ECDSA.sol 157) and reverts with 'ECDSA: invalid signature' on a zero result (158-159, 27). Under EIP-8151 a manager whose account has real code recovers to zero, so its approvals revert. A caller that is itself a manager still needs a manager's signature (65-67). The new tier is a referrer that claimReward (158-193) pays from the contract's ETH and token balances. setManager (195-197, onlyOwner) adds or removes managers; the owner 0x179d...8df5 is a manager, has no code and has sent 285 transactions. At the block total_referrer is 1, its starting value, which only addTier raises (36, 82), getAllReferrers is empty, and the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a manager with code: _verify has none (lines 261-264), only ECDSA recovery.
- Ruled out: a direct path for a manager: addTier checks a manager's signature even when a manager calls it (lines 65-67).
- Ruled out: path closed for good: no tier exists at the block, but the owner, a live account and a manager, can add one, so the path is dormant, not closed.
- Ruled out: unused implementation: the constructor (lines 53-58) sets the owner and first manager in this address's own storage, and at the block it has its own owner, who is a manager; the code is standalone, not behind a proxy.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
