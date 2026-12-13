---
id: vnxctoken-34c9c643-signed-shortcut-lost
format: 2
title: VNX British Pound token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34c9c643becd939c950bb9f141e35777559817cb'
  name: VNXCToken
  code: verified
  code_url: https://etherscan.io/address/0xd1d7193ce1aa7808d577058f48ef8289fc2f81fc#code
  proxy_of: '0xd1d7193ce1aa7808d577058f48ef8289fc2f81fc'
  copies: 4
  family: 7c6428e6bae03e9085355192c27451cf
  upgradeable: 'yes'
  admin: '0x817f8afee1a758faf4492f4844b08dcb57658165'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving your account to real code.
evidence_level: source
checks:
- id: perm
  source: '0xd1d7193ce1aa7808d577058f48ef8289fc2f81fc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: require(signer == owner,
  says: permit requires the recovered signer to equal the holder
  for:
  - evidence-1
  - what
- id: rec
  source: '0xd1d7193ce1aa7808d577058f48ef8289fc2f81fc'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0xd1d7193ce1aa7808d577058f48ef8289fc2f81fc'
  file: project:/contracts/vnxc.sol
  lines:
  - 409
  - 412
  has: function approve(address _spender, uint256 _value) public whenNotPaused
  says: approve is a direct call needing no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x34c9c643becd939c950bb9f141e35777559817cb'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is zero at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34c9c643, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VNX British Pound (VGBP) token proxy: permit requires an ecrecover signer equal to the owner,
    no ERC-1271 path, direct approve stays open; supply is 0 and no calls in 90 days (dormant). PQ-19 INFORMATIONAL,
    was LOW; fix: approve directly before migrating. Refuter agreed; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover signer == owner (ERC20PermitUpgradeable.sol 71-72, ECDSA 139), no ERC-1271; approve (vnxc.sol 409-412) is direct; dormant state (supply 0) stated."
  claims: "fb9524d48efccc83fc4472e74b065626b95b73f75019027f3a85511e2fda9dbd"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSAUpgradeable.recover==owner (71-72); vnxc.sol approve 409-412 is direct; name VNX British Pound, symbol VGBP, supply 0, not paused"
  claims: "fb9524d48efccc83fc4472e74b065626b95b73f75019027f3a85511e2fda9dbd"
related: []
---

## What happens

VGBP lets a holder set an allowance by an ECDSA permit signature; it recovers the signer and requires it to equal the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Direct approve stays open. Total supply is 0 at the block.

## Evidence

- [permit](https://etherscan.io/address/0xd1d7193ce1aa7808d577058f48ef8289fc2f81fc#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 path.
- [approve](https://etherscan.io/address/0xd1d7193ce1aa7808d577058f48ef8289fc2f81fc#code) is a direct call that sets an allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol 71-72) calls ECDSAUpgradeable.recover (ecrecover, line 139) and requires signer == owner, then _approve. No isValidSignature call. The token's approve (vnxc.sol 409-412) needs only not paused and not frozen, so a migrated holder keeps the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 71-72).
- Ruled out: ecrecover gas: the recovery is in the library with no fixed gas.
- Ruled out: dossier shows no calls in the last 90 days and total supply is 0 at the block, so the token is dormant; the owner or minters could restart it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
