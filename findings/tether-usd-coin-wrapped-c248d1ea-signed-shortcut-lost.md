---
id: tether-usd-coin-wrapped-c248d1ea-signed-shortcut-lost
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
  address: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  name: Tether_USD_Coin_Wrapped
  code: verified
  code_url: https://etherscan.io/address/0xc248d1ea863fdd815df60248f1358dee6e771ec7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc26cad1d2e52b5dad27de1ae5e0b96572329b05'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  file: ERC20Permit.sol
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  file: ERC20Permit.sol
  line: 44
  has: function permit(
  says: the token has permit
  for:
  - what
- id: approve-fn
  source: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  file: ERC20.sol
  line: 132
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the token has a direct approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: name()(string)
  is: Tether USD Coin Wrapped
  says: the token's name on chain
  for:
  - what
- id: symbol
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol on chain
  for:
  - what
- id: supply
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: totalSupply()(uint256)
  is: 1000000000000000
  says: the token has a supply at the block
  for:
  - notes
- id: paused
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: paused()(bool)
  is: false
  says: transfers are not paused
  for:
  - notes
- id: trading
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: tradingEnabled()(bool)
  is: true
  says: trading is open
  for:
  - notes
- id: owner
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: owner()(address)
  is: '0xdc26cad1d2e52b5dad27de1ae5e0b96572329b05'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xdc26cad1d2e52b5dad27de1ae5e0b96572329b05'
  is: 132
  says: the owner account has sent 132 transactions
  for:
  - notes
- id: pair-bal
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb8fdd6f707dbe9d05249e0af07378a518a6fe79'
  is: 185
  says: the Uniswap pair holds 185 base units of the token
  for:
  - notes
- id: owner-bal
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdc26cad1d2e52b5dad27de1ae5e0b96572329b05'
  is: 0
  says: the owner holds none of the supply
  for:
  - notes
- id: top-holder
  call: '0xc248d1ea863fdd815df60248f1358dee6e771ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52559324554f6bd73eb5365cdc91c45b99e92e4d'
  is: 742000000000000
  says: the largest holder holds 742,000,000 tokens, about 74% of the supply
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
- who: r-c248d1ea-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OZ v5 permit token (on-chain ''Tether USD Coin Wrapped''), ECDSA-only permit, direct approve;
    1e9 supply held by accounts other than the owner (largest ~74%); card revised to close the holders question;
    refuter agrees: INFORMATIONAL notice'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ECDSA.recover and reverts unless signer == owner (ERC20Permit.sol:61-64); approve (ERC20.sol:132) is the direct twin; no ERC-1271 selector; no other signed path or duplicate."
  claims: "915b3dd76c62ad97278301c4d8c33aa6d611ff848de1b3442cfc852b1331dd97"
related: []
---

## What happens

This token, named Tether USD Coin Wrapped (USDT) on chain, lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc248d1ea863fdd815df60248f1358dee6e771ec7#code) recovers the signer with ECDSA and reverts unless it equals the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xc248d1ea863fdd815df60248f1358dee6e771ec7#code) lets a holder set an allowance by its own call, without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67, OpenZeppelin v5) checks the deadline, builds the EIP-712 digest with the holder's nonce, calls ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument; on a match it sets the allowance. ECDSA.recover calls the ecrecover precompile with all remaining gas, not a constant. Under EIP-8151 a holder whose account has real code recovers nothing and permit reverts; an EIP-7702 delegated account still recovers. Neither ERC-1271 selector is in the runtime code, so a holder with code is never asked. approve (ERC20.sol, line 132) sets the same allowance on the holder's own call. State at the block: totalSupply is 1,000,000,000 tokens (6 decimals), maxSupply 40,000,000,000; owner() is 0xdc26cad1d2e52b5dad27de1ae5e0b96572329b05, an account with 132 transactions and an EIP-7702 delegation, which can mint up to maxSupply, pause and blacklist. paused() is false and tradingEnabled() is true. The Uniswap V2 pair created by afterConstructor holds 185 base units of the token and 5,460 wei of WETH, so its liquidity is almost all gone; the owner holds none of the supply. Accounts other than the owner hold it: the largest, 0x52559324554f6bd73eb5365cdc91c45b99e92e4d, holds 742,000,000 tokens (about 74%).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: OpenZeppelin ECDSA.recover uses the ecrecover builtin with all remaining gas.
- Ruled out: an unused address: totalSupply() is 10^15 base units at the block, and the contract is not a proxy or an implementation.
- Ruled out: a break with nobody migrating: the dossier lists no replays, recoveries or calls in the 90 days to the block; permit fails only for a holder whose account has real code.
- Ruled out: a rated issue: the signature is the holder's own and is checked when given, never held by another party and re-checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
