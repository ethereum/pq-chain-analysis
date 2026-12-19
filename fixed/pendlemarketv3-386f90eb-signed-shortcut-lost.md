---
id: pendlemarketv3-386f90eb-signed-shortcut-lost
format: 2
title: Pendle LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x386f90eb964a477498b528a39d9405e73ed4032b'
  name: PendleMarketV3
  label: 'Pendle: PENDLE-LPT Token 21'
  code: verified
  code_url: https://etherscan.io/address/0x386f90eb964a477498b528a39d9405e73ed4032b#code
  copies: 56
  family: f5de3da90395f9e73b31374708e9ddcd
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: set allowances with approve, not permit, once your account takes real code; an EIP-7702 delegation
  keeps permit.'
evidence_level: source
checks:
- id: permit-recover
  source: '0x386f90eb964a477498b528a39d9405e73ed4032b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the named owner, and approves on the owner's behalf
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x386f90eb964a477498b528a39d9405e73ed4032b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x386f90eb964a477498b528a39d9405e73ed4032b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: expiry
  call: '0x386f90eb964a477498b528a39d9405e73ed4032b'
  fn: expiry()(uint256)
  args: []
  is: '1727308800'
  says: the market's expiry is 2024-09-26 00:00 UTC
  for:
  - what
- id: expired
  call: '0x386f90eb964a477498b528a39d9405e73ed4032b'
  fn: isExpired()(bool)
  args: []
  is: 'true'
  says: the market is expired at the block
  for:
  - what
- id: supply
  call: '0x386f90eb964a477498b528a39d9405e73ed4032b'
  fn: totalSupply()(uint256)
  args: []
  is: '2143126607863000603'
  says: LP tokens are still held by holders at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-386f90eb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: the Pendle LP token''s permit is ECDSA-only with no expiry check,
    so a holder whose account takes real code loses permit but keeps approve. Author and refuter agree; verify_card
    accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:49-52) requires ECDSA.recover == owner with no ERC-1271 or expiry check; approve (PendleERC20.sol:129-133) stays open by direct call"
  claims: "36469f8af742c84b26cbb4259f407ed0aad476a0d305ab2a4ca0c33d262be32a"
related: []
---

## What happens

This Pendle market's LP token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve by a direct call stays open. The market expired on 26 September 2024, but permit has no expiry check.

## Evidence

- [permit](https://etherscan.io/address/0x386f90eb964a477498b528a39d9405e73ed4032b#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x386f90eb964a477498b528a39d9405e73ed4032b#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

PendleMarketV3 inherits PendleERC20Permit. permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (which calls ecrecover, ECDSA.sol line 139), requires signer == owner and calls _approve(owner, spender, value). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the require fails and only the signed approval is lost. approve (PendleERC20.sol, lines 129-133) sets _allowances[msg.sender][spender] directly. Nothing in permit depends on the market's expiry, which passed at timestamp 1727308800; 2.14 LP tokens remain in supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 56 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit recovers with ECDSA only and has no isValidSignature call (PendleERC20Permit.sol, lines 34-53).
- Ruled out: a rated issue that breaks by itself: the recovery goes through Solidity's ecrecover with all remaining gas, no fixed gas amount; the family lists no replays.
- Ruled out: a signature another party holds and relies on later: a permit is used in the same transaction that submits it; the holder can also re-approve or revoke directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
