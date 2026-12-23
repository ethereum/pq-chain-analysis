---
id: xbtc-b7c00000-signed-shortcut-lost
format: 2
title: xBTC permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approvals are lost after a holder moves to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7c00000bcdeef966b20b3d884b98e64d2b06b4f'
  name: xbtc
  code: verified
  code_url: https://etherscan.io/address/0x85e98e62232041e66377e94498168b219bc9cb99#code
  proxy_of: '0x85e98e62232041e66377e94498168b219bc9cb99'
  copies: 1
  upgradeable: 'yes'
  admin: '0x636feea1298dc339d4ac3a07532522141dfed02f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: impl
  storage: '0xb7c00000bcdeef966b20b3d884b98e64d2b06b4f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x85e98e62232041e66377e94498168b219bc9cb99'
  says: the proxy runs the xbtc implementation
  for:
  - notes
- id: name
  call: '0xb7c00000bcdeef966b20b3d884b98e64d2b06b4f'
  fn: name()(string)
  is: OKX Wrapped BTC
  says: the token's name at the block
  for:
  - what
- id: permit-recover
  source: '0x85e98e62232041e66377e94498168b219bc9cb99'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x85e98e62232041e66377e94498168b219bc9cb99'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x85e98e62232041e66377e94498168b219bc9cb99'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb7c00000bcdeef966b20b3d884b98e64d2b06b4f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no xBTC exists at the block
  for:
  - what
- id: paused
  call: '0xb7c00000bcdeef966b20b3d884b98e64d2b06b4f'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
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
- who: r-b7c00000, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: xBTC proxy: permit checks only deadline, nonce and an ECDSA signer equal to the owner,
    no ERC-1271; approve stays open; supply 0, not paused. PQ-19 INFORMATIONAL. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA-recovered address to equal owner, no ERC-1271; approve is direct; supply 0 and not paused at the block"
  claims: "d108ea8cdcd64f2bb488a556fde296e1ee095f47a41d894b964b260db9204156"
related: []
---

## What happens

The OKX Wrapped BTC (xBTC) token lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it working. Its supply is zero and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x85e98e62232041e66377e94498168b219bc9cb99#code) requires the ECDSA-recovered address to equal the owner; approve sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation slot names 0x85e98e62 (xbtc). permit (ERC20PermitUpgradeable, lines 47-70) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 148) and reverts unless it equals owner, then calls _approve. No ERC-1271 path exists. Under EIP-8151 an owner whose account holds real code recovers to nothing, so permit reverts for it. approve (ERC20Upgradeable lines 143-146) sets the caller's allowance directly. Guards on the signed path: only the deadline and the nonce; permit has no whenNotPaused and the deny list is checked only in _update (transfers), not in _approve. At the block paused() is false and totalSupply() is 0, so no holder exists yet; mint is MINTER_ROLE-only to the authorized receiver.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 47-70 of ERC20PermitUpgradeable).
- Ruled out: a rated issue under EIP-8151 alone: the recovery gets all gas through Solidity's ecrecover, and nothing here checks a signature another party already acted on.
- Ruled out: a closed path: paused() is false at the block and permit carries no pause or role guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
