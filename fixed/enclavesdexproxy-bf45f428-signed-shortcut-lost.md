---
id: enclavesdexproxy-bf45f428-signed-shortcut-lost
format: 2
title: EnclavesDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders and signed withdrawals stop for accounts with real code; order() and withdraw()
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf45f4280cfbe7c2d2515a7d984b8c71c15e82b7'
  name: EnclavesDEXProxy
  code: verified
  code_url: https://etherscan.io/address/0xbf45f4280cfbe7c2d2515a7d984b8c71c15e82b7#code
  copies: 2
  family: 54c1454e58eff3293036c56cc5464a1b
  admin: '0x0b2df89a0f816144c50400cac69f25ded20e774f'
value:
  usd: 13144
  whose: mixed
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() and to withdraw directly.
evidence_level: source
checks:
- id: proxy
  source: '0xbf45f4280cfbe7c2d2515a7d984b8c71c15e82b7'
  file: EnclavesDEXProxy.sol
  line: 276
  has: let result := delegatecall(gas, impl, add(data, 0x20), mload(data), 0, 0)
  says: the proxy forwards every call to its implementation with delegatecall
  for:
  - what
- id: impl
  call: '0xbf45f4280cfbe7c2d2515a7d984b8c71c15e82b7'
  fn: getImplementation()(address)
  is: '0xed06d46FFB309128C4458A270C99c824dc127f5D'
  says: the code that runs is the verified EnclavesDEX at 0xed06d46f...
  for:
  - what
- id: trade
  source: '0xed06d46ffb309128c4458a270c99c824dc127f5d'
  file: EnclavesDEX.sol
  line: 503
  has: (orders[_user][orderHash] || checkSig(tradeABIHash, orderHash, _v, _r, _s, _user)) &&
  says: an order is fillable if its maker placed it on chain or checkSig accepts the maker's signature
  for:
  - evidence-1
  - justification
  - what
- id: sig
  source: '0xed06d46ffb309128c4458a270c99c824dc127f5d'
  file: EnclavesDEX.sol
  line: 494
  has: return (ecrecover(keccak256(_abiHash, _hash), _v, _r, _s) == _user);
  says: checkSig compares the ecrecover result with the named user and asks nothing else
  for:
  - evidence-1
  - what
- id: presigned
  source: '0xed06d46ffb309128c4458a270c99c824dc127f5d'
  file: EnclavesDEX.sol
  line: 545
  has: require(checkSig(withdrawABIHash, hash, _v, _r, _s, _user));
  says: a signed withdrawal request is accepted through the same checkSig
  for:
  - what
- id: order
  source: '0xed06d46ffb309128c4458a270c99c824dc127f5d'
  file: EnclavesDEX.sol
  line: 389
  has: orders[msg.sender][orderHash] = true;
  says: order() stores the caller's own order with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xed06d46ffb309128c4458a270c99c824dc127f5d'
  file: EnclavesDEX.sol
  lines:
  - 339
  - 341
  has: withdrawUser(_amount, msg.sender);
  says: withdraw() pays the caller from its own balance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: deposit
  source: '0xed06d46ffb309128c4458a270c99c824dc127f5d'
  file: EnclavesDEX.sol
  line: 297
  has: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);
  says: ETH sent in is credited to the depositor's own balance
  for:
  - whose
- id: fee
  call: '0xbf45f4280cfbe7c2d2515a7d984b8c71c15e82b7'
  fn: feeAccount()(address)
  is: '0xE03793e63776CF69fe42414ED03bB924d4d9157e'
  says: the operator's fee account
  for:
  - whose
- id: feebal
  call: '0xbf45f4280cfbe7c2d2515a7d984b8c71c15e82b7'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xE03793e63776CF69fe42414ED03bB924d4d9157e'
  is: '1142960592946287569'
  says: ETH credited to the fee account inside the contract
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf45f428, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: users is wrong; 1.14 ETH of the 7.095 ETH is the fee account''s (operator) balance, so
    mixed (or null) (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EnclavesDEX proxy (implementation read from Sourcify): signed orders and signed withdrawals recover
    with ECDSA; order() and withdraw() stay open. The refuter objected to whose=users (1.14 ETH of the 7.095 ETH
    is credited to the operator''s fee account): whose is now mixed with the fee checks. INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EnclavesDEX.sol:494 checkSig is ecrecover only, order() at 389 and withdraw at 339 need no signature; proxy impl matches; all checks ok"
  claims: "48f1f1764717e4ee7e3c3cc03e2eb23abdae5bc4add2ff9c05e94b6bdc9f5e91"
related: []
---

## What happens

EnclavesDEX, an EtherDelta-style exchange, fills an order that its maker placed on chain or signed with ECDSA, and pays a signed withdrawal. A maker whose account takes real code loses the signed paths; order() and withdraw() stay open. An EIP-7702 delegation keeps working.

## Evidence

- [checkSig](https://etherscan.io/address/0xed06d46ffb309128c4458a270c99c824dc127f5d#code) compares the ecrecover result with the maker named in the call; trade() fills an order that passes it.
- [order()](https://etherscan.io/address/0xed06d46ffb309128c4458a270c99c824dc127f5d#code) stores the caller's order with no signature, so the maker can place it directly.
- [withdraw()](https://etherscan.io/address/0xed06d46ffb309128c4458a270c99c824dc127f5d#code) pays the caller's own balance with no signature.

## Reviewer notes

### Mechanism

The address is a proxy (EnclavesDEXProxy) whose fallback delegate-calls the implementation read by getImplementation(), 0xed06d46f... (EnclavesDEX, verified on Sourcify, solc 0.4.21). In the implementation trade() calls availableVolumeEnclaves, which accepts orders[user][hash] or checkSig(...) (ecrecover == user, line 494); cancelOrder and withdrawPreSigned use the same checkSig. order() (line 389) stores the caller's order and withdraw() (line 339) pays msg.sender from its own balance, so each signed act has a direct twin. Because cancelOrder needs orders[msg.sender][hash], a maker with real code calls order() with the same terms first, or withdraws so the order cannot fill. The proxy admin (an account with no code at the block) can propose an implementation and install it after two weeks (proxy lines 256-270); nothing is pending (proposedImplementation is zero). The ecrecover calls in the implementation's bytecode forward all gas (GAS before CALL), so no fixed-gas fault. Idle: one call to the proxy in the 90 days before the block (dossier use), last at block 26,322,982; it holds 7.095 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas for ecrecover: the implementation compiled by solc 0.4.21 pushes GAS before the CALL at offsets 0x18d7 and 0x198c, and the proxy delegate-calls with all gas; no PQ-14.
- Ruled out: ERC-1271: checkSig only recovers with ecrecover, there is no code-size branch.
- Ruled out: rechecked later: a signed order is checked when a taker fills it, but the maker can cancel it by posting it with order() and calling cancelOrder, or withdraw its balance directly, so migrating adds nothing (not PQ-15).
- Ruled out: ETH exit to a maker with real code uses transfer (2,300 gas) on both the signed and the direct path, so it is not locked by the signature path alone; not asserted on the card.
- Ruled out: copies: the row counts 2 addresses with this code; only this proxy is described.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
