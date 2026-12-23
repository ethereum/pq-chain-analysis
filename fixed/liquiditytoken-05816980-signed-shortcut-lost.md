---
id: liquiditytoken-05816980-signed-shortcut-lost
format: 2
title: LP token holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops only for a holder that moves its own account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05816980faec123deae7233326a1041f372f4466'
  name: LiquidityToken
  code: verified
  code_url: https://etherscan.io/address/0x083c322ada898f880a1d0a959a6e69081b82e5bc#code
  proxy_of: '0x083c322ada898f880a1d0a959a6e69081b82e5bc'
  copies: 13
  family: 662d00162268c6797621d57722d9ef58
  admin: '0x5287e8915445aee78e10190559d8dd21e0e9ea88'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; a 7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x05816980faec123deae7233326a1041f372f4466'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x05816980faec123deae7233326a1041f372f4466'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit approves only when the recovered signer is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-only
  source: '0x05816980faec123deae7233326a1041f372f4466'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover and asks no ERC-1271 contract
  for:
  - notes
- id: approve-direct
  source: '0x05816980faec123deae7233326a1041f372f4466'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the same allowance for the caller by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271-absent
  bytecode: '0x083c322ada898f880a1d0a959a6e69081b82e5bc'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: erc1271-shifted-absent
  bytecode: '0x083c322ada898f880a1d0a959a6e69081b82e5bc'
  has: 2c4d74fc
  absent: true
  says: nor the selector shifted left one bit
  for:
  - what
- id: clone-code
  bytecode: '0x05816980faec123deae7233326a1041f372f4466'
  has: 363d3d373d3d3d363d73083c322ada898f880a1d0a959a6e69081b82e5bc5af43d82803e903d91602b57fd5bf3
  says: the address is a minimal clone that delegates every call to the LiquidityToken implementation
  for:
  - notes
- id: initialized
  storage: '0x05816980faec123deae7233326a1041f372f4466'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone was initialized at its own address
  for:
  - notes
- id: supply
  call: '0x05816980faec123deae7233326a1041f372f4466'
  fn: totalSupply()(uint256)
  is: '10044249'
  says: the clone has tokens in circulation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-05816980, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1167 clone of LiquidityToken, initialized at its own address (supply 10,044,249): permit
    checked by ECDSA only, approve the twin, live. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness.
    Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and must equal the owner (66-67), approve direct; clone initialized with supply; no ERC-1271 selector"
  claims: "d730c0933fc8e2fc46a672e32ee73537f0b8921ad3c51b8dd05b286065f0bc02"
related: []
---

## What happens

This LP token lets a holder grant an allowance by a signed permit, which it checks with ECDSA and never asks the holder's account. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open to every holder.

## Evidence

- [permit](https://etherscan.io/address/0x05816980faec123deae7233326a1041f372f4466#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

The address is a minimal (EIP-1167) clone whose code delegates to the LiquidityToken implementation. permit (ERC20PermitUpgradeable, OpenZeppelin 5.1, lines 49-72) rejects an expired deadline, hashes the request with the holder's next nonce, recovers the signer with ECDSA.recover (line 66) and approves only if it equals the owner named in the call (line 67). ECDSA.recover calls ecrecover alone (ECDSA.sol line 148). approve (ERC20Upgradeable lines 150-154) sets the same allowance for the caller. The clone was initialized at its own address (initializer slot 1, supply 10044249), so permit is live: its only guards are the signer's deadline and nonce, and there is no pause.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code has neither the isValidSignature selector nor its shifted form, and ECDSA.recover only calls ecrecover.
- Ruled out: a contract-wide guard that could make permit dormant: permit checks only the signer's deadline and per-holder nonce; no pause or flag exists in the source.
- Ruled out: not in use here: the address is a clone initialized at its own address with 10044249 tokens in circulation, not the bare implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
