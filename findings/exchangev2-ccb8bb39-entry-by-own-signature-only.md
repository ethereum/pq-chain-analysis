---
id: exchangev2-ccb8bb39-entry-by-own-signature-only
format: 2
title: "A trading wallet ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  name: ExchangeV2
  code: verified
  code_url: https://etherscan.io/address/0xccb8bb39162208264d3413ffcc89495a3c090c39#code
  copies: 1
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
- id: sig
  source: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  file: ExchangeV2.sol
  lines:
  - 1427
  - 1434
  has: return recoveredAddr == signer;
  says: the recovered address must equal the signer passed in; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: maker
  source: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  file: ExchangeV2.sol
  lines:
  - 685
  - 692
  has: Maker signature is invalid
  says: executeOrder checks the maker's signature against the maker address in the call
  for:
  - evidence-1
  - what
- id: taker
  source: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  file: ExchangeV2.sol
  lines:
  - 696
  - 703
  has: Taker signature is invalid
  says: executeOrder checks the taker's signature against the taker address in the call
  for:
  - evidence-1
  - what
- id: book
  source: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  file: ExchangeV2.sol
  line: 1034
  has: if (msg.sender != orderBookAccount_) {
  says: only the stored order book account may submit a trade
  for:
  - what
- id: book-slot
  storage: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  slot: '0x1'
  is: '0x0000000000000000000000008725e59eef18409273fa50662e7c1b671e368a86'
  says: the order book account stored at the block
  for:
  - what
- id: book-eoa
  code: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: empty
  says: the order book account holds no code
  for:
  - what
- id: book-nonce-15m
  nonce: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: 13425
  at: 15000000
  says: the order book account had sent 13,425 transactions by block 15,000,000
  for:
  - what
- id: book-nonce-now
  nonce: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: 13425
  says: 'and still 13,425 at the block: nothing since'
  for:
  - what
- id: withdraw
  source: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  file: ExchangeV2.sol
  lines:
  - 312
  - 317
  has: if(msg.sender != owner_)
  says: a trading wallet's withdraw is called by its owner directly and takes no signature
  for:
  - action
  - evidence-2
  - justification
- id: wallet-delegates
  source: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  file: ExchangeV2.sol
  lines:
  - 312
  - 322
  has: delegatecall(gas, sload(0x3), 0x40, calldatasize, 0, 32)
  says: WalletV2.withdraw checks only the owner and delegates to the wallet logic
  for:
  - action
  - evidence-2
  - justification
- id: connector
  call: '0xccb8bb39162208264d3413ffcc89495a3c090c39'
  fn: walletConnector()(address)
  is: '0x03d6e7b2f48120fd57a89ff0bbd56e9ec39af21c'
  says: the wallet connector new trading wallets take their logic from
  for:
  - evidence-2
- id: latest-logic
  call: '0x03d6e7b2f48120fd57a89ff0bbd56e9ec39af21c'
  fn: latestLogic_()(address)
  is: '0x3b238ecb51b0929a6300e0450a684e7358b97c05'
  says: the latest wallet logic
  for:
  - action
  - evidence-2
- id: logic-withdraw-sel
  selector: '0x3b238ecb51b0929a6300e0450a684e7358b97c05'
  fn: withdraw(address,uint256)
  says: the wallet logic has withdraw
  for:
  - notes
- id: logic-eth-2300
  bytecode: '0x3b238ecb51b0929a6300e0450a684e7358b97c05'
  has: 339083156108fc02
  says: the latest logic sends ETH to CALLER with the 2,300-gas stipend (CALLER ... ISZERO PUSH2 0x08fc MUL), i.e.
    msg.sender.transfer
  for: [action, evidence-2, justification, what, notes]
- id: v1
  call: '0x03d6e7b2f48120fd57a89ff0bbd56e9ec39af21c'
  fn: getLogic(uint256)(address)
  args:
  - '1'
  is: '0x914edccf760deb72056d6dcda6727a24378417b7'
  says: logic version 1
  for:
  - evidence-2
- id: v1-eth-2300
  bytecode: '0x914edccf760deb72056d6dcda6727a24378417b7'
  has: 339083156108fc02
  says: version 1 also pays ETH to the caller with a 2,300-gas transfer
  for:
  - evidence-2
- id: v2
  call: '0x03d6e7b2f48120fd57a89ff0bbd56e9ec39af21c'
  fn: getLogic(uint256)(address)
  args:
  - '2'
  is: '0x8701cdb2a9f19e05c31ede37d48f62ed96f9437c'
  says: logic version 2
  for:
  - evidence-2
- id: v2-eth-2300
  bytecode: '0x8701cdb2a9f19e05c31ede37d48f62ed96f9437c'
  has: 339083156108fc02
  says: version 2 also pays ETH to the caller with a 2,300-gas transfer
  for:
  - evidence-2
- id: v3
  call: '0x03d6e7b2f48120fd57a89ff0bbd56e9ec39af21c'
  fn: getLogic(uint256)(address)
  args:
  - '3'
  is: '0x31a32975575a69383b129d79f36fa7189637f1f8'
  says: logic version 3
  for:
  - evidence-2
- id: v3-eth-2300
  bytecode: '0x31a32975575a69383b129d79f36fa7189637f1f8'
  has: 339083156108fc02
  says: version 3 also pays ETH to the caller with a 2,300-gas transfer
  for:
  - evidence-2
- id: v4
  call: '0x03d6e7b2f48120fd57a89ff0bbd56e9ec39af21c'
  fn: getLogic(uint256)(address)
  args:
  - '4'
  is: '0xcd0f7f12d853d000b07813963949c4c6c9e1b043'
  says: logic version 4
  for:
  - evidence-2
- id: v4-eth-2300
  bytecode: '0xcd0f7f12d853d000b07813963949c4c6c9e1b043'
  has: 339083156108fc02
  says: version 4 also pays ETH to the caller with a 2,300-gas transfer
  for:
  - evidence-2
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
- who: r-ccb8bb39, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked. A trader''s only ETH exit from its trading wallet is withdraw,
    which pays by a 2,300-gas transfer to the caller in every logic version, and every other path needs its signature;
    justification and evidence-2: the withdrawal needs no signature, but for ETH it is a 2,300-gas transfer; the
    card should say so instead of presenting withdraw as a safe exit; action: should tell traders to withdraw their
    ETH from their trading wallet before they move their account to real c (the card was edited after this answer)'
- who: reader-155, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ExchangeV2 fills a trade only with the maker''s and taker''s own ECDSA signatures and has no direct
    trade path, so it moves from signed-shortcut-lost to entry-by-own-signature-only, INFORMATIONAL. Reader correction
    on the refuter''s objections: every wallet logic sends ETH with a 2,300-gas transfer and every other exit needs
    the trader''s signature, so impact is funds-locked, the action says to withdraw ETH first, and the justification
    and second evidence say so, backed by the refuter''s bytecode checks. The open question went to the ruled-out
    notes: an index of mainnet calls shows only 4 admin calls in 2019 and no trade.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "de30044a2d192f65f2026662c7cb2f58a9adc880705d3782380f44993aaa9955"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "05d5be263ca461e6f81ccef72d349606b8b8eaddeb1a4bcbad1ba5c2e9a63468"
related: []
---

## What happens

Every published wallet version pays the caller. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [executeOrder](https://etherscan.io/address/0xccb8bb39162208264d3413ffcc89495a3c090c39#code) requires that ecrecover of each order hash returns the maker or taker named in the call.
- A trader withdraws from its [trading wallet](https://etherscan.io/address/0xccb8bb39162208264d3413ffcc89495a3c090c39#code) by calling withdraw itself; every wallet logic sends ETH with a 2,300-gas transfer.

## Reviewer notes

### Mechanism

Every published wallet version pays the caller. The latest logic sends ETH to CALLER with the 2,300-gas stipend (CALLER ... ISZERO PUSH2 0x08fc MUL), i.e. msg.sender.transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
