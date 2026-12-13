---
id: otoken-0a1a1a10-signed-shortcut-lost
format: 2
title: USDai holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef'
  name: OToken
  project: usd-ai
  code: verified
  code_url: https://etherscan.io/address/0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392#code
  proxy_of: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ddf39c731377adcfa7f2a056ac60a8a81aadc3c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered signer must be the owner
  for:
  - evidence-1
- id: permit-approve
  source: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit approves the owner's tokens to the spender
  for:
  - what
  - whose
- id: approve-direct
  source: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef'
  fn: totalSupply()(uint256)
  is: '5569437557000000000000'
  says: 'the token has holders at this address: it is in use'
  for:
  - what
  - whose
- id: symbol
  call: '0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef'
  fn: symbol()(string)
  is: USDai
  says: the token's symbol is USDai
  for:
  - what
- id: team
  source: '0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392'
  file: src/omnichain/OToken.sol
  line: 15
  has: '@author USD.AI Foundation'
  says: the verified source names the USD.AI Foundation as its author
  for:
  - project
- id: not-paused
  call: '0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0a1a1a10, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDai proxy (OToken 1.1): permit is ECDSA-only with no ERC-1271 path, so holders whose accounts
    take real code lose it; direct approve still works and nothing breaks unless a holder migrates. LOW to INFORMATIONAL,
    PQ-19 migration notice. Project usd-ai from the @author line. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and requires signer==owner with no 1271 path, beside direct approve: PQ-19 fits; all checks ok at block 26438999, no duplicates"
  claims: "624cbc9e5cdd5d2a49de7520eaa576a21b83f6a15cc7a24ef1b0e43223378caa"
related: []
---

## What happens

The USDai token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. Once a holder's account takes real code, its permit signature no longer counts; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392#code) recovers the signer with ECDSA and requires it to be the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x24a92e28a8c5d8812dcfaf44bcb20cc0babd1392#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running OToken 1.1. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (line 66), reverts unless it equals the owner (lines 67-69) and calls _approve(owner, spender, value) (line 71). approve (ERC20Upgradeable.sol, lines 150-154) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; approve is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the implementation's code.
- Ruled out: an unused address: totalSupply is 5,569.437557 USDai at the block and the contract is not paused.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through ECDSA.recover; no fixed gas amount; no replays were listed for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
