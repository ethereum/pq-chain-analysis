---
id: bitballdex-546264ba-signed-shortcut-lost
format: 2
title: BitBallDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Signed orders stop matching once a maker's account takes real code; orders placed on chain still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  name: BitBallDEX
  label: 'BitBall: DEX (BTB & BTRS)'
  code: verified
  code_url: https://etherscan.io/address/0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7864aabd2941ff47eefc4d3c50246c4b3fa475de'
value:
  usd: 306
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask makers whose accounts take real code to place their orders on chain with order() instead of signing
  them.
evidence_level: source
checks:
- id: trade-sig
  source: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  file: BitBallDEX.sol
  line: 249
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an order stored on chain or an ECDSA signature by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-direct
  source: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  file: BitBallDEX.sol
  lines:
  - 239
  - 243
  has: orders[msg.sender][hash] = true;
  says: order stores the caller's order on chain without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  file: BitBallDEX.sol
  line: 301
  has: if (!(orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the caller's on-chain order without a signature
  for:
  - what
- id: no-1271
  bytecode: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: deposit
  source: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  file: BitBallDEX.sol
  lines:
  - 207
  - 210
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: fallback
  source: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  file: BitBallDEX.sol
  lines:
  - 173
  - 175
  has: revert();
  says: the fallback refuses plain ETH transfers
  for:
  - whose
- id: fee-account
  call: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  fn: feeAccount()(address)
  args: []
  is: '0x7864aabd2941ff47eefc4d3c50246c4b3fa475de'
  says: the fee account
  for:
  - whose
- id: fee-balance
  call: '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x7864aabd2941ff47eefc4d3c50246c4b3fa475de'
  is: '45250163820504'
  says: the fee account is credited 0.0000452 ETH
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6'
  is: '169623512773002374'
  says: the contract holds 0.1696 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-546264ba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitBallDEX, an EtherDelta-style exchange: a maker''s ECDSA-signed orders stop matching once its
    account takes real code, while on-chain orders, cancels and withdrawals stay open by direct call: INFORMATIONAL
    under PQ-19 (was LOW); whose users. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (BitBallDEX.sol:249) accepts orders[user][hash] or ecrecover==user; order() (239-243) stores orders directly; cancelOrder (301) same; no 1626ba7e in code"
  claims: "52472d912ec1a19529e5f845270a4092776a931b1b3b9b94262db11a41bcb74b"
related: []
---

## What happens

BitBallDEX fills an order when its maker placed it on chain or signed it with ECDSA. A maker with real code can no longer sign orders but can still place or cancel them on chain; an EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6#code) accepts an order stored on chain by its maker or an ECDSA signature that recovers to the maker.
- [order](https://etherscan.io/address/0x546264ba4099b7e1f01632fe83a71a1ca2fa77b6#code) lets a maker store an order on chain with a direct call, with no signature.

## Reviewer notes

### Mechanism

trade (lines 245-256) hashes the order and requires orders[user][hash] or an ecrecover of the signed-message hash equal to user (line 249); availableVolume repeats the test (line 285). order (lines 239-243) sets orders[msg.sender][hash] by a direct call. cancelOrder (line 301) accepts the caller's stored order or its signature, so a maker with real code cancels a signed order by first storing it with order(). The recovery is a plain ecrecover that forwards all gas; there is no ERC-1271 path. Withdrawals pay with a call that forwards all gas (line 215), so a maker with real code can still withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder use ecrecover only, and the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call.
- Ruled out: a signature relied on later (rated finding): trade checks the maker's signature in the same call that fills it, and the maker can withdraw its balance at any time without a signature (line 215).
- Ruled out: funds-locked: withdraw sends ETH with a call that forwards all gas (line 215), not a 2,300-gas transfer.
- Ruled out: whose = operator: the admin and fee account 0x7864aabd2941ff47eefc4d3c50246c4b3fa475de is credited only 0.0000452 ETH of the 0.1696 ETH held; the fallback reverts, so ETH enters only through deposit(). The admin account holds an EIP-7702 delegation, which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
