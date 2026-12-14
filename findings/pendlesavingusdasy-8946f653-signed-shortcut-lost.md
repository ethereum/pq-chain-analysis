---
id: pendlesavingusdasy-8946f653-signed-shortcut-lost
format: 2
title: Pendle SY-sUSDa holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8946f653aed1af1f82a8de6d7f54088afff5a14e'
  name: PendleSavingUSDASY
  code: verified
  code_url: https://etherscan.io/address/0x4464fb1316b32cb71fa344973238245f4c32b1ec#code
  proxy_of: '0x4464fb1316b32cb71fa344973238245f4c32b1ec'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit
  source: '0x4464fb1316b32cb71fa344973238245f4c32b1ec'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the holder before approving
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4464fb1316b32cb71fa344973238245f4c32b1ec'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x4464fb1316b32cb71fa344973238245f4c32b1ec'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 55
  - 60
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens in and mint shares to them
  for:
  - whose
- id: symbol
  call: '0x8946f653aed1af1f82a8de6d7f54088afff5a14e'
  fn: symbol()(string)
  is: SY-sUSDa
  says: the proxy answers as the SY-sUSDa token
  for:
  - what
- id: supply
  call: '0x8946f653aed1af1f82a8de6d7f54088afff5a14e'
  fn: totalSupply()(uint256)
  is: '46179547822646426375962'
  says: 46,179.55 SY-sUSDa shares are held by users at the block
  for:
  - whose
- id: held
  call: '0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8946f653aed1af1f82a8de6d7f54088afff5a14e'
  is: '46179547822646426375962'
  says: the proxy holds 46,179.55 sUSDa, equal to the shares outstanding
  for:
  - whose
- id: live
  call: '0x8946f653aed1af1f82a8de6d7f54088afff5a14e'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8946f653, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-sUSDa proxy in use: permit accepts only an ECDSA signer equal to the holder, no ERC-1271;
    approve needs no signature and is not blocked by pause. PQ-19 migration notice, INFORMATIONAL; holds 46,179.55
    sUSDa (unpriced), equal to shares outstanding, so whose is users. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; ECDSA-only permit with a direct approve, a PQ-19 migration notice at INFORMATIONAL."
  claims: "e05a915f0adb82c73cdd8e83fc424f9c8be517251077300e6ee882f0b39804ac"
related: []
---

## What happens

Pendle's SY-sUSDa token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4464fb1316b32cb71fa344973238245f4c32b1ec#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4464fb1316b32cb71fa344973238245f4c32b1ec#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation is PendleSavingUSDASY (SY-sUSDa). permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 Permit hash, recovers the signer with ECDSA.recover and requires signer == owner before _approve. There is no ERC-1271 branch. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's allowance directly, so the act stays open to a holder whose account has real code (it can send its own transaction under EIP-8141). The recovery forwards all gas, so nothing breaks with nobody migrating. At the block the token is initialized and live: totalSupply is 46,179.55 SY-sUSDa, paused() is false, and the proxy holds the same amount of sUSDa, which backs the shares minted to depositors (SYBaseUpg.sol, lines 55-60) and is paid out on redeem.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (PendleERC20PermitUpg.sol, lines 36-55).
- Ruled out: an unused implementation: this is the proxy users call; totalSupply is 46,179.55 tokens and paused() is false at the block.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: value: value.usd is 0 because sUSDa is not a priced token; the proxy holds 46,179.55 sUSDa backing users' shares.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
