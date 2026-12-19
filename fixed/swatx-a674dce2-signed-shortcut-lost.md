---
id: swatx-a674dce2-signed-shortcut-lost
format: 2
title: SWATX makers whose accounts take real code must post orders with order()
status: confirmed
severity: INFORMATIONAL
justification: Only off-chain signed orders of makers with real code stop filling; order() and withdrawals stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa674dce2a28251af521656219cb7ce71d0846642'
  name: SWATX
  code: verified
  code_url: https://etherscan.io/address/0xa674dce2a28251af521656219cb7ce71d0846642#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48850f503412d8a6e3d63541f0e225f04b13a544'
value:
  usd: 181
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: source
checks:
- id: trade
  source: '0xa674dce2a28251af521656219cb7ce71d0846642'
  file: SWATX.sol
  lines:
  - 262
  - 273
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade fills an order stored by its maker or whose signature recovers to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0xa674dce2a28251af521656219cb7ce71d0846642'
  file: SWATX.sol
  lines:
  - 256
  - 260
  has: orders[msg.sender][hash] = true;
  says: order stores the caller's order under the same hash with no signature
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0xa674dce2a28251af521656219cb7ce71d0846642'
  file: SWATX.sol
  lines:
  - 229
  - 234
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller's own ETH balance with no signature, forwarding all gas
  for:
  - evidence-3
  - justification
- id: deposit
  source: '0xa674dce2a28251af521656219cb7ce71d0846642'
  file: SWATX.sol
  lines:
  - 224
  - 227
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposits are credited to each user's own balance
  for:
  - whose
- id: no-1271
  bytecode: '0xa674dce2a28251af521656219cb7ce71d0846642'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa674dce2a28251af521656219cb7ce71d0846642'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: order-call
  call: '0xa674dce2a28251af521656219cb7ce71d0846642'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
- id: withdraw-call
  call: '0xa674dce2a28251af521656219cb7ce71d0846642'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-3
- id: tx-trade
  tx: '0x198fd1990393def693ef1aff5abd310517cf82d648f7cca2484088af332fb22e'
  to: '0xa674dce2a28251af521656219cb7ce71d0846642'
  ok: true
  says: a real trade succeeded at block 7,990,399
  for:
  - evidence-2
- id: not-stored
  call: '0xa674dce2a28251af521656219cb7ce71d0846642'
  fn: orders(address,bytes32)(bool)
  args:
  - '0x55ce99ba07227f74670314c3f314398252b61521'
  - '0x52cebd114bc3222967c607a855b37cd245f17a9649d885af2770e852e31fb98a'
  is: false
  says: the maker of that trade never stored the order with order(), so the trade passed on the maker's signature
  for:
  - evidence-2
- id: filled
  call: '0xa674dce2a28251af521656219cb7ce71d0846642'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x55ce99ba07227f74670314c3f314398252b61521'
  - '0x52cebd114bc3222967c607a855b37cd245f17a9649d885af2770e852e31fb98a'
  is: '470000000000'
  says: the order hash is the one that trade filled, by exactly the trade's amount
  for:
  - evidence-2
- id: filled-before
  call: '0xa674dce2a28251af521656219cb7ce71d0846642'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x55ce99ba07227f74670314c3f314398252b61521'
  - '0x52cebd114bc3222967c607a855b37cd245f17a9649d885af2770e852e31fb98a'
  is: '0'
  at: 7990398
  says: the order was unfilled the block before that trade
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa674dce2a28251af521656219cb7ce71d0846642'
  is: '100554586521722534'
  says: the exchange holds 0.10 ETH
  for:
  - evidence-3
  - what
  - whose
- id: eth-2022
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa674dce2a28251af521656219cb7ce71d0846642'
  is: '100554586521722534'
  at: 15000000
  says: the exchange held the same 0.10 ETH at block 15,000,000 (2022-06-21)
  for:
  - what
- id: fee-bal
  call: '0xa674dce2a28251af521656219cb7ce71d0846642'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x48850f503412d8a6e3d63541f0e225f04b13a544'
  is: '0'
  says: the fee account holds none of the ETH
  for:
  - evidence-3
  - whose
- id: fee-acct
  call: '0xa674dce2a28251af521656219cb7ce71d0846642'
  fn: feeAccount()(address)
  is: '0x48850f503412d8a6e3d63541f0e225f04b13a544'
  says: the fee account is the admin's address
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a674dce2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SWATX, an EtherDelta copy: fills orders signed with ECDSA or posted with order(); a maker whose
    account takes real code keeps order() and withdrawals. Balance unchanged since June 2022. INFORMATIONAL PQ-19
    notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts orders[user][hash] or ecrecover==user (SWATX.sol:262-273), order() stores the same hash directly; tx 0x198fd199 input hashes to 0x52cebd11 and fills 4.7e11 unstored"
  claims: "9b6cb1e60266d34f22b5c47cb1bed1d176e65b320f38ec7b2f25ee655f89accc"
related: []
---

## What happens

This SWATX exchange fills a maker's order when the maker signed it with ECDSA or posted it with order(). A maker whose account takes real code loses only the signed route; an EIP-7702 delegation keeps it. Its 0.10 ETH balance is unchanged since June 2022.

## Evidence

- [trade](https://etherscan.io/address/0xa674dce2a28251af521656219cb7ce71d0846642#code) fills an order the maker stored with order() or whose hash recovers to the maker by ecrecover; no ERC-1271.
- [A real trade](https://etherscan.io/tx/0x198fd1990393def693ef1aff5abd310517cf82d648f7cca2484088af332fb22e) in 2019 filled an order its maker had signed off chain and never stored with order().
- The [exchange](https://etherscan.io/address/0xa674dce2a28251af521656219cb7ce71d0846642#code) holds 0.10 ETH, none of it the fee account's; withdraw pays a user's own balance with no signature.

## Reviewer notes

### Mechanism

trade (lines 262-273) hashes the order terms with sha256 and fills it when orders[user][hash] is set or when ecrecover of the prefixed hash equals the maker named in the call, then checks expiry and orderFills. order (256-260) sets orders[msg.sender][hash] for the same hash with no signature, so a maker places the same order by a direct call. availableVolume and testTrade (291-309) use the same test; cancelOrder (316-321) accepts the caller's stored order or its signature, so a maker with real code calls order() and then cancelOrder. withdraw (229-234) and withdrawToken (244-250) pay the caller's own balance with no signature; withdraw forwards all gas. The admin functions (193-222) change only the admin, fee account, fee levels and account-levels contract; none moves user balances. The admin and fee account is an ordinary account (no code, nonce 4,570). A maker whose account takes real code makes ecrecover return nothing, so only its off-chain signed orders stop filling.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder call only ecrecover (lines 266, 302, 318), and the code holds neither isValidSignature selector.
- Ruled out: a stored-key notice: the recovered address is compared with the maker named in the trade, and that maker can place the same order with order() (lines 256-260).
- Ruled out: locked funds: withdraw and withdrawToken pay the caller's own balance with no signature; withdraw forwards all gas (line 232), and a plain address calling withdraw(0) succeeds.
- Ruled out: a fixed gas amount: ecrecover is called by the compiler with all remaining gas; the dossier lists no replay.
- Ruled out: the operator's money: the fee account (the admin) holds 0 of the 0.10 ETH; the rest is credited to depositors.
- Ruled out: a closed path: there is no pause or switch; trade stays callable, though the ETH balance has not changed since block 15,000,000 and nothing called the contract in the 90 days to the block.
- Ruled out: other copies: the dossier names no other address running this code.
- Ruled out: the old LOW rating: a maker must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
