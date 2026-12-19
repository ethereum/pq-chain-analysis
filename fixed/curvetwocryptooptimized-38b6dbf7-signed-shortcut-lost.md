---
id: curvetwocryptooptimized-38b6dbf7-signed-shortcut-lost
format: 2
title: Curve RLUSD/EURC LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  fn: name()(string)
  is: RLUSD/EURC
  says: the LP token's name is RLUSD/EURC
  for:
  - what
- id: permit-fn
  selector: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: recover
  source: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit reverts unless the ECDSA-recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: mint
  source: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  file: CurveTwocryptoOptimized.vy
  line: 542
  has: self.mint(receiver, d_token)
  says: add_liquidity mints LP tokens to the depositor's receiver
  for:
  - whose
- id: burn
  source: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  file: CurveTwocryptoOptimized.vy
  line: 595
  has: self.burnFrom(msg.sender, _amount)
  says: remove_liquidity burns the caller's own LP tokens to pay out its share
  for:
  - whose
- id: refill
  source: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 549
  - 556
  has: (re)instatiating an empty pool
  says: add_liquidity has a branch that refills an empty pool
  for:
  - what
- id: supply
  call: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the LP token supply is 0
  for:
  - evidence-3
  - what
- id: bal-rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  is: '0'
  says: the pool holds 0 RLUSD
  for:
  - what
- id: bal-eurc
  call: '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  is: '0'
  says: the pool holds 0 EURC
  for:
  - what
- id: last-ts
  call: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  fn: last_timestamp()(uint256)
  is: '1772105183'
  says: the pool's last price update has timestamp 1772105183
  for:
  - evidence-3
- id: last-swap
  logs: '0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b'
  topic: '0x143f1f8e861fbdeddd5b46e844b7d3ac7b86a122f36e8c463859ee6811b1f29c'
  from: 24539800
  to: 24541799
  count: 5
  says: five TokenExchange events in blocks 24,539,800 to 24,541,799
  for:
  - evidence-3
- id: last-swap-tx
  tx: '0x96b6a3b4cbc60f7b12213ec5e3238c533ef81964c7572b1683e6659287876551'
  to: '0x42e213a3ad048e899b89ea8cb11d21bc97b84748'
  ok: true
  says: the swap transaction called a router and succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38b6dbf7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a7aee2843550f36ed1b86867587852a0d4e62685e19a9c7e160b4095eab236aa"
related: []
---

## What happens

This Curve RLUSD/EURC pool's LP token takes an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The path is dormant: no LP tokens exist and the pool holds neither coin, but anyone can deposit again.

## Evidence

- [permit](https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code) requires the ECDSA-recovered address to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code) sets the caller's own allowance without a signature.
- A [swap](https://etherscan.io/tx/0x96b6a3b4cbc60f7b12213ec5e3238c533ef81964c7572b1683e6659287876551) made the pool's last price update; its LP supply is zero at the block.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) builds the EIP-2612 digest and asserts on line 1406 that ecrecover equals _owner, then bumps the nonce and sets the allowance. approve (line 1361) sets the caller's allowance directly. Neither ERC-1271 selector is in the runtime code, so a holder with real code is never asked. Under EIP-8151 ecrecover returns nothing for such a holder, so permit reverts for it; approve still works. LP tokens are minted to the depositor's receiver in add_liquidity (line 542, and line 556 for an empty pool) and burned from the caller in remove_liquidity (line 595), so the pool's coins belong to its liquidity providers. At block 26,438,999 totalSupply is 0, the pool holds 0 RLUSD, 0 EURC and no ETH. last_timestamp is 1772105183 (2026-02-26), the timestamp of block 24,540,783, where the last TokenExchange of the window 24,539,800-24,541,799 sits (tx 0x96b6a3b4cbc60f7b12213ec5e3238c533ef81964c7572b1683e6659287876551, through a router). add_liquidity has a branch that re-instantiates an empty pool, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, whose keccak matches the dossier's code hash 0x7316121c4a0f8b6afc5036adba3e2df24c4f1e1fd139ad6a1f21805d6abb8806.
- Ruled out: a closed path: add_liquidity re-instantiates an empty pool (lines 549-556), so permit can serve new holders; no kill or pause flag exists in the source.
- Ruled out: a rated issue: Vyper's ecrecover forwards all gas (no fixed gas), the dossier lists no replay of this address, and nothing breaks with nobody migrating.
- Ruled out: other signed functions: permit is the only ecrecover in the source (line 1406).
- Ruled out: the one transaction the dossier counts in the 90 days (block 26,230,128) does not call the pool at top level and the pool emitted no log in blocks 26,229,129 to 26,231,128; it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
