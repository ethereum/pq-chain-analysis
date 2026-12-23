---
id: buckv2-db13997f-signed-shortcut-lost
format: 2
title: Buck holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: 'Migration notice: permit checks the signer with ECDSA only; approve by a direct call stays open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb13997f4d83ef343845d0baeb27d1173df8c224'
  name: BuckV2
  code: verified
  code_url: https://etherscan.io/address/0x223de9a74547edee200772248ee4b703d8a774a6#code
  proxy_of: '0x223de9a74547edee200772248ee4b703d8a774a6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x376269214bb78b3d4f31d17600499b439c1acb4b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not a signed permit, before moving their account to real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x223de9a74547edee200772248ee4b703d8a774a6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x223de9a74547edee200772248ee4b703d8a774a6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x223de9a74547edee200772248ee4b703d8a774a6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value)
  says: approve is a plain function the holder calls directly
  for:
  - action
  - justification
  - what
- id: impl
  storage: '0xdb13997f4d83ef343845d0baeb27d1173df8c224'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000223de9a74547edee200772248ee4b703d8a774a6'
  says: the EIP-1967 implementation slot names BuckV2
  for:
  - proxy_of
  - upgradeable
- id: owner
  call: '0xdb13997f4d83ef343845d0baeb27d1173df8c224'
  fn: owner()(address)
  is: '0x376269214bB78b3D4f31d17600499b439c1aCB4b'
  says: the owner at the block
  for:
  - admin
- id: upg
  source: '0x223de9a74547edee200772248ee4b703d8a774a6'
  file: src/token/BuckV2.sol
  line: 546
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner can upgrade
  for:
  - admin
  - upgradeable
- id: name
  call: '0xdb13997f4d83ef343845d0baeb27d1173df8c224'
  fn: name()(string)
  is: Buck
  says: the token name
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-db13997f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers the signer with ECDSA only, no ERC-1271
    branch; approve stays a direct call.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:66) recovers via ecrecover with no ERC-1271 branch; approve (ERC20Upgradeable.sol:155) is not overridden or paused in BuckV2; PQ-19 fits."
  claims: "6d72f89daf00ad1cb9a66cc7c103b8daa37f07f9d5f4649483ed95b6f78ac68a"
related: []
---

## What happens

Buck lets a holder approve a spender by signing a permit; the contract recovers the signer with ECDSA and never asks the holder's account. A holder whose account takes real code can no longer use permit. An EIP-7702 delegation keeps working. The holder can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0x223de9a74547edee200772248ee4b703d8a774a6#code) accepts the signature only if ECDSA recovers the owner.

## Reviewer notes

### Mechanism

The proxy delegates to BuckV2, which inherits ERC20PermitUpgradeable. permit (line 66) calls ECDSA.recover and requires the result to equal owner; ECDSA.recover uses the ecrecover precompile (line 142). There is no ERC-1271 branch. After EIP-8151 a holder with real code recovers nothing, so permit reverts for that holder. approve (a direct call by the holder) is unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: permit has none (lines 56-72).
- Ruled out: Other signature use in BuckV2: only the inherited permit recovers a signature (grep of the verified source for recover/ecrecover shows no other call).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
