---
id: extoke-97c9e0ec-signed-shortcut-lost
format: 2
title: "ExToke ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  name: ExToke
  code: verified
  code_url: https://etherscan.io/address/0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7dc4e3fc9c7cb5be76717ed7877bf461dcdb1a7'
value:
  usd: 1634
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: trade-sig
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  line: 366
  has: (orders[user][hash] || ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s)
    == user) &&
  says: trade() takes an order posted on chain or one whose ECDSA signer is the maker
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: order-onchain
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  lines:
  - 356
  - 358
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post an order by calling directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  line: 324
  has: tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  lines:
  - 328
  - 331
  has: msg.sender.transfer(amount);
  says: withdraw() pays the caller with a 2,300-gas transfer and takes no signature
  for: [action, what, justification, notes]
- id: no-proxy
  storage: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  is: '905325800000000000'
  says: the contract holds about 0.9 ETH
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
- who: r-97c9e0ec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ExToke (verified, a 2018 EtherDelta-style exchange). trade() (line 366) fills an order the maker
    posted on chain or signed with ECDSA, and order()/cancelOrder() let the same maker act directly. Re-rated LOW
    -> INFORMATIONAL PQ-19, impact funds-locked: per AGENTS.md and the lead''s DMEX ruling on #874, withdraw() (line
    331) is the only ETH exit and pays by a 2,300-gas transfer; trades only swap balances inside the exchange. Holds
    0.905 ETH, almost all users'' deposits. No proxy and no ERC-1271 path. Reader correction before the refuter:
    impact funds-locked (the author had liveness). The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade-sig (ExToke.sol:366) takes on-chain order or maker ecrecover; order() (356-358) is the surviving direct path, as PQ-19 defines"
  claims: "9431da13bcac450e27c35a6577b6016d195a37482d8ae6b621160748811af9f0"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "f3e38c0c1d89133fd157328e1f07cce35ef484d9f6e2b25e45d1a22bc4ede4e3"
related: []
---

## What happens

A maker can post the same order on chain. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade()](https://etherscan.io/address/0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f#code) accepts an order posted on chain or one whose ECDSA signer is the maker.

## Reviewer notes

### Mechanism

A maker can post the same order on chain. withdraw() pays the caller with a 2,300-gas transfer and takes no signature. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
