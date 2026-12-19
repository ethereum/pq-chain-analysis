---
id: biteyeexchange-39fbd114-entry-by-own-signature-only
format: 2
title: BitEye traders whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Moving to real code unprepared stops a trader trading and locks its ETH unless its new code accepts
  a 2,300-gas send.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  name: BitEyeExchange
  label: BitEye 1
  code: verified
  code_url: https://etherscan.io/address/0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7#code
  copies: 3
  family: 5baafa54a5d224e943fc47d84a4a6033
  upgradeable: 'no'
  admin: '0xbbbce6a05d4fb741e435583217e06393518d8083'
value:
  usd: 2205
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell traders to withdraw their ETH and finish trading here before their accounts take real code.
evidence_level: source
checks:
- id: sender
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  line: 222
  has: require(msg.sender == addrs[2] || msg.sender == addrs[3] || msg.sender == addrs[4]);
  says: trade may be sent by the buyer, the seller or the exchange signer
  for:
  - evidence-1
  - what
- id: order-sigs
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 227
  - 228
  has: require(isValidSignature(addrs[3], sellHash, v[1], rs[2], rs[3]));
  says: trade checks the buyer's and the seller's signatures over their orders whoever sends it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-signer
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  line: 231
  has: require(isValidSignature(addrs[4], tradeHash, v[2], rs[4], rs[5]));
  says: trade also checks a trusted exchange signer's signature
  for:
  - what
- id: recover
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 335
  - 336
  has: return signer == ecrecover(
  says: isValidSignature only compares the ecrecover result with the named address; no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 129
  - 133
  has: bytes32 hash = keccak256(this, msg.sender, token, amount, nonce);
  says: withdraw debits the caller's balance and checks only an exchange signer's signature
  for:
  - notes
- id: deposit
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  line: 125
  has: balances[address(0)][msg.sender] = safeAdd(balances[address(0)][msg.sender], msg.value);
  says: ETH deposits are credited to the depositor
  for:
  - whose
- id: trader-balance
  call: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  fn: balances(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x6bde362ffcab969140c54a18882fdf2b06353209'
  is: '464725665308000000'
  says: one trader holds 0.4647 ETH in the exchange
  for:
  - whose
- id: fee-balance
  call: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  fn: balances(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x6f56cc5a19bd3bff23c7cab0120a77a514f2414d'
  is: '61074857566800700'
  says: the fee account holds 0.0611 ETH in the exchange
  for:
  - whose
- id: paused
  call: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  fn: paused()(bool)
  is: false
  says: trading is not paused at the block
  for:
  - evidence-3
- id: signer-trusted
  call: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  fn: signers(address)(bool)
  args:
  - '0xa02689b025127661b3a6866fd108e6c76d199d88'
  is: true
  says: the exchange signer of the 2018 trade is still trusted
  for:
  - evidence-3
- id: signer-code
  code: '0xa02689b025127661b3a6866fd108e6c76d199d88'
  is: empty
  says: that signer's account has no real code
  for:
  - notes
- id: owner
  call: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  fn: owner()(address)
  is: '0xbbbce6a05d4fb741e435583217e06393518d8083'
  says: the owner who can add and remove signers and pause
  for:
  - notes
- id: owner-code
  code: '0xbbbce6a05d4fb741e435583217e06393518d8083'
  is: empty
  says: the owner is an account without real code
  for:
  - notes
- id: trade-tx
  tx: '0x2fb13e5260b500dc1f28fd5e221e48a6882125bbd47b800aa68db26485f75bb3'
  to: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  ok: true
  says: a 2018 trade sent by the exchange signer 0xa026...9d88 succeeded
  for:
  - evidence-3
- id: eth-send
  source: '0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7'
  file: BitEyeExchange.sol
  lines:
  - 138
  - 141
  has: require(msg.sender.send(amount));
  says: withdraw pays ETH with send (2,300 gas) and tokens with the token's transfer
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39fbd114, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: ETH leaves only by withdraw''s msg.sender.send (2,300 gas) and every other ETH exit (trade)
    needs the trader''s signature; per AGENTS.md impact must be funds-locked, not liveness; action/justification/evidence-2:
    ''withdrawals ask no trader signature'' and ''deposits stay withdrawable'' overstate the exit for a trader with
    code; the action should be to withdraw ETH and finish trading before migrating; what/notes: the card should
    say the exchange looks dormant (last recovery block 8,015,219 in  (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BitEyeExchange: traders have no direct way to trade; every trade needs the trader''s own signed
    order, so this is not a signed shortcut. Moved to entry-by-own-signature-only, PQ-21 INFORMATIONAL. Refuter
    objected that ETH leaves only by a 2,300-gas send (line 139) and trade needs the trader''s signature: reader
    set impact funds-locked per AGENTS.md and corrected the action and evidence to say withdraw ETH before migrating.
    The refuter''s dormancy point was overruled: the card claims no activity and no guard shuts the path.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (lines 222, 227-228) checks buyer and seller ECDSA signatures whoever sends it; isValidSignature is bare ecrecover; withdraw pays ETH by send (line 139)"
  claims: "e883822a90c419749456358d135f032398eb2d19ab4b4d2c8a7eac8a73ebf5ed"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdraw itself (an exchange signer signs the request), so its code runs first and warms it for the 2,300-gas send; the sender of a trade calls each trader's wallet first, whose code vouches for its order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdraw itself (an exchange signer signs the request), so its code runs first and warms it for the 2,300-gas send"
  claims: "e883822a90c419749456358d135f032398eb2d19ab4b4d2c8a7eac8a73ebf5ed"
related: []
---

## What happens

BitEye's exchange fills a trade only when the buyer, the seller and an exchange signer each sign it with ECDSA. A trader whose account takes real code can no longer trade, and its ETH leaves only by a 2,300-gas send, unless the new code accepts one.

## Evidence

- [trade](https://etherscan.io/address/0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7#code) requires the buyer's and the seller's ECDSA signatures (lines 227-228), whoever sends the transaction.
- [withdraw](https://etherscan.io/address/0x39fbd1140cd1fc298f00c3ea64b3591de94c67e7#code) pays ETH out with send, which forwards 2,300 gas (line 139); tokens go out by the token's transfer (line 141).
- At the block trading is not paused, and the exchange signer of a [2018 trade](https://etherscan.io/tx/0x2fb13e5260b500dc1f28fd5e221e48a6882125bbd47b800aa68db26485f75bb3) is still trusted.

## Reviewer notes

### Mechanism

trade (lines 172-282) requires the sender to be the buyer, the seller or the exchange signer (line 222), then recovers the buyer's order hash to addrs[2] and the seller's to addrs[3] (lines 227-228) and the trade hash to addrs[4], which must be a trusted signer (lines 216, 231). isValidSignature (lines 325-341) is a bare ecrecover over the eth_sign prefix, with no ERC-1271 path. Only trade moves balances between traders, so no direct call does the same. withdraw (lines 129-144) debits balances[token][msg.sender] and checks only an exchange signer's signature over (this, msg.sender, token, amount, nonce), and pays ETH with msg.sender.send (2,300 gas, line 139) and tokens with the token's transfer (line 141). The only other way ETH leaves a trader's balance is trade, which needs the trader's own signature; claim and claimByTeam pay only BEY. A trader whose new code needs more than 2,300 gas to receive ETH cannot get its ETH out. cancel is onlySigner and checks the trader's signature; updateCancels (lines 150-153) lets a signer raise a trader's cancel nonce without any trader signature. Deposits are credited to msg.sender (line 125); fees are credited to feeAccount's balance (lines 257-258).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: signed-shortcut-lost (the row's old issue): no function lets a trader trade by a direct call; even a trader that sends trade must sign its order (lines 222, 227-228), so the trader's loss is entry by its own signature only.
- Ruled out: The exchange signer's key (lines 131, 216, 231) is a stored key the owner replaces with addSigner and removeSigner (lines 79-85); the owner 0xbbbc...8083 is an account without real code at the block. That is the separate rotate-signer-before-migrating row of this address, not this card.
- Ruled out: an ERC-1271 or code-size branch for signers with code: isValidSignature has none (lines 325-341).
- Ruled out: path closed: paused() is false at the block and the 2018 exchange signer 0xa026...9d88 is still trusted and has no real code; setPaused could stop trading but has not.
- Ruled out: proxy or upgrade: the tool reads no proxy and upgradeable no; the code has no delegatecall. Two other addresses run the same code; this card is this address's own state.
- Ruled out: Of the 1.2219 ETH held, 0.4647 ETH is one trader's balance and 0.0611 ETH the fee account's; the rest was not attributed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
