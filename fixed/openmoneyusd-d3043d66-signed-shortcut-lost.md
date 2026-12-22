---
id: openmoneyusd-d3043d66-signed-shortcut-lost
format: 2
title: omUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3043d66afe00344c115f7f81d18277c5c718ff8'
  name: OpenMoneyUSD
  code: verified
  code_url: https://etherscan.io/address/0xc188072580539c3ba1bff349ac6cf60b32c8c15a#code
  proxy_of: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc0327a7e5c432dbdadf3c4b74f744b478531c9f0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xd3043d66afe00344c115f7f81d18277c5c718ff8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c188072580539c3ba1bff349ac6cf60b32c8c15a'
  says: the proxy runs the OpenMoneyUSD implementation
  for:
  - what
- id: name
  call: '0xd3043d66afe00344c115f7f81d18277c5c718ff8'
  fn: name()(string)
  is: OpenMoney USD
  says: the token at this address is OpenMoney USD
  for:
  - what
- id: supply
  call: '0xd3043d66afe00344c115f7f81d18277c5c718ff8'
  fn: totalSupply()(uint256)
  is: '39672496398'
  says: the token has a supply held by its users at this address
  for:
  - what
  - whose
- id: permit-fn
  selector: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  has: 0b135d3f
  absent: true
  says: the implementation holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc188072580539c3ba1bff349ac6cf60b32c8c15a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d3043d66, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: omUSD proxy (OpenMoneyUSD implementation 0xc1880725): permit uses OpenZeppelin ECDSA against
    the holder, with no ERC-1271 path in any form; approve by direct call stays open. INFORMATIONAL PQ-19 migration
    notice. The proxy is in use with a supply of 39,672,496,398 base units (6 decimals). Project left empty: no
    verified line names the team. Author, refuter and card check agree; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable:66-67); approve sets the caller's allowance (ERC20Upgradeable:155-157); no 1626ba7e, 0b135d3f or 20c13b0b in the code"
  claims: "43c9e8a7f1f6712443128117532ff40db96530ab8a70f50b4b1de05b489d0b03"
related: []
---

## What happens

The OpenMoney USD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc188072580539c3ba1bff349ac6cf60b32c8c15a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc188072580539c3ba1bff349ac6cf60b32c8c15a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to the OpenMoneyUSD implementation (EIP-1967 slot). permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA on line 66 and requires it to equal the holder on line 67 before setting the allowance. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance. Nothing in the code asks the holder's account: no isValidSignature selector (final, OpenZeppelin 5.6 shifted form, or legacy) is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: 1626ba7e, 0b135d3f and 20c13b0b are all absent from the implementation's code, and permit has no such branch.
- Ruled out: another signed function: OpenMoneyUSD.sol and the Axelar InterchainTokenStandard it inherits recover no signature; only permit calls ECDSA.recover.
- Ruled out: an unused implementation: this proxy points at 0xc188072580539c3ba1bff349ac6cf60b32c8c15a and has a supply of 39,672,496,398 base units (6 decimals); the implementation itself has a supply of 0.
- Ruled out: a failure with nobody migrating: permit calls the precompile through ECDSA.recover with all gas, so no fixed gas amount is involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
