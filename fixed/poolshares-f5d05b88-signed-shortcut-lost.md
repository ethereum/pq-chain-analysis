---
id: poolshares-f5d05b88-signed-shortcut-lost
format: 2
title: Craftt pool share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works for
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5d05b88f857cbb359a39c1720eaf263bf08459a'
  name: PoolShares
  project: craftt
  code: verified
  code_url: https://etherscan.io/address/0x25e779fd6c1cf8537661eebcb8e365a2777970e9#code
  proxy_of: '0x25e779fd6c1cf8537661eebcb8e365a2777970e9'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdd59fba39ab0816966299eb3c953fb18e15b43f3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x25e779fd6c1cf8537661eebcb8e365a2777970e9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x25e779fd6c1cf8537661eebcb8e365a2777970e9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x25e779fd6c1cf8537661eebcb8e365a2777970e9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, called with all remaining gas
  for:
  - what
- id: approve
  source: '0x25e779fd6c1cf8537661eebcb8e365a2777970e9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: in-use
  call: '0xf5d05b88f857cbb359a39c1720eaf263bf08459a'
  fn: totalSupply()(uint256)
  is: '15000000'
  says: the proxy is initialized and has shares issued to holders
  for:
  - what
  - whose
- id: team
  source: '0x25e779fd6c1cf8537661eebcb8e365a2777970e9'
  file: contracts/pool/shares/PoolShares.sol
  line: 22
  has: Single share token for the Craftt LendingPool
  says: the verified source names Craftt's lending pool as the token's owner project
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f5d05b88, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the Craftt PoolShares proxy (verified) checks permit only
    with ECDSA.recover against the holder, with no ERC-1271 path; approve works directly. 15,000,000 base units
    issued. Relayed calls are checked in the ERC-2771 forwarder, judged elsewhere. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "872df546073fb0bd21c709795ff68d01bc5a19851d7dad10a988dfea1110a261"
related: []
---

## What happens

This share token of a Craftt lending pool lets a holder approve a spender with a permit signed by ECDSA. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x25e779fd6c1cf8537661eebcb8e365a2777970e9#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy runs PoolShares (OpenZeppelin ERC20PermitUpgradeable). permit (ERC20PermitUpgradeable.sol lines 47-70) hashes the EIP-712 permit, calls ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 190), and reverts unless the recovered address equals owner; then it sets the allowance. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert. approve (ERC20Upgradeable.sol lines 143-147) sets the same allowance for _msgSender() with no signature. At the block the proxy is initialized: pool() is set and totalSupply() is 15,000,000 (6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: delegateBySig: PoolShares overrides it to always revert (PoolShares.sol lines 287-296), so no signed delegation path exists.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: relayed calls through the ERC-2771 trusted forwarder 0x6cd956807d9e4ec85f184f03a136e5f80778871f: the signature is checked in that forwarder, another contract, not here; it is not judged in this card.
- Ruled out: an ERC-1271 path in permit: none, permit only compares the ECDSA-recovered address with owner (lines 64-67).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
