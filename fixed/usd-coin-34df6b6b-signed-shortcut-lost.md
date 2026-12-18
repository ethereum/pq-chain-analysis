---
id: usd-coin-34df6b6b-signed-shortcut-lost
format: 2
title: Holders of this generated token lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  name: USD_Coin
  code: verified
  code_url: https://etherscan.io/address/0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa07654e4a4d41a7cb76971ce6ce74b9f56bdba28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: generator
  source: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  file: Token.sol
  line: 4
  has: on 20lab.app
  says: the source says the token was generated on 20lab.app
  for:
  - what
- id: name
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: name()(string)
  is: USD Coin
  says: the token's name on chain is USD Coin
  for:
  - what
- id: recover
  source: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  file: ERC20Permit.sol
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  file: ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: 10,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: owner()(address)
  is: '0xa07654e4a4d41a7cb76971ce6ce74b9f56bdba28'
  says: the owner at the block is 0xa076...ba28
  for:
  - evidence-3
  - what
- id: owner-bal
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa07654e4a4d41a7cb76971ce6ce74b9f56bdba28'
  is: '9571450205614000000000000'
  says: the owner holds about 9.57 million tokens
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xa07654e4a4d41a7cb76971ce6ce74b9f56bdba28'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xa07654e4a4d41a7cb76971ce6ce74b9f56bdba28'
  is: 15
  says: the owner has sent 15 transactions
  for:
  - notes
- id: pending-owner
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: paused
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner-permit-nonce
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: nonces(address)(uint256)
  args:
  - '0xa07654e4a4d41a7cb76971ce6ce74b9f56bdba28'
  is: 0
  says: the owner has never used permit
  for:
  - notes
- id: pair-bal
  call: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c10804EDD08216ab41247f0a33F7A0930d9134c'
  is: '0'
  says: the Uniswap V2 pair holds none of the token
  for:
  - notes
- id: pair-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c10804EDD08216ab41247f0a33F7A0930d9134c'
  is: '0'
  says: the Uniswap V2 pair holds no WETH
  for:
  - notes
- id: no-1967
  storage: '0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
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
- who: r-34df6b6b1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 20lab-generated token named ''USD Coin''/''USDC'' (not Circle''s USDC): OpenZeppelin permit is ECDSA
    only, approve stays open: PQ-19 INFORMATIONAL notice. 10M supply, the owner holds about 9.57M. Refuter agreed.
    No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the named holder with ECDSA and has no ERC-1271 branch (ERC20Permit.sol:61-66), approve is direct (ERC20.sol:132-136); paused() false at the block and pause gates only _update"
  claims: "8ff69e5e90768aeacffe67839229f05270063071cb2d6baa78f96229eacc0687"
related: []
---

## What happens

This token, generated on 20lab.app and named USD Coin, sets an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Its owner holds 9.57 million of 10 million tokens.

## Evidence

- [permit](https://etherscan.io/address/0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x34df6b6b3f06ea4c7ae11dd2355da56b86fe3dbb#readContract) has 10,000,000 tokens in supply, of which its owner holds about 9.57 million.

## Reviewer notes

### Mechanism

USD_Coin (Token.sol) inherits OpenZeppelin v5 ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol, lines 44-67) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) sets the caller's own allowance with no signature. The pause flag acts only in _update (transfers), not on approve or permit; paused() is false at the block. At block 26,438,999 the owner is 0xa076...ba28, an account without code that has sent 15 transactions, with no pending owner; it holds 9,571,450.2 of the 10,000,000 tokens and has never used permit (nonce 0). The Uniswap V2 pair created at deployment holds none of the token and no WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 44-67) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 142); the only fixed gas amount in the code is the 20,000 gas of the tax payout in ETH (Token.sol line 311), not a recovery.
- Ruled out: a second signed path: ERC20Permit.sol line 61 is the source's only recovery; mint, pause and the fee settings are owner-only.
- Ruled out: implementation code unused on its own: not a proxy (EIP-1967 slots empty), its supply was minted at this address and holders hold it at the block; the copies table lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
