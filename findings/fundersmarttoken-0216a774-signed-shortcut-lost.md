---
id: fundersmarttoken-0216a774-signed-shortcut-lost
format: 2
title: Signed transfer recovers the sender with ecrecover
status: candidate
severity: INFORMATIONAL
justification: isLiquid reads false; setLiquid asks an authority contract.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  name: FunderSmartToken
  code: verified
  code_url: https://etherscan.io/address/0x0216a774d40296b54d95352ce5b0460343b7d199#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: auth-slot
  storage: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  slot: '0x0'
  is: '0x00000000000000000000000088dc3f7554ef092ea5c750cec7dfd31d732a2794'
  says: slot 0 of the token holds the address 0x88dc3f7554ef092ea5c750cec7dfd31d732a2794
  for:
  - what
- id: auth-code
  code: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  is: contract
  says: the address in slot 0 has contract code
  for:
  - what
- id: auth-decl
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  line: 132
  has: FsTKAuthority internal fstkAuthority;
  says: the token declares the authority variable that setLiquid's modifier asks
  for:
  - notes
- id: decl
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the contract is declared here
  has: contract FunderSmartToken is Authorizable, ERC20Like {
  line: 545
  for:
  - name
- id: signed-head
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the signed transfer function's header
  has: function delegateTransferAndCall(
  line: 419
  for:
  - what
- id: signed-mods
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the signed function carries the liquid and canDelegate modifiers
  has: canDelegate
  lines:
  - 431
  - 432
  for:
  - what
- id: ecrecover
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the signed function takes the sender from ecrecover
  has: address signer = ecrecover(
  line: 436
  for:
  - evidence-1
  - what
- id: signed-debit
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the signed function debits the recovered address
  has: signerAccount.balance = signerAccount.balance.sub(value.add(fee));
  line: 449
  for:
  - what
- id: direct-head
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the direct transfer's header, with the liquid modifier
  has: function transfer(address to, uint256 value) public liquid returns (bool) {
  line: 263
  for:
  - what
- id: direct-sender
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the direct transfer takes the sender from the caller
  has: Account storage senderAccount = accounts[msg.sender];
  line: 264
  for:
  - what
- id: liquid-mod
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the liquid modifier requires isLiquid
  has: require(isLiquid);
  lines:
  - 227
  - 229
  for:
  - what
- id: delegate-mod
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: the canDelegate modifier requires isDelegateEnable
  has: require(isDelegateEnable);
  lines:
  - 235
  - 237
  for:
  - what
- id: liquid-read
  call: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  fn: isLiquid()(bool)
  is: false
  says: isLiquid reads false at the block
  for:
  - justification
  - what
- id: delegate-read
  call: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  fn: isDelegateEnable()(bool)
  is: false
  says: isDelegateEnable reads false at the block
  for:
  - what
- id: set-liquid
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: setLiquid carries the onlyFsTKAuthorized modifier
  has: function setLiquid(bool liquidity) public onlyFsTKAuthorized {
  line: 577
  for:
  - justification
  - what
- id: set-delegate
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: setDelegate carries the onlyFsTKAuthorized modifier
  has: function setDelegate(bool delegate) public onlyFsTKAuthorized {
  line: 585
  for:
  - notes
- id: auth-mod
  source: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  file: FunderSmartToken.sol
  says: onlyFsTKAuthorized asks the authority contract
  has: require(fstkAuthority.isAuthorized(msg.sender, this, msg.data));
  lines:
  - 123
  - 125
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: name
  call: '0x0216a774d40296b54d95352ce5b0460343b7d199'
  fn: name()(string)
  is: Funder Smart Token
  says: the token's name at the block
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
- who: r-0x0216a774, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: the Found-by line says the direct call still works, but isLiquid false closes transfer
    too; the card should say the token is dormant'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: isLiquid reads false; setLiquid asks an authority contract. (candidate);
    the refuter was agree, with these remarks the reader accepted as wording or stated limits: wording: the Found-by
    line says the direct call still works, but isLiquid false closes transfer too; the card should say the token
    is dormant.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover (line 436) and debit (449) in delegateTransferAndCall; liquid/canDelegate flags read false; setLiquid/setDelegate gated by authority (577, 585); no 1271 selector."
  claims: "82442596bcff61cf329fa006b28d1be2b0d42a05754fc0dfb2534b35ec439d75"
related: []
---

## What happens

Signed transfer debits ecrecover's address; transfer debits the caller. isLiquid and isDelegateEnable read false; transfer requires isLiquid and the signed transfer requires isDelegateEnable. The code has no ERC-1271 selector. setLiquid asks an authority contract; slot 0 holds an address with code.

## Evidence

- [The signed transfer](https://etherscan.io/address/0x0216a774d40296b54d95352ce5b0460343b7d199#code) takes its sender from ecrecover.

## Reviewer notes

### Mechanism

signed-head and ecrecover: the signed function recovers the sender; signed-debit debits it. direct-head and direct-sender: transfer debits the caller. no-1271: the selector check. liquid-read and delegate-read: both flags read false; liquid-mod and delegate-mod: both modifiers require them; set-liquid, set-delegate and auth-mod: the setters ask an authority contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The authority contract's answer for any caller is not read here (auth-mod shows only that the setters ask it).

### Questions

- Whether the authority lets any caller call setLiquid is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
