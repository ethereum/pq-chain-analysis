---
id: exchangev2-ccb8bb39-entry-by-own-signature-only
format: 2
title: Traders whose accounts take real code can no longer trade on this exchange
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves its account to real code; ETH then leaves its trading wallet only by
  a 2,300-gas transfer.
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
action: 'Withdraw ETH from the trading wallet before moving a trader account to real code: it is sent with a 2,300-gas
  transfer.'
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
  for:
  - action
  - evidence-2
  - justification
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends the wallet's withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the order book that submits a trade calls each trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner sends the wallet's withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "de30044a2d192f65f2026662c7cb2f58a9adc880705d3782380f44993aaa9955"
related: []
---

## What happens

This exchange fills a trade only if maker and taker both signed it with ECDSA, and only its order book account may submit it. A trader whose account takes real code can no longer trade here; an EIP-7702 delegation keeps working. The order book account has sent nothing since block 15,000,000.

## Evidence

- [executeOrder](https://etherscan.io/address/0xccb8bb39162208264d3413ffcc89495a3c090c39#code) requires that ecrecover of each order hash returns the maker or taker named in the call.
- A trader withdraws from its [trading wallet](https://etherscan.io/address/0xccb8bb39162208264d3413ffcc89495a3c090c39#code) by calling withdraw itself; every wallet logic sends ETH with a 2,300-gas transfer.

## Reviewer notes

### Mechanism

executeOrder (lines 653-830) first checks __executeOrderInputIsValid__ (line 1034: msg.sender must be the stored order book account; order expiry blocks; both trading wallets must exist; a quote token; non-zero amounts), then __signatureIsValid__ (lines 1417-1435) for the maker (ownedExternalAddressesAndTokenAddresses[0]) and the taker ([2]): ecrecover over the eth_sign-prefixed order hash must equal that address. No ERC-1271 or code-size branch. A failed check returns false through error() without reverting. On success __executeTokenTransfer__ moves balances between the two users' WalletV2 contracts. No function trades without both signatures. The owner (an account with no code, nonce 110) can replace the order book account with setOrderBookAcount (lines 881-891). The WalletV2 code in the same source lets its owner withdraw by a direct call (lines 312-317, msg.sender == owner_).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call trade that would make this a signed shortcut: executeOrder and batchExecuteOrder are the only trade paths and both require the two signatures.
- Ruled out: a closed path: the order book account and the owner hold no code and are presumed live keys; the owner can also set a new order book account.
- Ruled out: sampled LogOrderFilled windows of 2,000 blocks from 7,600,000, 8,500,000 and 9,500,000 hold no fills from this address; this says nothing about use outside them.
- Ruled out: the exchange's own nonce is 1, so addNewUser never created a trading wallet here; wallets could still come from the previous exchange through retrieveWallet.
- Ruled out: no fill on record: an index of mainnet transactions and internal calls (XATU, a lead read by the reader) shows only 4 calls to this address, all in blocks 7,032,684 to 7,069,855 and none of them a trade; nothing here rests on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
