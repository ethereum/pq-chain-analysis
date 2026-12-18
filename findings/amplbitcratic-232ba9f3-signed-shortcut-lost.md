---
id: amplbitcratic-232ba9f3-signed-shortcut-lost
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-3, justification, what, notes]
- id: no-1271
  bytecode: '0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "caa1654c5b7daafeaf3a63384792dcf94e41aee1860d7df42b8a4acd2ed55bb0"
related: []
---

## What happens

A maker can still post an order on chain. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade()](https://etherscan.io/address/0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe#code) accepts an order if orders[user][hash] is set or ecrecover(...) returns the user.
- [order()](https://etherscan.io/address/0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe#code) records the caller's order on chain without a signature.
- [withdraw()](https://etherscan.io/address/0x232ba9f3b3643ab28d28ed7ee18600708d60e5fe#code) pays ETH to the caller with send(), a 2,300-gas stipend, and takes no signature.

## Reviewer notes

### Mechanism

A maker can still post an order on chain. withdraw() pays ETH out with send(), a 2,300-gas stipend. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
