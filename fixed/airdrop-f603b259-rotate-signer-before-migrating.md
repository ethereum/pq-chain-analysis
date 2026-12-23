---
id: airdrop-f603b259-rotate-signer-before-migrating
format: 2
title: Airdrop refuses claims if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  name: Airdrop
  code: verified
  code_url: https://etherscan.io/address/0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe88e22979420b378eae956213130d82199498382'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new signing key before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  file: Airdrop.sol
  line: 638
  has: address signer = ecrecover(message, _sigV, _sigR, _sigS);
  says: claimReward recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  file: Airdrop.sol
  line: 639
  has: 'require(signer == owner(), "declined: not signed by owner");'
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  file: Airdrop.sol
  line: 643
  has: safeTransferGodE(msg.sender, pendingEarnings * (10 ** godetoken.decimals()));
  says: a valid claim pays reward tokens to the caller
  for:
  - what
- id: transfer
  source: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  file: Airdrop.sol
  lines:
  - 89
  - 92
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  file: Airdrop.sol
  lines:
  - 613
  - 622
  has: function toggleAirdrop() public onlyOwner returns (uint256) {
  says: the owner switches the airdrop on, which increments airdropSeason
  for:
  - what
- id: owner
  call: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  fn: owner()(address)
  is: '0xe88e22979420b378eae956213130d82199498382'
  says: the owner, whose signature claims need
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0xe88e22979420b378eae956213130d82199498382'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
- id: airdroping
  call: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  fn: airdroping()(bool)
  is: false
  says: the airdrop is off at the block
  for:
  - what
- id: season
  call: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  fn: airdropSeason()(uint256)
  is: 0
  says: the airdrop has never been switched on
  for:
  - what
- id: balance
  call: '0x25f9aecf7f19ff53096a619aa5bc33a67ac7d097'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  is: 0
  says: the contract holds none of its reward token
  for:
  - what
- id: token
  call: '0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46'
  fn: godetoken()(address)
  is: '0x25f9aecf7f19ff53096a619aa5bc33a67ac7d097'
  says: the reward token the airdrop pays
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
- who: r-f603b259, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Airdrop: claimReward accepts a claim only on an ECDSA signature recovered to owner(), no ERC-1271
    path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the owner''s account takes real
    code, and the owner (live, nonce 6) can transferOwnership to a new key first. Never switched on and holds none
    of its reward token at the block; the owner can switch it on. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward requires ecrecover signer == owner() (Airdrop.sol:638-639), no ERC-1271 path; owner is a codeless EOA (nonce 6) who can transferOwnership (89-92) and toggleAirdrop"
  claims: "3b95a463f0b0c023988533682424ddb85aa4314956d77de66edc08d66f8aba2e"
related: []
---

## What happens

This airdrop pays reward tokens only for a claim signed with ECDSA by the contract's owner. If the owner's account takes real code, claims are refused; an EIP-7702 delegation keeps working. It has never been switched on and holds none of its reward token; the owner can switch it on.

## Evidence

- [claimReward](https://etherscan.io/address/0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46#code) recovers the signer with ecrecover and requires it to be the owner.
- [transferOwnership](https://etherscan.io/address/0xf603b259d22cd3bde6d61a3d2e710d6609bd1e46#code) lets the owner hand its role, and with it the signing key, to a new address.

## Reviewer notes

### Mechanism

claimReward (Airdrop.sol, lines 629-646) requires airdroping, an unused nonce and the user's referral count below the cap, then hashes (referrersCount, nonce, userId) with the eth_sign prefix, recovers the signer with ecrecover (line 638) and requires it to equal owner() (line 639); it then pays rewardPerReferrer * referrersCount tokens of godetoken to msg.sender. The owner is a single stored address that transferOwnership (lines 89-92) replaces. toggleAirdrop (lines 613-622) switches the airdrop on and increments airdropSeason; at the block airdroping is false and airdropSeason is 0, so it has never been switched on. The owner is an account with no code and nonce 6. The contract holds 0 of its reward token (0x25f9aecf7f19ff53096a619aa5bc33a67ac7d097) and 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: claimReward has none (lines 629-646).
- Ruled out: a path closed for good: the owner is a live account with no code (nonce 6) and can call toggleAirdrop and fund the contract, so the claim path can open.
- Ruled out: a rated effect with nobody migrating: ecrecover is called directly with all gas forwarded, no fixed gas amount, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
