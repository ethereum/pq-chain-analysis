---
id: decentrex-5e9a063d-signed-shortcut-lost
format: 2
title: DecentrEx makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker loses signed orders only by moving its account to real code, and can still post orders on
  chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  name: DecentrEx
  code: verified
  code_url: https://etherscan.io/address/0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582#code
  copies: 2
  family: e2716009c548da4a600ece00dd023c05
  upgradeable: 'no'
  admin: '0x28657c27b0d5c5b360b7783c1589e6aef4bbd178'
value:
  usd: 189
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders with order() instead of signing them before their accounts take real code.
evidence_level: source
checks:
- id: trade-check
  source: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  file: DecentrEx.sol
  line: 221
  has: (orders[user][hash] || ecrecover(
  says: trade() accepts an order posted on chain or one whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-onchain
  source: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  file: DecentrEx.sol
  lines:
  - 211
  - 215
  has: orders[msg.sender][hash] = true;
  says: order() records an order on chain for its caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  file: DecentrEx.sol
  line: 269
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the caller's on-chain order or its signature
  for:
  - notes
- id: withdraw
  source: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  file: DecentrEx.sol
  lines:
  - 184
  - 189
  has: msg.sender.call.value(amount)()
  says: withdraw() pays the caller its own ETH balance with no signature and all gas
  for:
  - notes
- id: deposits
  source: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  file: DecentrEx.sol
  line: 180
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposited ETH is credited to its depositor
  for:
  - whose
- id: fee
  call: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  fn: feeAccount()(address)
  is: '0x28657c27b0d5c5b360b7783c1589e6aef4bbd178'
  says: the fee account is the admin's address
  for:
  - whose
- id: admin
  call: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  fn: admin()(address)
  is: '0x28657c27b0d5c5b360b7783c1589e6aef4bbd178'
  says: the admin at the block
  for:
  - notes
- id: admin-eoa
  code: '0x28657c27b0d5c5b360b7783c1589e6aef4bbd178'
  is: empty
  says: the admin and fee account has no code
  for:
  - notes
- id: feebal
  call: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x28657c27b0d5c5b360b7783c1589e6aef4bbd178'
  is: 5351988191936534
  says: the fee account holds about 0.0054 ETH of the 0.0254 ETH here; the rest is credited to other accounts
  for:
  - whose
- id: no1271
  bytecode: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: gas
  bytecode: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  has: 61646e5a03f1
  says: precompile calls forward the remaining gas minus 25,710, not a fixed amount
  for:
  - justification
- id: no-upgrade
  selector: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: idle-trade
  logs: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  topic: '0x6effdda786735d5033bfad5f53e5131abcced9e52be6c507b62d639685fbed6d'
  from: 26438000
  to: 26438999
  count: 0
  says: no Trade event in the last 1,000 blocks
  for:
  - what
- id: idle-order
  logs: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  topic: '0x3f7f2eda73683c21a15f9435af1028c93185b5f1fa38270762dc32be606b3e85'
  from: 26438000
  to: 26438999
  count: 0
  says: no Order event in the last 1,000 blocks
  for:
  - what
- id: idle-deposit
  logs: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  topic: '0xdcbc1c05240f31ff3ad067ef1ee35ce4997762752e3a095284754544f4c709d7'
  from: 26438000
  to: 26438999
  count: 0
  says: no Deposit event in the last 1,000 blocks
  for:
  - what
- id: idle-withdraw
  logs: '0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582'
  topic: '0xf341246adaac6f497bc2a656f546ab9e182111d630394f0c57c710a59a2cb567'
  from: 26438000
  to: 26438999
  count: 0
  says: no Withdraw event in the last 1,000 blocks
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e9a063d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DecentrEx: trade and cancelOrder compare the ECDSA-recovered address with the maker, no ERC-1271;
    order() posts the same order on chain without a signature, so a maker with real code keeps that path. Idle (no
    events in its last 1,000 blocks). INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() takes orders[user][hash] or ecrecover==user (DecentrEx.sol:221) and order() sets orders[msg.sender][hash] unsigned (211-215); no 1271 in bytecode; no other findings"
  claims: "d2c90ce75e31ec89036681718de478305d88ca4b3104f796e55329f0ae8e94c7"
related: []
---

## What happens

DecentrEx fills an order that its maker posted on chain or signed with ECDSA. A maker whose account takes real code loses the signed path but can still post orders; an EIP-7702 delegation keeps signing. No trade, order, deposit or withdrawal happened in its last 1,000 blocks.

## Evidence

- [trade()](https://etherscan.io/address/0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582#code), line 221: an order counts if `orders[user][hash]` is set on chain or `ecrecover(…) == user`.
- [order()](https://etherscan.io/address/0x5e9a063dbc650944bdc824bd1c3b3196a5f1f582#code), lines 211-215, records an order on chain for its caller with no signature.

## Reviewer notes

### Mechanism

trade() (lines 217-228) hashes the order with sha256(this, ...) and accepts it if orders[user][hash] is set or ecrecover of the prefixed hash equals user, the block is not past expires and the fill fits; tradeBalances then moves the maker's tokenGive balance to the caller. order() (lines 211-215) sets orders[msg.sender][hash] with no signature, so a maker whose account has real code can still post the same order directly. availableVolume and testTrade (lines 242-260) use the same test; cancelOrder (line 269) accepts an on-chain order or a signature of the caller, so the caller cancels its on-chain orders directly. withdraw and withdrawToken (lines 184-205) pay the caller its own balance with no signature. The admin (an EOA) can change the admin and fee account and lower fees (lines 157-177), nothing on the order path. There is no ERC-1271 path. The precompile calls forward all gas minus 25,710, not a fixed amount.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the runtime code.
- Ruled out: a fault at activation: every precompile call forwards the remaining gas minus 25,710 (GAS SUB CALL), no fixed amount; the dossier lists no replay.
- Ruled out: a signature checked later after another party acted on it: trade() checks the maker's signature in the same call that fills it, so this is not a rechecked voucher.
- Ruled out: a retired copy: the scan lists one other direct copy of this code, deployed by another deployer, and no proxy or clone running it; this address holds deposits and fee balances of its own.
- Ruled out: an upgrade path: no upgradeTo selector and no proxy; the admin changes only the admin, fee account and fees.
- Ruled out: the dossier's example transaction 0x42735e2d... (block 5,251,832) reverted, so it is not cited as use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
