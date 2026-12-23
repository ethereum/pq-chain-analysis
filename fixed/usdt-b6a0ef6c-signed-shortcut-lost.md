---
id: usdt-b6a0ef6c-signed-shortcut-lost
format: 2
title: USDT-named token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their account to real code lose permit; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6#code
  copies: 4
  family: 17ec2313c3af3c8a1e04e6d17029c2b4
  upgradeable: 'no'
  admin: '0xa68d17555b0e1550e91fd9903b7113c9d8ebeaca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: before moving an account to real code, approve spenders with a direct approve call instead of
  permit.'
evidence_level: source
checks:
- id: name
  call: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  fn: name()(string)
  is: USDT
  says: the token's name is USDT
  for:
  - what
- id: permit-recover
  source: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-src
  source: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  file: '@openzeppelin/contracts@5.5.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: signer-cmp
  source: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit sets an allowance on the holder's own tokens
  for:
  - what
- id: no-1271
  selector: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  source: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  file: '@openzeppelin/contracts@5.5.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: a holder can set an allowance by a direct approve call
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: gas-all
  bytecode: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  has: 855afa
  says: the precompile call forwards all remaining gas
  for:
  - notes
- id: supply
  call: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000000000'
  says: the supply is 10^15 tokens of 18 decimals
  for:
  - evidence-2
  - what
- id: owner
  call: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  fn: owner()(address)
  is: '0xa68d17555b0e1550e91fd9903b7113c9d8ebeaca'
  says: the token's owner
  for:
  - evidence-2
  - what
- id: owner-balance
  call: '0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa68d17555b0e1550e91fd9903b7113c9d8ebeaca'
  is: '1000000000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-2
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
- who: r-b6a0ef6c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b8b0518d5b12e968af63c71a68c8e25dec20671ea1e94e33cff2ae3881283252"
related: []
---

## What happens

This token, named USDT, sets an allowance through permit when an ECDSA signature recovers to the holder. It never asks a holder with real code, so that holder loses permit; EIP-7702 delegations and approve keep working. Its owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code has no ERC-1271 call.
- The [token](https://etherscan.io/token/0xb6a0ef6caeeb0ba81f721af43be8c0c562ef2ec6) has a supply of 1,000,000,000,000,000 tokens, all held by its owner.

## Reviewer notes

### Mechanism

Verified source: contract USDT (contract-a5f010e723.sol, line 13) extends OpenZeppelin 5.5.0 ERC20, ERC20Burnable, ERC20Pausable, Ownable, ERC1363, ERC20Permit and ERC20FlashMint. permit (ERC20Permit.sol, lines 42-65) checks the deadline (lines 51-53), consumes the holder's nonce, builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 59), which calls ecrecover (ECDSA.sol, line 190), reverts ERC2612InvalidSigner when the signer differs from the holder (lines 60-62) and else approves the holder's tokens (line 64). No other guard sits on the path: the pause flag acts in _update (ERC20Pausable.sol, line 30), which approvals do not pass through, and paused() is false at the block. No isValidSignature call exists, so under EIP-8151 a holder whose account has real code recovers nothing and permit reverts. approve (ERC20.sol, lines 120-123) lets the same holder set the allowance by a direct call. The constructor minted 10^15 tokens of 18 decimals; the owner, an account without code, holds all of them at the block. The compiled code forwards all gas to the precompile (GAS STATICCALL).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, no constant (bytecode 855afa).
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code and permit has none (ERC20Permit.sol, lines 42-65).
- Ruled out: a proxy or upgrade: the tool reads no proxy and the code has no upgrade function, so the code cannot change.
- Ruled out: a pause blocking permit: paused() is false, and the pause guard sits in _update, not in approvals.
- Ruled out: a rechecked signature: permit uses the signature once, at once, for the holder's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
