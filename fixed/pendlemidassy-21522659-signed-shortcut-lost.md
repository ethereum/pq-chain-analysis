---
id: pendlemidassy-21522659-signed-shortcut-lost
format: 2
title: Midas share holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21522659c821c9f35be3815787287eaff2234f53'
  name: PendleMidasSY
  code: verified
  code_url: https://etherscan.io/address/0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d#code
  proxy_of: '0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d'
  copies: 2
  family: 04c8620e67df21d27383dd31d9f163fa
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to prepare direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d'
  file: '@pendle/v2-sy/contracts/core/erc20/PendleERC20PermitUpg.sol'
  lines:
  - 36
  - 55
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit verifies a deadline and holder signature before setting allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 132
  - 172
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the recovery precompile and rejects failed recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d'
  file: '@pendle/v2-sy/contracts/core/erc20/PendleERC20Upg.sol'
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d'
  file: '@pendle/v2-sy/contracts/core/erc20/PendleERC20Upg.sol'
  lines:
  - 272
  - 278
  has: _allowances[owner][spender] = amount;
  says: the shared allowance setter has address checks but no balance or pause guard
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: implementation
  storage: '0x21522659c821c9f35be3815787287eaff2234f53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f2ace3a61b83be3f053dd476e4d828ffd45fca2d'
  says: the proxy points to the implementation reviewed
  for:
  - notes
- id: name
  call: '0x21522659c821c9f35be3815787287eaff2234f53'
  fn: name()(string)
  is: SY Midas mFARM
  says: the proxy exposes this share token name
  for:
  - notes
- id: supply
  call: '0x21522659c821c9f35be3815787287eaff2234f53'
  fn: totalSupply()(uint256)
  is: 0
  says: the share supply is zero at the block
  for:
  - notes
- id: pause
  call: '0x21522659c821c9f35be3815787287eaff2234f53'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: direct-call
  call: '0x21522659c821c9f35be3815787287eaff2234f53'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a read-only direct approval succeeds through the proxy
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-21522659, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PendleMidasSY proxy inherits permit and approve through the same allowance writer without the transfer
    pause hook. Pinned metadata and direct approval identify the execution address; zero supply does not gate approval
    creation. PQ-19 INFORMATIONAL depends on holder migration; prepare direct approve. No corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy target matches the inherited permit and approve paths; both reach the same allowance writer without the transfer pause hook or supply gate."
  claims: "45d6d6a5e93d04de7581d05598a7287ad6bd0a9f70682ca9ae38cbfa19437334"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy target matches the inherited permit and approve paths; both reach the same allowance writer without the transfer pause hook or supply gate."
  claims: "45d6d6a5e93d04de7581d05598a7287ad6bd0a9f70682ca9ae38cbfa19437334"
related: []
---

## What happens

This share token accepts signed approvals through permit. Under EIP-8151, holders whose accounts take real code lose permit but retain direct approve calls; EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d#code) recovers the holder's signature before setting its allowance.
- [approve](https://etherscan.io/address/0xf2ace3a61b83be3f053dd476e4d828ffd45fca2d#code) sets the caller's allowance without checking a signature.

## Reviewer notes

### Mechanism

The proxy's implementation slot points to PendleMidasSY. SYBaseUpg inherits PendleERC20PermitUpg. permit checks the deadline, consumes the holder's nonce, hashes the permit domain and fields, recovers via ECDSA, compares to the supplied holder, and calls _approve. ECDSA rejects failed recovery. approve instead passes _msgSender() to the same _approve, which checks the addresses and writes allowance. Neither approval path calls the transfer pause hook. At the block name() is SY Midas mFARM, totalSupply() is 0 and paused() is false; a share balance is not required to set an allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: the complete permit path uses ECDSA.recover with no alternate contract-signature branch.
- Ruled out: Own-signature-only exit: direct approve reaches the same allowance write without recovery.
- Ruled out: Signature rechecked after reliance: this permit checks and applies an allowance in the same call.
- Ruled out: Wrong implementation: the pinned proxy slot matches the source reviewed here.
- Ruled out: No replay is supplied in the dossier; no executed EIP-8151 result or sender-gas finding is claimed. The recovery is a Solidity ecrecover call rather than a literal capped-gas assembly call.
- Ruled out: Zero share supply does not close permit or approve: neither checks supply. No claim is made that every asset balance is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
