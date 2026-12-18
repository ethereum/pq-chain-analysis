---
id: spaceway-c3746bd9-signed-shortcut-lost
format: 2
title: SpaceWay token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost; a holder with real code still approves directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3746bd9d09061de3b1793fadaa7f54ef49ea604'
  name: SpaceWay
  code: verified
  code_url: https://etherscan.io/address/0xada288a38c0d54132746f21063c7c79dc4bb8f86#code
  proxy_of: '0xada288a38c0d54132746f21063c7c79dc4bb8f86'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; they keep approving spenders with approve.
evidence_level: source
checks:
- id: permit-recover
  source: '0xada288a38c0d54132746f21063c7c79dc4bb8f86'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xada288a38c0d54132746f21063c7c79dc4bb8f86'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0xada288a38c0d54132746f21063c7c79dc4bb8f86'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xada288a38c0d54132746f21063c7c79dc4bb8f86'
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
- id: supply
  call: '0xc3746bd9d09061de3b1793fadaa7f54ef49ea604'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000000000'
  says: the proxy is initialized and its token is in circulation
  for:
  - what
- id: symbol
  call: '0xc3746bd9d09061de3b1793fadaa7f54ef49ea604'
  fn: symbol()(string)
  is: SPWAY
  says: the token's symbol is SPWAY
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
- who: r76-c3746bd9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; SpaceWay proxy (2,000,000,000 SPWAY) permit is ECDSA only, approve
    direct; live. Added by reader-76 step 5 (implementation 0xada288a3). Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and requires the owner (ECDSA only, no 1271), approve direct; live proxy with supply 2e9 SPWAY"
  claims: "fe4f9fb18abc51c52889eaf09c1056401e098cef23db754f4850d7212a25c125"
related: []
---

## What happens

SpaceWay (SPWAY) is an ERC-20 token whose permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xada288a38c0d54132746f21063c7c79dc4bb8f86#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The proxy delegates to SpaceWay (EIP-1967 slot). permit (ERC20PermitUpgradeable.sol, lines 47-70) hashes the EIP-712 permit, calls ECDSA.recover, which uses ecrecover (ECDSA.sol line 190), reverts with ERC2612InvalidSigner when the recovered address is not owner, else calls _approve(owner, spender, value). approve (ERC20Upgradeable.sol, lines 143-147) sets the same allowance for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; approve still works. The token is initialized: totalSupply is 2,000,000,000 SPWAY at the block. Upgrades are gated by UPGRADER_ROLE (Spway.sol line 41).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the implementation's sources contain no isValidSignature.
- Ruled out: an unused implementation: this address is the initialized proxy (totalSupply 2e27, name SpaceWay), not the implementation 0xada288a3.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to ecrecover, so no fixed gas amount; the signature is checked when it is used, not later on behalf of another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
