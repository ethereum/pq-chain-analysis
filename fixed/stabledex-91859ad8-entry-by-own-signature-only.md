---
id: stabledex-91859ad8-entry-by-own-signature-only
format: 2
title: StableDEX traders whose accounts take real code can no longer place new orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves to real code; open orders still settle and balances leave by direct
  call.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  name: StableDEX
  code: verified
  code_url: https://etherscan.io/address/0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw free ETH from StableDEX before moving the account to real code, unless the new code accepts a 2,300-gas
  transfer.
evidence_level: source
checks:
- id: operator
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 260
  has: require(msg.sender == feeAddress);
  says: makeOrder can be called only by the operator, feeAddress
  for:
  - evidence-1
  - what
- id: recover
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 261
  has: require(verify((message),v,r,s)==traderAddresses[1]);
  says: the ECDSA-recovered signer must equal the trader named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 252
  has: return ecrecover(check, v, r, s);
  says: verify is a plain ecrecover with no ERC-1271 path
  for:
  - notes
- id: order-owner
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 294
  has: Order[orderiD].userAddress = traderAddresses[1];
  says: the new order is booked to the trader whose signature was recovered
  for:
  - evidence-1
  - what
- id: withdraw-eth
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 166
  has: msg.sender.transfer(amount.sub(withdrawfee[address(0)]));
  says: withdraw pays ETH to the caller with transfer (2,300 gas) and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-token
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 174
  has: Token(tokenaddr).transfer(msg.sender, (amount.sub(withdrawfee[tokenaddr])));
  says: withdraw pays tokens to the caller without a signature
  for:
  - justification
- id: deposit
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 144
  has: userDetails[msg.sender][address(0)]=userDetails[msg.sender][address(0)].add(msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - whose
- id: fee-eth
  call: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  fn: feeAmount(address,address)(uint256)
  args:
  - '0x2442835142090e3718dd47b5ba5d85958f783fc3'
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: no ETH is owed to the admin as fees
  for:
  - whose
- id: status
  storage: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  slot: '0x1'
  is: '0x00000000000000000000000152d382564471a36da526b5a22d1de1e0a6eea05a'
  says: slot 1 holds the operator address and dexStatus = true, so trading is open
  for:
  - notes
- id: admin-nonce
  nonce: '0x2442835142090e3718dd47b5ba5d85958f783fc3'
  is: 0
  says: the admin key has never sent a transaction
  for:
  - notes
- id: operator-nonce
  nonce: '0x52d382564471a36da526b5a22d1de1e0a6eea05a'
  is: 1059
  says: the operator key has sent 1,059 transactions
  for:
  - notes
- id: cancel
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  lines:
  - 309
  - 310
  has: cancelOrder(orderiD);
  says: an open order with no pair order is cancelled in makeOrder, whose signature need not be the order owner's
  for:
  - justification
  - what
- id: match
  source: '0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512'
  file: StableDEX.sol
  line: 312
  has: if(Order[orderiD].status==1 && tradeDetails[1] > 0 && tradeDetails[8]>0
  says: an open order is matched against a pair order in makeOrder, whose signature need not be the order owner's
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
- who: r-91859ad8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''can no longer trade'' overstates; it can no longer place new orders, but its open orders
    can still be filled or cancelled by the operator with any signer''s signature (lines 261, 309-312). (the card
    was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StableDEX: an order is placed only when the operator submits the trader''s own ECDSA signature,
    and no direct call places one, so this is not a signed shortcut. Moved to entry-by-own-signature-only, PQ-21
    INFORMATIONAL, funds-locked (ETH leaves only by a 2,300-gas transfer and trading out needs a new signed order).
    Refuter objected that open orders can still be filled or cancelled: reader had the text corrected to ''can no
    longer place new orders''.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: makeOrder is feeAddress-only (line 260), requires ecrecover == traderAddresses[1] (261, 252) and books the order to it (294); withdraw pays by transfer with no signature (166, 174)"
  claims: "eb6b9fb8313eca5859736f607e8203ee260232df3f7c91a439989054d8ec814a"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the submitter of an order calls the trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "eb6b9fb8313eca5859736f607e8203ee260232df3f7c91a439989054d8ec814a"
related: []
---

## What happens

StableDEX books a new order only when its operator submits the trader's ECDSA signature; no direct call places one. A trader whose account takes real code can no longer place new orders; its open orders can still be filled or cancelled. Its free ETH leaves only by a 2,300-gas transfer.

## Evidence

- [makeOrder](https://etherscan.io/address/0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512#code) takes calls from the operator only and requires the signature to recover to the trader the order is booked for.
- [withdraw](https://etherscan.io/address/0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512#code) pays the caller's ETH balance with a 2,300-gas transfer and asks for no signature.

## Reviewer notes

### Mechanism

makeOrder (lines 259-357) requires msg.sender == feeAddress (line 260) and that verify(message, v, r, s), a plain ecrecover of the personal-sign hash (lines 214-253), equals traderAddresses[1] (line 261). A new order is booked to traderAddresses[1] and its amount is frozen from that trader's balance (lines 292-306). No other function books an order. withdraw (lines 160-180) pays the caller's own balance by direct call with no signature: ETH by msg.sender.transfer (line 166, 2,300 gas), tokens by transfer (line 174). Cancelling (line 309) or matching (line 312) an open order goes through makeOrder too, but the signature there only has to match the traderAddresses[1] given in the call (line 261), not the order's owner, so the operator can settle or cancel a migrated trader's open orders without its signature. Turning a free ETH balance into tokens needs a new order, which needs the trader's own signature; so free ETH leaves only by withdraw's 2,300-gas transfer. At the block dexStatus is true (slot 1, byte 20), the admin 0x2442835142090e3718dd47b5ba5d85958f783fc3 is an account without code that has never sent a transaction (presumed live; it can pause with setDexStatus), and the operator feeAddress 0x52d382564471a36da526b5a22d1de1e0a6eea05a is an account without code with nonce 1059. The ETH held (0.005) is not owed as fees: feeAmount[admin][ETH] is 0, and deposit is the only payable function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for traders with code: verify has none (lines 214-253).
- Ruled out: a direct call that places an order: only makeOrder writes Order entries with status 1 (lines 284-306), and only the operator can call it.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover as a Solidity builtin, which forwards the available gas; the dossier lists no replays.
- Ruled out: a signature checked later on chain: the signature is checked in the same call that books the order.
- Ruled out: a pause or closed path: dexStatus is true at the block (storage slot 1), so the signed path is open; nothing called the contract in the 90 days to the block and its recoveries on record are from 2019 (blocks 8,630,959 to 8,633,189).
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
