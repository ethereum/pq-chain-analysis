---
id: stabledex-81999aab-entry-by-own-signature-only
format: 2
title: StableDEX traders whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves its account to real code; withdraw first, while the account has no
  code.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  name: StableDEX
  code: verified
  code_url: https://etherscan.io/address/0x81999aabdf301ddfb24ddeedd218ba58f282cda1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee6cb56738e31684ed314be0c6deb6f6bcfd3c2b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell traders to cancel open orders and withdraw their funds before moving their accounts to real code.
evidence_level: source
checks:
- id: admin-only
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  line: 185
  has: require(msg.sender == admin);
  says: makeOrder accepts calls only from the admin
  for:
  - evidence-1
  - what
- id: recover
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  line: 186
  has: require(verify((message),v,r,s)==traderAddresses[1]);
  says: the signed message must recover to the trader named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  line: 177
  has: return ecrecover(check, v, r, s);
  says: verify recovers the signer with ecrecover and no other scheme
  for:
  - justification
  - what
- id: place
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  lines:
  - 216
  - 230
  has: Order[orderiD].userAddress = traderAddresses[1];
  says: a new order is stored for the signing trader and its amount frozen
  for:
  - what
- id: deposit
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  line: 69
  has: userDetails[msg.sender][address(0)]+=msg.value;
  says: deposits are credited to the caller's balance
  for:
  - what
- id: withdraw
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  lines:
  - 85
  - 91
  has: require(amount>0 && amount <= userDetails[msg.sender][tokenaddr]);
  says: withdraw pays the caller from its own balance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  lines:
  - 234
  - 235
  has: cancelOrder(orderiD);
  says: an open order with no pair order is cancelled through makeOrder
  for:
  - action
- id: no-1271
  bytecode: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: admin
  call: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  fn: admin()(address)
  args: []
  is: '0xee6cb56738e31684ed314be0c6deb6f6bcfd3c2b'
  says: the admin at the block
  for:
  - notes
- id: admin-eoa
  code: '0xee6cb56738e31684ed314be0c6deb6f6bcfd3c2b'
  is: empty
  says: the admin has no code
  for:
  - notes
- id: admin-live
  nonce: '0xee6cb56738e31684ed314be0c6deb6f6bcfd3c2b'
  min: 348
  says: the admin key has sent 348 transactions
  for:
  - notes
- id: eth-transfer
  source: '0x81999aabdf301ddfb24ddeedd218ba58f282cda1'
  file: StableDEX.sol
  line: 91
  has: msg.sender.transfer(amount_final);
  says: the ETH withdrawal pays by transfer
  for:
  - action
  - justification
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
- who: r-81999aab, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the only ETH exit is withdraw''s 2,300-gas transfer (line 91) and orders need the trader''s
    signature, so impact should be funds-locked, not liveness; what-2 and the justification should not imply a migrated
    trader can always withdraw ETH (the card was edited after this answer)'
- who: reader-120, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StableDEX: the admin places a trader''s order only with a message that ECDSA recovers to that trader;
    no direct call places an order, so moved from PQ-19 to PQ-21 (entry-by-own-signature-only), INFORMATIONAL. Correction
    after the refuter: impact was liveness; the only ETH exit, withdraw, pays by a 2,300-gas transfer, so per AGENTS.md
    impact is funds-locked, and What happens, justification and action now say to withdraw before migrating.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "7608ed7adc5d0b0f05a30c1fcae7089a0fa19c876957ea368e5a80de51a2e199"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the admin who submits a signed order calls the trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "7608ed7adc5d0b0f05a30c1fcae7089a0fa19c876957ea368e5a80de51a2e199"
related: []
---

## What happens

StableDEX credits deposits to traders, and its admin places a trader's order only with a message the trader signed with ECDSA. A trader whose account takes real code can no longer place orders, and its ETH withdrawal pays with a 2,300-gas transfer its code may refuse.

## Evidence

- [makeOrder](https://etherscan.io/address/0x81999aabdf301ddfb24ddeedd218ba58f282cda1#code) accepts calls only from the admin and requires the signed message to recover to the trader named in the call.
- [withdraw](https://etherscan.io/address/0x81999aabdf301ddfb24ddeedd218ba58f282cda1#code) pays the caller from its own balance and takes no signature.

## Reviewer notes

### Mechanism

makeOrder (lines 184-278) requires msg.sender == admin (line 185) and verify(message, v, r, s) == traderAddresses[1] (line 186); verify (lines 139-178) builds the personal-sign hash of the message and returns ecrecover (line 177). A new order (status 0) is stored for traderAddresses[1] and its amount is moved out of that trader's balance (lines 216-230). makeOrder is the only function that places an order. An order already open with no pair order is cancelled through the same call (lines 234-235); cancelOrder does not check that the signer is the order's owner, so the admin can cancel a migrated trader's open order with any valid signature, including its own. deposit (line 69), tokenDeposit and withdraw (lines 85-104) act for msg.sender without a signature, so a trader with real code keeps deposit and withdrawal by direct call and loses only order placement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for traders with code: the runtime code holds no isValidSignature selector (0x1626ba7e).
- Ruled out: funds locked in open orders: the admin, a live account without code (nonce 348 at the block), can cancel any open order through makeOrder (lines 234-235), which returns the amount to the trader's withdrawable balance.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas forwarded, and no other party holds a signature checked later; nothing breaks unless a trader migrates.
- Ruled out: the old root issue (a signed shortcut beside a direct call): no function lets a trader place an order by direct call, so this is entry by one's own signature only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
