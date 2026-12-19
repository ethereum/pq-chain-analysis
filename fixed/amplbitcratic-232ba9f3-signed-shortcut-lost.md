---
id: amplbitcratic-232ba9f3-signed-shortcut-lost
format: 2
title: Exchange traders whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Signed orders stop for a maker with real code, and its ETH leaves only by a 2,300-gas send its code
  may refuse.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  name: Amplbitcratic
  code: verified
  code_url: https://etherscan.io/address/0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe#code
  copies: 3
  family: 4c01ce8adef69f3debce0114f4bd2692
  upgradeable: 'no'
  admin: '0x8d9171be891745426b226f29304d35de46b66731'
value:
  usd: 5525
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Withdraw ETH and post or cancel orders on chain before your account takes code that cannot take a 2,300-gas
  payment.
evidence_level: source
checks:
- id: signed-order
  source: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  file: Amplbitcratic.sol
  line: 228
  has: (orders[user][hash] || ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s)
    == user) &&
  says: trade() fills an order posted on chain or signed with ECDSA by the maker
  for:
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  file: Amplbitcratic.sol
  lines:
  - 218
  - 222
  has: orders[msg.sender][hash] = true;
  says: order() records the caller's order on chain with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  file: Amplbitcratic.sol
  line: 280
  has: if (!(orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the caller's on-chain order or its ECDSA signature
  for:
  - action
  - what
- id: deposits
  source: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  file: Amplbitcratic.sol
  line: 187
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH sent in is credited to the depositor's own balance
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  is: '3061599622691922605'
  says: the exchange holds 3.06 ETH at the block
  for:
  - what
- id: send-only-exit
  source: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  file: Amplbitcratic.sol
  line: 194
  has: if (!msg.sender.send(amount)) revert();
  says: withdraw() pays ETH out with send(), a 2,300-gas stipend
  for:
  - action
  - evidence-3
  - justification
- id: no-1271
  bytecode: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-232ba9f3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: withdraw() pays ETH only by send() with 2,300 gas, the sole ETH exit; a maker migrating
    to code with a costly receive cannot withdraw, so impact should be funds-locked; action: should tell makers
    to withdraw their ETH deposits (and post or cancel orders on chain) before their account takes real code (the
    card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The Bitcratic EtherDelta-style exchange fills
    orders a maker posted on chain or signed with ECDSA (line 228), and order() and cancel still work on chain,
    so only the signed path is lost. Corrections by the reader, on the refuter''s objections: impact liveness to
    funds-locked, because withdraw() is the only way ETH leaves and pays with a 2,300-gas send (line 194), and trading
    ETH away needs a counterparty; the action now tells makers to withdraw ETH first; justification rewritten; withdraw
    added as a third Evidence bullet, with the refuter''s send-only-exit and no-1271 checks. Project stays empty
    (only the explorer label names a team).'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() fills on-chain or ECDSA-signed orders (Amplbitcratic.sol:228) and order() posts with no signature (218-222); withdraw uses send (194); balance confirmed on node"
  claims: "2eff23d3a2a470717160abf14fcb8a1be6765c2555e4980b498d895d68b4c542"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; it can still post orders on chain, and its wallet vouches for a signed order when the taker calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; settled by the holder running its own code first"
  claims: "2eff23d3a2a470717160abf14fcb8a1be6765c2555e4980b498d895d68b4c542"
related: []
---

## What happens

This EtherDelta-style exchange fills an order that its maker posted on chain or signed with ECDSA, and holds 3.06 ETH of deposits. A maker whose account takes real code can no longer sign orders or cancels; posting them on chain still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [trade()](https://etherscan.io/address/0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe#code) accepts an order if orders[user][hash] is set or ecrecover(...) returns the user.
- [order()](https://etherscan.io/address/0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe#code) records the caller's order on chain without a signature.
- [withdraw()](https://etherscan.io/address/0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe#code) pays ETH to the caller with send(), a 2,300-gas stipend, and takes no signature.

## Reviewer notes

### Mechanism

trade() (lines 224-235) hashes the order with sha256(this, ...) and fills it if orders[user][hash] is set or ecrecover of the personal-sign hash equals user; availableVolume (261-271) uses the same test. cancelOrder (278-283) accepts the caller's on-chain order or an ECDSA signature equal to msg.sender. order() (218-222) sets orders[msg.sender][hash] with no signature, so a maker with real code keeps both acts by direct call. Deposits are credited per user in tokens[token][user] (line 187); withdraw (191-196) and withdrawToken (206-212) need no signature. The admin (an EOA, nonce 985 at the block) can change only the admin, fee account, account-levels address and lower fees; the code has no upgrade path (EIP-1967 slot empty).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder compare ecrecover with the user only (lines 228, 264, 280).
- Ruled out: a rated issue under EIP-8151 alone: ecrecover is called with all gas by the compiler, and no replay is listed for this code.
- Ruled out: ETH withdrawal uses send (line 194), a 2,300-gas transfer; this is not an EIP-8151 effect, and a maker can still trade ETH away through an on-chain order, so the impact stays liveness.
- Ruled out: copies: the dossier names 3 addresses with this code; this card covers this address only.
- Ruled out: Liveness only: withdraw() is the only way ETH leaves the exchange and pays with a 2,300-gas send (line 194); trading ETH away needs a counterparty and is not an exit, so impact is funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
