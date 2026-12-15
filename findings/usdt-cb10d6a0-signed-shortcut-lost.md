---
id: usdt-cb10d6a0-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0xcb10d6a0ef1877ad93ea3325a056666181cef230#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1622e3e5f1e4655525b81b3fb5d0bcee1b0a5dcd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, the owner first, that permit stops once their account takes real code; a direct approve call
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit(
  says: the token has permit
  for:
  - what
- id: approve-fn
  source: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the token has a direct approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: custom
  source: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  file: FINAL.sol
  line: 5
  has: USDT-like ERC20 (custom token, NOT the official USDT)
  says: the verified source calls itself a custom token, not the official USDT
  for:
  - what
- id: no-1271
  bytecode: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: name()(string)
  is: Tether USD
  says: the token's name on chain
  for:
  - what
- id: symbol
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol on chain
  for:
  - what
- id: supply
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: totalSupply()(uint256)
  is: 2000000000000000
  says: the token has a supply of 2,000,000,000 tokens at the block
  for:
  - notes
- id: cap
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: maxSupply()(uint256)
  is: 2000000000000000
  says: the cap equals the supply
  for:
  - notes
- id: paused
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: paused()(bool)
  is: false
  says: transfers are not paused
  for:
  - notes
- id: minting
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: mintingEnabled()(bool)
  is: true
  says: minting is enabled
  for:
  - notes
- id: owner
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: owner()(address)
  is: '0x1622e3e5f1e4655525b81b3fb5d0bcee1b0a5dcd'
  says: the owner at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x1622e3e5f1e4655525b81b3fb5d0bcee1b0a5dcd'
  is: 35
  says: the owner account has sent 35 transactions
  for:
  - notes
- id: owner-code
  code: '0x1622e3e5f1e4655525b81b3fb5d0bcee1b0a5dcd'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-bal
  call: '0xcb10d6a0ef1877ad93ea3325a056666181cef230'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1622e3e5f1e4655525b81b3fb5d0bcee1b0a5dcd'
  is: 1990060612000000
  says: the owner holds 1,990,060,612 tokens, about 99.5% of the supply
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cb10d6a0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice, INFORMATIONAL (study had LOW): token named Tether USD/USDT (self-declared not
    the official one), OZ v5 permit ECDSA-only, approve the direct twin; supply at cap, owner live holds 99.5%,
    other holders exist. Refuter agrees.'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers with ECDSA and reverts unless signer == owner (ERC20Permit.sol:59-62), with no ERC-1271 selector; direct approve (ERC20.sol:120) is ungated, so PQ-19 fits; no duplicate."
  claims: "ab77e47e81f916751b598ba5d8ffb189fb66c231297f252c006fbe161faa6692"
related: []
---

## What happens

This token, named Tether USD (USDT) on chain, is a custom token, not Tether's own. A holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xcb10d6a0ef1877ad93ea3325a056666181cef230#code) recovers the signer with ECDSA and reverts unless it equals the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xcb10d6a0ef1877ad93ea3325a056666181cef230#code) lets a holder set an allowance by its own call, without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65, OpenZeppelin v5) checks the deadline, builds the EIP-712 digest with the holder's nonce, calls ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument; on a match it sets the allowance. ECDSA.recover uses the ecrecover builtin with all remaining gas. Under EIP-8151 a holder whose account has real code recovers nothing and permit reverts; an EIP-7702 delegated account still recovers. Neither ERC-1271 selector is in the runtime code. approve (ERC20.sol, line 120) sets the same allowance on the holder's own call; neither approve nor permit is gated by the pause. The source's header comment calls it a custom USDT-like token, not the official USDT. State at the block: totalSupply and maxSupply are both 2,000,000,000 tokens (6 decimals); the owner can raise the cap with updateMaxSupply. owner() is 0x1622e3e5f1e4655525b81b3fb5d0bcee1b0a5dcd, an account without code that has sent 35 transactions; it holds 1,990,060,612 tokens (about 99.5%), so other accounts hold about 9,939,388. paused() is false and mintingEnabled() is true. The contract is not a proxy and has no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: OpenZeppelin ECDSA.recover uses the ecrecover builtin with all remaining gas.
- Ruled out: an unused address: totalSupply() is 2*10^15 base units at the block, and the contract is not a proxy or an implementation.
- Ruled out: a break with nobody migrating: the dossier lists no replays, recoveries or calls; permit fails only for a holder whose account has real code.
- Ruled out: another signed path: the contract's own source (FINAL.sol) has no signature check besides the inherited permit; mint, pause and the recovery functions are onlyOwner calls.
- Ruled out: a rated issue: the signature is the holder's own and is checked when given, never held by another party and re-checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
