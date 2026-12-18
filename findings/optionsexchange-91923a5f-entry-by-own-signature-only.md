---
id: optionsexchange-91923a5f-entry-by-own-signature-only
format: 2
title: "OptionsExchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  name: OptionsExchange
  code: verified
  code_url: https://etherscan.io/address/0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x000fb8369677b3065de5821a86bc9551d5e5eab9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: fill-fn
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 236
  - 242
  has: function fillOptionOrder(
  says: fillOptionOrder takes an offchain order and the maker's signature
  for:
  - what
- id: recover
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  line: 247
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", optionHash), v, r_s[0], r_s[1]) == tokenA_tokenB_maker[2]);
  says: fillOptionOrder requires ecrecover of the order hash to equal the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fill
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  line: 255
  has: optionTaker[optionHash] = msg.sender;
  says: filling marks the option active with the caller as taker
  for:
  - what
- id: taker
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 248
  - 249
  has: address seller = getSeller(tokenA_tokenB_maker[2], msg.sender, makerIsSeller);
  says: the caller becomes the option's other side with no signature of its own
  for:
  - what
- id: trade
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 293
  - 305
  has: require(msg.sender == buyer);
  says: tradeOption acts for the option's buyer by direct call
  for:
  - evidence-2
  - what
- id: close
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 315
  - 325
  has: require(msg.sender == seller);
  says: closeOption pays the option's seller by direct call
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 111
  - 116
  has: msg.sender.transfer(amount);
  says: withdrawETH pays the caller's own balance with no signature
  for: [evidence-2, justification, what, whose, action, notes]
- id: withdraw-token
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 127
  - 132
  has: require(Token(token).transfer(msg.sender, amount));
  says: withdrawToken pays the caller's own token balance with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: deposit
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 105
  - 107
  has: userBalance[msg.sender][0] = userBalance[msg.sender][0].add(msg.value);
  says: deposits are credited to the caller's own balance
  for:
  - whose
- id: cancel
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 260
  - 273
  has: require(msg.sender == tokenA_tokenB_maker[2]);
  says: the maker cancels its own order by a direct call
  for:
  - notes
- id: change-admin
  source: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  file: OptionsExchange.sol
  lines:
  - 98
  - 101
  has: function changeAdmin(address _admin) external {
  says: changeAdmin lets the admin replace the admin address
  for:
  - evidence-3
- id: no-1271
  selector: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - evidence-3
- id: no-upgrade2
  selector: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - evidence-3
- id: impl-slot
  storage: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  is: 0
  says: this address holds 0 ETH at the block
  for:
  - evidence-3
- id: code
  code: '0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0'
  is: contract
  bytes: 5942
  says: the address runs 5,942 bytes of contract code at the block
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: Delegation still recovers. Real code needs a prior vouch in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [action, what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-91923a5f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: set funds-locked, not liveness: a maker''s only ETH exit is withdrawETH''s msg.sender.transfer(amount)
    (OptionsExchange.sol line 114, 2,300-gas stipend), and its other path (fillOptionOrder, line 247) needs its
    signature, so code that refuses the stipend locks the maker''s ETH (AGENTS.md, Severity).; justification: ''nothing
    it holds is locked'' is wrong for ETH; say the maker''s ETH leaves only by a 2,300-gas transfer that its new
    code must accept.; what-3: ''and withdraw its balance'' overstat (the card was edited after this answer)'
- who: reader-154, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OptionsExchange: fillOptionOrder recovers the maker with ecrecover and requires it to equal the
    named maker (OptionsExchange.sol 247); no ERC-1271 path exists. The maker has no direct-call way to have an
    order filled, so the card moves from PQ-19 to PQ-21, INFORMATIONAL. ETH leaves only by withdrawETH''s 2,300-gas
    transfer (111-116) and tokens by withdrawToken (127-132); a 2,300-gas transfer may fail for code, so impact
    is funds-locked. Refuter objected to the ETH exit wording; corrected justification, what-3, evidence-2 and action.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: OptionsExchange fillOptionOrder recovers the maker with ecrecover and requires it to equal the maker; no ERC-1271 path exists; ETH exits by a 2,300-gas transfer and tokens directly."
  claims: "fd32e48a0f09e0ee34943bf38ad83cf147d4e01387e69de807f859ba09305268"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "fc7f50ec82bc38e5f68819477d57cdf91aa95e65d42130e40145f35d29994e92"
related: []
---

## What happens

A buyer can trade and a seller can close directly. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [fillOptionOrder](https://etherscan.io/address/0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0#code) requires ecrecover of the order hash to equal the maker named in the call; no ERC-1271 branch exists.
- The [same source](https://etherscan.io/address/0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0#code) pays ETH by a 2,300-gas transfer code may refuse, and lets the buyer trade or seller close directly.
- The [contract](https://etherscan.io/address/0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0#code) has no upgrade function and holds 0 ETH at the block; its admin can change the admin.

## Reviewer notes

### Mechanism

A buyer can trade and a seller can close directly. withdrawETH pays the caller's own balance with no signature. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
