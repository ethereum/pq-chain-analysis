---
id: optionsexchange-91923a5f-entry-by-own-signature-only
format: 2
title: OptionsExchange refuses orders from accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code cannot have an order filled; its ETH leaves only by a 2,300-gas
  transfer.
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
action: Tell makers to withdraw their ETH and tokens before moving an account to real code; a 2,300-gas transfer
  may fail for code.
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
  for:
  - evidence-2
  - justification
  - what
  - whose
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
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: EIP-8151 still recovers an account that holds an EIP-7702 delegation
  for:
  - action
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdrawETH itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the sender of an order calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdrawETH itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "fd32e48a0f09e0ee34943bf38ad83cf147d4e01387e69de807f859ba09305268"
related: []
---

## What happens

OptionsExchange fills a maker's option order when ECDSA recovers the maker in the call. A maker whose account takes real code loses this path; an EIP-7702 delegation still works. It can still fill another order, trade or close options; ETH leaves by a 2,300-gas transfer and tokens directly.

## Evidence

- [fillOptionOrder](https://etherscan.io/address/0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0#code) requires ecrecover of the order hash to equal the maker named in the call; no ERC-1271 branch exists.
- The [same source](https://etherscan.io/address/0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0#code) pays ETH by a 2,300-gas transfer code may refuse, and lets the buyer trade or seller close directly.
- The [contract](https://etherscan.io/address/0x91923a5fe80e1246aa137e8bcc0ec94d42432ab0#code) has no upgrade function and holds 0 ETH at the block; its admin can change the admin.

## Reviewer notes

### Mechanism

fillOptionOrder (OptionsExchange.sol, lines 236-257) requires getOptionState to be Available (182-209: valid, uncancelled, unfilled, unexpired), hashes the order with getOptionHash (161-179) and requires ecrecover(keccak256("\x19Ethereum Signed Message:\n32", optionHash), v, r_s[0], r_s[1]) == tokenA_tokenB_maker[2] (247). The maker becomes seller or buyer through getSeller/getBuyer (213-224), with msg.sender the other side; payForOption (227-233) moves the premium between balances and takes 1% to admin; transferUserToOption (142-146) moves the seller's token A into the option; optionTaker[optionHash] = msg.sender marks it filled (255). No ERC-1271 path exists. Under EIP-8151 ecrecover returns nothing once the maker's account has real code, so the maker cannot have an order filled, even one signed before migrating; a 7702 delegation still recovers. The maker's other actions are direct calls: cancelOptionOrder (260-273), withdrawETH/withdrawToken (111-132), tradeOption (293-312, msg.sender == buyer), closeOption (315-330, msg.sender == seller). The taker needs no signature (236-257). admin changes only admin (98-101) and receives the fee (232); fee_ratio has no setter; there is no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct call that places an order as maker: fillOptionOrder (236-257) is the only function that sets optionTaker, and it requires the maker's signature (247).
- Ruled out: An ERC-1271 path for a maker with real code: neither isValidSignature selector is in the runtime code and line 247 uses ecrecover only.
- Ruled out: Something failing with nobody migrating: ecrecover is the built-in called with all gas, no fixed gas amount; the dossier has no replay and no transaction is cited.
- Ruled out: A signature another party relies on and the contract checks again later: the maker's signature is checked in the same call that fills the order (247), so this is a notice, not a rated finding.
- Ruled out: A locked balance or right: withdrawETH and withdrawToken (111-132) pay the caller's own balance directly; tradeOption and closeOption act for the buyer and seller by direct call (305, 325); cancelOptionOrder is a direct call by the maker (268).
- Ruled out: Implementation code not used on its own: this is the deployed contract, not a proxy (EIP-1967 slot empty, no upgrade function); admin() is 0x000fb8369677b3065de5821a86bc9551d5e5eab9 and the dossier lists no copy.
- Ruled out: A team fix on this path: the admin changes only the admin (98-101) and receives the fee (232); fee_ratio has no setter and the code has no upgrade function.
- Ruled out: Dormant or closed: the header shows 0 transactions in 90 days and the address holds 0 ETH at the block; the code has no pause switch, so the order path stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
