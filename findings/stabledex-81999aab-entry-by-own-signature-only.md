---
id: stabledex-81999aab-entry-by-own-signature-only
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, justification, what, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "0507c48c3504e6505bc06355cd1dd46803b68cf5ad80ab8ddd10a9c531451a31"
related: []
---

## What happens

The admin can cancel an open order. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [makeOrder](https://etherscan.io/address/0x81999aabdf301ddfb24ddeedd218ba58f282cda1#code) accepts calls only from the admin and requires the signed message to recover to the trader named in the call.
- [withdraw](https://etherscan.io/address/0x81999aabdf301ddfb24ddeedd218ba58f282cda1#code) pays the caller from its own balance and takes no signature.

## Reviewer notes

### Mechanism

The admin can cancel an open order. The ETH withdrawal pays by transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
