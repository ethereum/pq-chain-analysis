---
id: alpha-ido-86897ad4-rotate-signer-before-migrating
format: 2
title: Token sale refuses signed purchases if its validator key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator's account takes real code, and the operator can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  name: ALPHA_IDO
  code: verified
  code_url: https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code
  proxy_of: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  copies: 2
  family: 7afd33ac78c7048975a0e6ad36540e15
  upgradeable: 'yes'
  admin: '0x827d12d58de5987c607bce9845ee3a65a893866d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new validator key with setSignatureValidator before the current validator's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  line: 2144
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: the purchase signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  line: 2145
  has: return (signer == signatureValidator);
  says: the recovered address must equal the stored validator key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  line: 786
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile and has no ERC-1271 branch
  for:
  - evidence-1
- id: gate
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  line: 1211
  has: if (signatureCheckEnabled) {
  says: purchases require the validator's signature while the check is enabled
  for:
  - what
- id: gateon
  call: '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  fn: signatureCheckEnabled()(bool)
  is: true
  says: the signature check is enabled at the block
  for:
  - what
- id: validator
  call: '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  fn: signatureValidator()(address)
  is: '0x43cdccca6b24f45a8b52512b83dc1a4208f16671'
  says: the stored validator key at the block
  for:
  - what
- id: validatorcode
  code: '0x43cdccca6b24f45a8b52512b83dc1a4208f16671'
  is: empty
  says: the validator account has no code at the block, so its signatures count today
  for:
  - what
- id: setter
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  lines:
  - 1416
  - 1420
  has: signatureValidator = newValidator;
  says: setSignatureValidator stores a new validator key, callable by the operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opmod
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  line: 1120
  has: if (_msgSender() != operatorAddress) {
  says: onlyOperator admits only the stored operator address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator
  call: '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  fn: operatorAddress()(address)
  is: '0xbedc6b8863ced24568967cdb08460fceefb5c4ae'
  says: the operator that can replace the key and reopen the sale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operatornonce
  nonce: '0xbedc6b8863ced24568967cdb08460fceefb5c4ae'
  is: 25
  says: the operator account has sent 25 transactions, so it is a live key
  for:
  - justification
- id: saleend
  call: '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  fn: saleEndTime()(uint64)
  is: 1753367400
  says: the sale ended on 2025-07-24
  for:
  - what
- id: preend
  call: '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  fn: preOrderEndTime()(uint64)
  is: 1752760800
  says: the pre-order window ended on 2025-07-17
  for:
  - what
- id: saleperiod
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  lines:
  - 1343
  - 1357
  has: saleEndTime = _newSaleEndTime;
  says: setSalePeriod (onlyOperator) sets a new sale window
  for:
  - what
- id: preperiod
  source: '0xd92b8467f5a9053bc98683731680a94e4231991d'
  file: innmind/idoAlphaProdProxy.sol
  lines:
  - 1319
  - 1332
  has: preOrderEndTime = _newEndTime;
  says: setPreOrderPeriod (onlyOperator) sets a new pre-order window
  for:
  - what
- id: diamb
  call: '0x403495a14aafa70136a7ae74c9ca67721069ce33'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  is: '355555555000000000000000000'
  says: the proxy holds 355,555,555 DiambraAI sale tokens, unpriced
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86897ad4d42d0ddab13d257e5ae5c9f85cc840fb'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-86897ad4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the ALPHA_IDO sale accepts signed purchases only with an ECDSA signature
    from the stored validator 0x43cd…6671 (no code), no ERC-1271; the live operator can replace it with setSignatureValidator;
    sale windows ended July 2025 and can be reopened. Refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature recovers with ecrecover and compares to signatureValidator (lines 2144-2145); operator EOA can replace it (1416) and reopen the ended windows (1319, 1343)"
  claims: "bc36f8a3deea1ee2f4abc006ba72d4e31b9c55fe5ff82c76ad360e5f6f7dc24d"
related: []
---

## What happens

Signed purchases need an ECDSA signature from a stored validator key that the operator can replace. Its sale windows closed in July 2025, and the operator can reopen them. If the validator's account takes real code, signed purchases fail until the key is replaced; an EIP-7702 delegation still works.

## Evidence

- [verifySignature](https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code) recovers the buyer's signature with ECDSA and compares it with the stored signatureValidator.
- [setSignatureValidator](https://etherscan.io/address/0xd92b8467f5a9053bc98683731680a94e4231991d#code) lets the [operator](https://etherscan.io/address/0xbedc6b8863ced24568967cdb08460fceefb5c4ae) set a new validator key.

## Reviewer notes

### Mechanism

preOrder and buyTokens call _checkBuyData, which, while signatureCheckEnabled is true (true at the block), requires verifySignature: it hashes buyer, deadline, allocation, referrer and fees, recovers the signer with OpenZeppelin's ECDSA (the ecrecover precompile, all gas forwarded) and compares it with signatureValidator (lines 2128-2145). setSignatureValidator (onlyOperator, line 1416) replaces the key; the operator is an EOA with nonce 25 at the block. The validator key is an EOA with no code and nonce 0. The sale windows ended (saleEndTime 1753367400, preOrderEndTime 1752760800); setSalePeriod and setPreOrderPeriod (onlyOperator) can reopen them. The proxy holds 355,555,555 DiambraAI tokens (unpriced) and no ETH, USDT or USDC; withdrawOtherToken (alphaFeeReceiver) and burnFreeTokens (operator) move the sale token out without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: verifySignature has none; the ECDSA library calls ecrecover only (line 786).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a signature checked later on chain by another party: the validator's signature is checked in the same purchase call that uses it.
- Ruled out: path closed for good: the windows ended in July 2025, but the operator, an EOA that has sent transactions, can reopen them and can also switch the signature check off with setSignatureCheck or let an allowlisted buyer use allowedBuy without a signature.
- Ruled out: an unused implementation: this is the proxy users call, initialized, with two pre-orders recorded (preOrdersCount 2).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
