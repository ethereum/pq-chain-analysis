---
id: seeddex-d4cc0cda-signed-shortcut-lost
format: 2
title: SEEDDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders stop for makers whose accounts take real code; orders posted on chain still fill.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  name: SEEDDEX
  code: verified
  code_url: https://etherscan.io/address/0xd4cc0cda97ec567235b7019c655ec75cd361f712#code
  copies: 3
  family: 142664d949d2508d1291863ebc7282e1
  upgradeable: 'no'
  admin: '0xaa7f848d8dfd733d23e610cb2c84d1f1d1747c95'
value:
  usd: 2293
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders with order() before moving their accounts to real code; their signed orders then
  stop filling.
evidence_level: source
checks:
- id: trade
  source: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  file: SEEDDEX.sol
  line: 344
  has: (orders[user][hash] || ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user) &&
  says: trade accepts an order stored on chain for the maker or one whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  file: SEEDDEX.sol
  lines:
  - 314
  - 317
  has: orders[msg.sender][hash] = true;
  says: order() stores an order for its caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  file: SEEDDEX.sol
  lines:
  - 228
  - 231
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller its own ETH balance with all gas and takes no signature
  for:
  - evidence-2
  - what
- id: withdraw-token
  source: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  file: SEEDDEX.sol
  lines:
  - 279
  - 283
  has: if (!IERC20(token).transfer(msg.sender, amount)) throw;
  says: withdrawToken pays the caller its own token balance and takes no signature
  for:
  - evidence-2
  - what
- id: deposit
  source: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  file: SEEDDEX.sol
  line: 218
  has: tokens[0][msg.sender] = SafeMath.add(tokens[0][msg.sender], msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - whose
- id: fee-account
  call: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  fn: feeAccount()(address)
  args: []
  is: '0x9dbf9b49104f428bfa2d13985f3beec49ac2eec6'
  says: the operator's fee account
  for:
  - whose
- id: fee-credit
  call: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x9dbf9b49104f428bfa2d13985f3beec49ac2eec6'
  is: '92928563388790208'
  says: 0.0929 ETH of the exchange's ledger is credited to the fee account, the rest to depositors
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  is: '1267293728697068993'
  says: the contract holds 1.267 ETH
  for:
  - notes
- id: successor
  call: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  fn: successor()(address)
  args: []
  is: '0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf'
  says: the admin has named a successor exchange
  for:
  - notes
- id: successor-store
  source: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  file: SEEDDEX.sol
  lines:
  - 203
  - 206
  has: successor = successor_;
  says: setSuccessor only stores the address
  for:
  - notes
- id: cancel
  source: '0xd4cc0cda97ec567235b7019c655ec75cd361f712'
  file: SEEDDEX.sol
  line: 487
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder uses the same on-chain-or-ECDSA check for the caller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d4cc0cda, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: an INFORMATIONAL migration notice, not LOW. Nothing breaks unless the
    key holder moves its own account to code.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade line 344 accepts orders[user][hash] or ecrecover == user; order() (314-317) posts without signature; withdraw and withdrawToken pay the caller"
  claims: "041b2eae63cd5b5ff31aab07af3738f892691f25ef76341e83c2b40eac30d517"
related: []
---

## What happens

SEEDDEX, an exchange, fills an order if its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code loses signed orders and keeps on-chain orders, trades and withdrawals; an EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0xd4cc0cda97ec567235b7019c655ec75cd361f712#code) accepts an order if order() stored it for the maker or if ECDSA recovery returns the maker.
- [withdraw and withdrawToken](https://etherscan.io/address/0xd4cc0cda97ec567235b7019c655ec75cd361f712#code) pay the caller its own balance and take no signature.

## Reviewer notes

### Mechanism

trade (lines 341-351) hashes the order with keccak256(this, ...) and requires orders[user][hash] or ecrecover of the prefixed hash equal to user, before expiry and within amountGet; tradeBalances then moves the maker's tokenGive balance to the caller. order (lines 314-318) sets orders[msg.sender][hash] with no signature. availableVolume (line 433) and cancelOrder (line 487) use the same two-way check; cancelOrder needs msg.sender to be the maker. withdraw (lines 228-233) and withdrawToken (lines 279-285) pay the caller its own balance. No ERC-1271 path. At the block the contract holds 1.267 ETH, of which 0.0929 ETH is credited to the fee account; the rest of its ledger is depositors' balances. The admin has set a successor exchange (0xcf25...debf, which has code); setSuccessor (lines 203-206) only stores the address and no function reads it, so this contract still trades.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for makers with code: trade, availableVolume and cancelOrder compare the ECDSA result only (lines 344, 433, 487).
- Ruled out: funds locked: deposits leave by withdraw and withdrawToken, which take no signature (lines 228-233, 279-285); migrateFunds also moves the caller's own balance without a signature.
- Ruled out: a signature another party relies on: a maker's signed order that stops filling after migration only stops the maker's own offer; the taker has not yet acted on it, and an old signed order cannot be cancelled by signature after migration but also cannot be filled.
- Ruled out: a gas fault: the source calls the ecrecover builtin and sets no gas amount; the study found no constant gas for the recovery in this code and lists no replay of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
