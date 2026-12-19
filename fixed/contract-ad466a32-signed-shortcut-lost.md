---
id: contract-ad466a32-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code lose signed orders
status: candidate
severity: INFORMATIONAL
justification: A maker loses signed orders only by moving to real code, and can still post its orders on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  code: bytecode
  code_url: https://etherscan.io/address/0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43#code
  copies: 1
  upgradeable: 'no'
  admin: '0x16d3cc0313a2bc88e88441966bc618aa1c4dabdc'
value:
  usd: 65
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point makers whose accounts take real code to order(), which posts an order on chain; their signed orders
  stop counting.
evidence_level: bytecode
checks:
- id: trade-sel
  selector: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: the deployed code has trade
  for:
  - evidence-1
  - what
- id: order-sel
  selector: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the deployed code has order
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - what
- id: trade-orders
  bytecode: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  has: 600160a060020a038c16600090815260068352848120828252909252929020549194505060ff169150819050610a1f57
  says: trade reads orders[user][hash] (slot 6) and skips the signature check when it is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-recover
  bytecode: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  has: 5085600160a060020a03166001826040516020018080
  says: otherwise trade keeps the user argument and prepares a call to the precompile at address 1
  for:
  - evidence-1
  - what
- id: trade-call
  bytecode: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  has: 865af1158015610a0a573d6000803e3d6000fd
  says: the recovery call in trade forwards all remaining gas
  for:
  - notes
- id: trade-match
  bytecode: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  has: 60206040510351600160a060020a0316145b8015610a2b575087421115
  says: the recovered address must equal the user, then the order must not have expired
  for:
  - evidence-1
  - justification
  - what
- id: order-post
  bytecode: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  has: 336000818152600684528481208382528452849020805460ff19166001179055
  says: order sets orders[caller][hash] to true by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  bytecode: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  has: 5b600160a060020a0381166000908152600080516020611f94833981519152602052604090205461072b9034611d0f56
  says: ETH sent to the contract is added to the sender's ETH balance in the tokens ledger
  for:
  - whose
- id: withdraw
  bytecode: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  has: 83156108fc02918491818181858888f1
  says: withdraw pays ETH to the caller with a 2,300-gas transfer
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  is: '36229997933494474'
  says: the contract holds about 0.036 ETH
  for:
  - what
  - whose
- id: fee-account
  call: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  fn: feeAccount()(address)
  is: '0x56bcfC9877BE1c339C06B35ADbC7cc8B148F303F'
  says: the fee account is 0x56bc...303f
  for:
  - whose
- id: fee-credit
  call: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x56bcfC9877BE1c339C06B35ADbC7cc8B148F303F'
  is: '2006802118974474'
  says: the fee account is credited about 0.002 ETH of the 0.036 ETH held
  for:
  - whose
- id: owner
  call: '0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43'
  fn: owner()(address)
  is: '0x16D3cC0313a2Bc88E88441966bc618aA1c4DABDC'
  says: the owner is 0x16d3...abdc, the admin the tool read
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad466a32, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange, judged from bytecode (candidate): trade() fills an order
    the maker posted on chain with order() or signed with ECDSA, no ERC-1271, recovery gets all gas. A maker whose
    account takes real code loses only the signed route. A migration notice: INFORMATIONAL PQ-19 (was LOW), impact
    liveness (no maker balance move needs the maker''s signature). whose mixed (deposits credited to senders). No
    corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts orders[user][hash] or ecrecover==user (trade-orders, trade-recover, trade-match) and order() sets orders[caller][hash] directly (order-post); no 1271; fits PQ-19"
  claims: "b09608637ef9e118b0f2c26c065d692dbaae17c030e99219a084533a6fbc36d5"
related: []
---

## What happens

This exchange fills an order if its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code loses signed orders and can still post orders on chain; an EIP-7702 delegation keeps working. It holds about 0.036 ETH.

## Evidence

- trade() in the [contract code](https://etherscan.io/address/0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43#code) accepts an order if orders[maker][hash] is set or ecrecover returns the maker.
- order() in the [contract code](https://etherscan.io/address/0xad466a3297a29a0fe91dbde1ff4450fc2b02fb43#code) sets orders[caller][hash] by a direct call, with no signature.

## Reviewer notes

### Mechanism

Unverified code of an EtherDelta-style exchange (trade, order, cancelOrder, availableVolume, testTrade, deposit by plain ETH transfer, depositToken, withdraw, withdrawToken, plus account types, fee types, token whitelist and agents). trade (selector 0x0a19b14a, body at 0x079d) hashes (this, tokenGet, amountGet, tokenGive, amountGive, expires, nonce) with keccak256, reads orders[user][hash] (slot 6) and, when it is not set, calls the ecrecover precompile (address 1) with all remaining gas on the hash prefixed with the Ethereum Signed Message header, and compares the result with the user argument. It then requires expires above the timestamp and orderFills (slot 7) plus amount within amountGet, adds the fill and moves balances in the internal tokens ledger (slot 5) with fee rates read from account types (slot 9) and fee types (slot 10); that internal step makes no external call. order (0x0b927666, body at 0x0b5c) builds the same hash and sets orders[msg.sender][hash] = true, so a maker can post the same order without a signature. cancelOrder and availableVolume use the same either-or test, cancelOrder with the caller. The fallback credits plain ETH transfers to the sender in the tokens ledger. Under EIP-8151 ecrecover returns nothing for a maker whose account has real code, so only its signed orders stop counting; posting on chain still works. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and the comparison after the recovery in trade has no code-size branch.
- Ruled out: a failure with nobody migrating: the call to the precompile in trade forwards all remaining gas (GAS before CALL), and the dossier lists no replay for this code.
- Ruled out: a signature checked later on chain after another party acted on it: the order signature is checked in the same trade call that fills it.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier, has an owner and a fee account set, and holds 0.036 ETH credited in its own ledger; the dossier lists no copies.
- Ruled out: funds locked for a migrated depositor: withdraw pays ETH with a 2,300-gas transfer, but a maker can still sell its balance through an on-chain order without a signature, so the notice stays a liveness one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
