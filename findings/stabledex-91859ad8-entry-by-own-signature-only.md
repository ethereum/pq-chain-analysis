---
id: stabledex-91859ad8-entry-by-own-signature-only
format: 2
title: "StableDEX ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "0c3201fe828d937d005e62119ff615f808f6bcd4acd724a5cf24a2987e75e874"
related: []
---

## What happens

An open order can still be matched. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [makeOrder](https://etherscan.io/address/0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512#code) takes calls from the operator only and requires the signature to recover to the trader the order is booked for.
- [withdraw](https://etherscan.io/address/0x91859ad8fca4f9e788ccfa3c1a1cb1ca3d056512#code) pays the caller's ETH balance with a 2,300-gas transfer and asks for no signature.

## Reviewer notes

### Mechanism

An open order can still be matched. withdraw pays ETH to the caller with transfer (2,300 gas) and takes no signature. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
