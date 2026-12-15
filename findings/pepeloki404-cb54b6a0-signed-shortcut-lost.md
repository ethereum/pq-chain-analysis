---
id: pepeloki404-cb54b6a0-signed-shortcut-lost
format: 2
title: PLOKI holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed approvals; approving directly still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  name: PepeLoki404
  code: verified
  code_url: https://etherscan.io/address/0xcb54b6a092751ff64b98c52fc627f867caae787b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2122492c2d217be380f1ab4fc1f2e39ab5a3b210'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell PLOKI holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  file: https://github.com/Pandora-Labs-Org/erc404/blob/main/contracts/ERC404.sol
  line: 307
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the permit with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  file: https://github.com/Pandora-Labs-Org/erc404/blob/main/contracts/ERC404.sol
  line: 331
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: the recovered address must equal the token owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  file: https://github.com/Pandora-Labs-Org/erc404/blob/main/contracts/ERC404.sol
  line: 163
  has: allowance[msg.sender][spender_] = value;
  says: approve sets the caller's own ERC-20 allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  file: https://github.com/Pandora-Labs-Org/erc404/blob/main/contracts/ERC404.sol
  lines:
  - 294
  - 295
  has: revert PermitDeadlineExpired();
  says: permit's time guard is the deadline in each signed permit
  for:
  - what
- id: no-1271
  bytecode: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  has: 20c13b0b
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  fn: pause()
  absent: true
  says: the contract has no pause function
  for:
  - what
- id: no-paused
  selector: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  fn: paused()
  absent: true
  says: the contract has no paused flag
  for:
  - what
- id: name
  call: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  fn: name()(string)
  is: 404 PEPE LOKI
  says: the token's name on chain is 404 PEPE LOKI
  for:
  - what
- id: symbol
  call: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  fn: symbol()(string)
  is: PLOKI
  says: the token's symbol on chain is PLOKI
  for:
  - action
- id: supply
  call: '0xcb54b6a092751ff64b98c52fc627f867caae787b'
  fn: erc20TotalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 tokens exist at the block, so the permit path has holders to serve
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cb54b6a0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice, INFORMATIONAL (study had LOW): PepeLoki404 ERC404 permit ECDSA-only, approve
    is the direct twin; 10,000 PLOKI held by two EOAs, owner live. Refuter agrees.'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ecrecover and requires owner_ (ERC404.sol:307,331), approve sets allowance[msg.sender] (163); no ERC-1271 or pause, per-signature deadline only; no other card for this address."
  claims: "aee8633a85de4dc49e2d9c533e79f9bff41adde0e07b0d4564ac39c76c6a2d89"
related: []
---

## What happens

The 404 Pepe Loki token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Permit is live: it has no pause, only each signature's own deadline.

## Evidence

- [permit](https://etherscan.io/address/0xcb54b6a092751ff64b98c52fc627f867caae787b#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

permit (Pandora ERC404.sol, lines 285-340) checks the deadline (294-296), refuses values in the ERC-721 id range and the zero spender, recovers the signer with ecrecover (307) and requires it to be non-zero and equal to owner_ (331), then sets allowance[owner_][spender_] (335). There is no ERC-1271 branch. approve (135-168) sets allowance[msg.sender][spender_] for an ERC-20 amount (163), or getApproved for an ERC-721 id the caller owns, from a direct call; the ERC-721 side has no signed path. PepeLoki404 adds only owner setters for the whitelist and metadata. Supply at the block is 10,000 tokens (1e22 units, 18 decimals), 4 ERC-721s minted; the owner is an EOA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a pause or switch that closes permit: no pause() or paused() selector; owner functions are setWhitelist and metadata setters only.
- Ruled out: zero supply: erc20TotalSupply is 1e22 at the block, so holders exist.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards the available gas; the dossier lists no replay.
- Ruled out: a signature held by another party and checked later: a permit is used in the same call that sets the allowance.
- Ruled out: value: the address holds no ETH and no priced token; whose is left empty as the card has nothing to describe.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
