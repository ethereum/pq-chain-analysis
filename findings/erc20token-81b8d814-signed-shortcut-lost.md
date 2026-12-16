---
id: erc20token-81b8d814-signed-shortcut-lost
format: 2
title: OSD holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x81b8d8144b283f3f7088829de394d8f73ab7f015#code
  copies: 2
  family: 41fa6d7c5fd0b882d8fe3981cfb0b78b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve and delegate from the account itself, not permit or delegateBySig, once it moves to real code.
evidence_level: source
checks:
- id: name
  call: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  fn: name()(string)
  is: OpenScan DAO
  says: the token's name is OpenScan DAO
  for:
  - what
- id: symbol
  call: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  fn: symbol()(string)
  is: OSD
  says: the token's symbol is OSD
  for:
  - what
- id: paused
  call: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: permit-recover
  source: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns the zero address is treated as an invalid signature
  for:
  - what
- id: delegatebysig
  source: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 153
  - 160
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address it recovers with ECDSA
  for:
  - action
  - evidence-2
  - what
- id: approve
  source: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x81b8d8144b283f3f7088829de394d8f73ab7f015'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 134
  - 137
  has: address account = _msgSender();
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-81b8d814, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenScan DAO (OSD): permit and delegateBySig accept only the holder''s ECDSA signature (no ERC-1271);
    approve and delegate stay open; not paused. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "9ebcebbdf36e62cb776d58c4bdf7287af085cfdd8069e4808534cd05d3251aec"
related: []
---

## What happens

The OpenScan DAO token (OSD) lets a holder approve a spender by an ECDSA permit and delegate votes by an ECDSA signature. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working. The same holder can still call approve and delegate directly.

## Evidence

- [permit](https://etherscan.io/address/0x81b8d8144b283f3f7088829de394d8f73ab7f015#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- [delegateBySig](https://etherscan.io/address/0x81b8d8144b283f3f7088829de394d8f73ab7f015#code) delegates for the recovered signer; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) checks the deadline, recovers the signer of the EIP-712 permit with ECDSA.recover and reverts unless it equals owner, then calls _approve. delegateBySig (Votes.sol, lines 142-161) checks the expiry, recovers the signer, consumes its nonce and delegates its votes. ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol, lines 142-144), which is what EIP-8151 returns for an account with real code. Neither path asks the account through ERC-1271. approve (ERC20.sol, lines 132-136) and delegate (Votes.sol, lines 134-137) do the same acts for the caller with no signature. Guards on the signed paths: the deadline or expiry, the nonce; the pause flag gates only transfers (_update), not _approve or delegation, and paused() is false at the block. The token is not a proxy and has no owner; roles (admin, pauser, minter) cannot change the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the contract has no isValidSignature call (the ECDSA library is the only signature check).
- Ruled out: a path that breaks with nobody migrating: recovery goes through the precompile with all gas forwarded by Solidity's ecrecover, no fixed gas amount.
- Ruled out: a signature another party holds and checks later: a permit or delegation signature is used once, when submitted; the holder can always act directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
