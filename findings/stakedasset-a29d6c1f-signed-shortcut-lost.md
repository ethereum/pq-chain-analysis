---
id: stakedasset-a29d6c1f-signed-shortcut-lost
format: 2
title: stPYR holders whose accounts take real code lose permit but keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa29d6c1f453d1bc709c829c29c5956b1c5de2bbf'
  name: StakedAsset
  project: tenbin
  code: verified
  code_url: https://etherscan.io/address/0x23ecfac00a2caf3958cc710e84a27006bce8e6e3#code
  proxy_of: '0x23ecfac00a2caf3958cc710e84a27006bce8e6e3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x23ecfac00a2caf3958cc710e84a27006bce8e6e3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x23ecfac00a2caf3958cc710e84a27006bce8e6e3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x23ecfac00a2caf3958cc710e84a27006bce8e6e3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl-permit
  source: '0x23ecfac00a2caf3958cc710e84a27006bce8e6e3'
  file: lib/tenbin-contracts/src/StakedAsset.sol
  line: 70
  has: ERC20PermitUpgradeable,
  says: StakedAsset inherits the OpenZeppelin permit
  for:
  - what
- id: staking
  source: '0x23ecfac00a2caf3958cc710e84a27006bce8e6e3'
  file: lib/tenbin-contracts/src/StakedAsset.sol
  line: 34
  has: Allows staking an asset token for a staking token
  says: the vault holds assets that stakers deposited
  for:
  - whose
- id: initialized
  storage: '0xa29d6c1f453d1bc709c829c29c5956b1c5de2bbf'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy has been initialized
  for:
  - what
- id: name
  call: '0xa29d6c1f453d1bc709c829c29c5956b1c5de2bbf'
  fn: name()(string)
  args: []
  is: Staked Tenbin Pyrite
  says: the token at this address is Staked Tenbin Pyrite
  for:
  - project
  - what
- id: supply
  call: '0xa29d6c1f453d1bc709c829c29c5956b1c5de2bbf'
  fn: totalSupply()(uint256)
  args: []
  is: 1000000000000000
  says: 0.001 stPYR shares exist
  for:
  - evidence-2
- id: held
  call: '0x6dbe635c3aa75ea4c75595177edc97b135ded5df'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa29d6c1f453d1bc709c829c29c5956b1c5de2bbf'
  is: 1000000000000000
  says: the vault holds 0.001 tPYR, its staked asset
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a29d6c1f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staked Tenbin Pyrite (stPYR) proxy running StakedAsset: OpenZeppelin ECDSA-only permit; approve by
    direct call still works. PQ-19 migration notice, INFORMATIONAL; the vault holds 0.001 tPYR. Refuter agreed;
    no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; ECDSA-only permit with a direct approve, a PQ-19 migration notice at INFORMATIONAL."
  claims: "53ee9e1c55ea4f876aabccc96ae6cd946e72e87b87df6b2e2e85bd3968165f73"
related: []
---

## What happens

Staked Tenbin Pyrite (stPYR) is a staking vault token whose holders can grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x23ecfac00a2caf3958cc710e84a27006bce8e6e3#code) recovers the signer with ECDSA and requires the owner; approve sets the same allowance with no signature.
- At the block the [vault](https://etherscan.io/address/0xa29d6c1f453d1bc709c829c29c5956b1c5de2bbf) holds 0.001 tPYR and 0.001 stPYR shares exist.

## Reviewer notes

### Mechanism

The proxy delegates to StakedAsset, which inherits OpenZeppelin ERC20PermitUpgradeable (StakedAsset.sol line 70). permit (ERC20PermitUpgradeable.sol lines 47-70) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 64), reverts unless it equals owner (line 65) and then calls _approve. ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas, so no fixed gas amount is involved. Under EIP-8151 a holder whose account has real code recovers to nothing, ECDSA.recover reverts, and permit fails for that holder; approve (ERC20Upgradeable.sol lines 143-147) sets the caller's allowance with no signature, so the same act stays open by a direct call. StakedAsset itself has no other signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither StakedAsset nor its OpenZeppelin bases call isValidSignature.
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin, which forwards all remaining gas.
- Ruled out: an unused address: the proxy is initialized (OpenZeppelin initializable slot is 1) and answers name() with Staked Tenbin Pyrite; the implementation disables its own initializers.
- Ruled out: a signature checked later by another party: permit only sets an allowance the owner can also set or revoke with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
