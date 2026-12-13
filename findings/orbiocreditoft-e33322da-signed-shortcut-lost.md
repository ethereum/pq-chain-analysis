---
id: orbiocreditoft-e33322da-signed-shortcut-lost
format: 2
title: CREDIT holders lose permit approvals once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe33322da1380e61e5ae5dfb21e7f62924c73004c'
  name: OrbioCreditOFT
  code: verified
  code_url: https://etherscan.io/address/0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434#code
  proxy_of: '0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcfc826911eda47cfd19d83751e4cab9d74975574'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell CREDIT holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder, and only then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-override
  source: '0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434'
  file: src/OrbioCreditOFT.sol
  lines:
  - 59
  - 65
  has: ERC20PermitUpgradeable,
  says: the token inherits OpenZeppelin's permit, which its own contract does not override
  for:
  - what
- id: holders
  source: '0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434'
  file: src/OrbioCreditOFT.sol
  line: 27
  has: '- Any holder: ERC-20 and EIP-2612 permit as usual'
  says: permit is offered to every holder of the token
  for:
  - whose
- id: supply
  call: '0xe33322da1380e61e5ae5dfb21e7f62924c73004c'
  fn: totalSupply()(uint256)
  is: '9994975035'
  says: holders own 9,994.975035 CREDIT at the block, so the token is in use
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e33322da, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: Orbio Credit proxy runs the inherited OpenZeppelin permit (ECDSA only, empty
    recovery reverts), no ERC-1271 path; approve stays open. 9,994.98 CREDIT of holders. LOW to INFORMATIONAL; refuter
    agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: inherited OZ permit recovers by ECDSA, no 1271; approve open; live: only deadline and nonce guard it, no pause, supply at the block"
  claims: "01d2b4f912639541c2c567dc7e779c90cdfc6c3fd072c7cd4d17f09aaab4c601"
related: []
---

## What happens

This token lets a holder approve a spender by signing a permit, checked with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Approving by a direct call still works for that holder.

## Evidence

- [permit](https://etherscan.io/address/0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434#code) recovers the signer with ECDSA and reverts unless it is the holder.
- [approve](https://etherscan.io/address/0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to OrbioCreditOFT, which inherits OpenZeppelin's ERC20PermitUpgradeable. permit (lines 47-69) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover (line 64) and reverts with ERC2612InvalidSigner unless it equals owner (line 65), then calls _approve. There is no ERC-1271 branch. Neither OrbioCreditOFT nor any other base overrides permit or approve. The only guards on the signed path are the deadline and the per-holder nonce; there is no pause. approve (ERC20Upgradeable, lines 143-147) sets the caller's allowance directly. At the block the token has 9,994.975035 CREDIT in supply, held by its holders; the proxy itself holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch in permit: there is none (lines 47-69), and no contract in the source overrides permit or approve.
- Ruled out: a closed path: permit has no pause or flag, only the deadline and nonce, and the token has supply at the block, so it is in use.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover, so nothing here fails with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
