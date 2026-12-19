---
id: variabledebttoken-641f307e-signed-shortcut-lost
format: 2
title: YLDR borrowers lose signed delegation once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A borrower loses only the signed way to delegate borrowing, and only by moving to real code; the
  direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  name: VariableDebtToken
  code: verified
  code_url: https://etherscan.io/address/0xe6a2c68a4135b51b8bf8df8750d384be5084d27d#code
  proxy_of: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  copies: 7
  family: 25c0b04c7bb003d8321e0c9de85eec51
  upgradeable: 'yes'
  admin: '0xd7b1c5afc105e0e70f78b66cdfe977aef80540ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell borrowers that signed delegation stops once their account takes real code; approveDelegation from their
  own account keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e6a2c68a4135b51b8bf8df8750d384be5084d27d'
  says: the proxy's implementation slot names the VariableDebtToken code at 0xe6a2c68a
  for:
  - evidence-3
  - what
- id: proxy-code
  code: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  is: contract
  bytes: 1159
  says: the address holds 1,159 bytes of proxy code, not the token logic
  for:
  - evidence-3
  - what
- id: admin-slot
  storage: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000d7b1c5afc105e0e70f78b66cdfe977aef80540ba'
  says: the admin slot names the proxy admin, which can replace the code
  for:
  - notes
- id: token-name
  call: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  fn: name()(string)
  is: YLDR Variable Debt WETH
  says: the token names itself YLDR Variable Debt WETH
  for:
  - what
- id: underlying
  call: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the debt this token records is denominated in WETH
  for:
  - what
- id: supply
  call: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  fn: totalSupply()(uint256)
  is: '443455997306248745'
  says: the token carries 0.443 WETH of variable debt, so borrowers owe here
  for:
  - notes
- id: sig-selector
  selector: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs holds the signed delegation function
  for:
  - evidence-1
  - what
- id: direct-selector
  selector: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  fn: approveDelegation(address,uint256)
  says: the code that runs holds the direct approveDelegation function
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check for a delegator whose account has real code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check either
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  file: src/protocol/tokenization/base/DebtTokenBase.sol
  line: 58
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: the signed path requires the recovered address to equal the delegator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-writes
  source: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  file: src/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 59
  - 60
  has: _nonces[delegator] = currentValidNonce + 1; _approveDelegation(delegator, delegatee, value);
  says: after the check the signed path bumps the nonce and sets the allowance
  for:
  - what
- id: direct-call
  source: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  file: src/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 33
  - 35
  has: _approveDelegation(_msgSender(), delegatee, amount);
  says: approveDelegation sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: same-mapping
  source: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  file: src/protocol/tokenization/base/DebtTokenBase.sol
  line: 75
  has: _borrowAllowances[delegator][delegatee] = amount;
  says: both paths write the same borrow allowance entry
  for:
  - evidence-2
  - justification
  - what
- id: allowance-spent
  source: '0xe6a2c68a4135b51b8bf8df8750d384be5084d27d'
  file: src/protocol/tokenization/VariableDebtToken.sol
  lines:
  - 90
  - 92
  has: _decreaseBorrowAllowance(onBehalfOf, user, amount);
  says: the pool spends the delegator's allowance when another account borrows for it
  for:
  - what
- id: sig-live
  call: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xc06d73162E9BffbCfBF1DA59C511002A8F9155E5'
  - '0x2222222222222222222222222222222222222222'
  - '1000000000000000'
  - '2000000000'
  - '28'
  - '0x4bfacba668eccf71f3821da05b595c1e1337045fabebb31dd6c77b02bd8b5949'
  - '0x6e97332b5ca5bd860449287b15a025a0eb5383fd5a7c992c8b9781064a35da01'
  is: 0x
  says: a signed delegation from an account with no code is accepted at the block
  for:
  - evidence-3
  - what
- id: nonce-used
  call: '0x641f307e2527394e09b999fdc7726e93faa725a0'
  fn: nonces(address)(uint256)
  args:
  - '0xc06d73162E9BffbCfBF1DA59C511002A8F9155E5'
  is: '0'
  says: the signer's nonce is 0, the one the accepted signature was made for
  for:
  - notes
- id: config-borrow-off
  call: '0x6447c4390457cad03ec1baa4254cee1a3d9e1bbd'
  data: '0x35ea6a75000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x0000000000000000000000000000000000000000000005dc81122af8209e1f7200000000000000000000000000000000000000000452962577ca9879f6dbc4a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050448f164bc963c9478a1250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ade7b070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b2de9be4b2ac812b69974521fb6a0f983aade16e000000000000000000000000641f307e2527394e09b999fdc7726e93faa725a0000000000000000000000000b31a24a3820d37a18657a5609489ac7513ed5d1c00000000000000000000000000000000000000000000000000d2ec845257c1b9'
  says: the WETH reserve's configuration word (first word) has the borrowing bit (58) clear at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-641f307e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card says a borrower lets another account borrow on its behalf, but at the block
    the WETH reserve''s borrowing is off (the configuration word has the borrowing bit clear and the pool''s borrow
    reverts with error 30, Borrowing is not enabled) and the debt token''s mint, which spends the allowance, is
    onlyPool; the card should say the reserve is dormant for borrowing and that the pool''s admin could upgrade
    the pool to restore it, as the ParaSpace debt-token card does. (the card was edited after this answer)'
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is a proxy that runs the verified YLDR VariableDebtToken code for WETH: delegationWithSig
    recovers the signer with ecrecover and requires it to equal the delegator, with neither ERC-1271 selector in
    the code, while approveDelegation writes the same borrow allowance for the caller. A borrower whose account
    takes real code loses the signed way and an EIP-7702 delegation keeps it; the direct call stays open. A migration
    notice, INFORMATIONAL under PQ-19. The refuter showed the card presented borrowing as available while the WETH
    reserve''s borrowing is off at the block, so the card now says the delegation is dormant until the pool''s admin
    reopens it, backed by the reserve configuration word it read, and names that reopening. The card was checked
    again after the correction and the check accepted it.'
- who: "reader-89"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The corrected card holds at block 26,438,999: the proxy runs the verified VariableDebtToken code whose delegationWithSig recovers the signer with ecrecover and compares it with the delegator, with neither ERC-1271 selector present, while approveDelegation writes the same allowance for the caller; the card now states that borrowing is off for this reserve at the block, backed by the reserve configuration word."
  claims: "b2c581e797ed0584d452c838595fb974b477671e2fd16b9a570b21b4c09a2734"
related: []
---

## What happens

The proxy runs YLDR's WETH debt-token code. A borrower delegates borrowing by signature or a direct approveDelegation; borrowing is off for this reserve until the pool's admin reopens it. A borrower whose account takes real code loses the signed way; a delegation keeps it, the direct call works.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xe6a2c68a4135b51b8bf8df8750d384be5084d27d#code) requires the recovered address to equal the delegator; it never asks the delegator's account.
- [approveDelegation](https://etherscan.io/address/0xe6a2c68a4135b51b8bf8df8750d384be5084d27d#code) sets the caller's own borrow allowance without a signature, and nothing blocks a direct call.
- [The proxy](https://etherscan.io/address/0x641f307e2527394e09b999fdc7726e93faa725a0#code) runs that code and accepts a signed delegation from an account with no code.

## Reviewer notes

### Mechanism

The proxy at this address delegates to VariableDebtToken 0xe6a2c68a4135b51b8bf8df8750d384be5084d27d (EIP-1967 implementation slot). delegationWithSig (DebtTokenBase.sol, lines 38-61) requires delegator != 0 and block.timestamp <= deadline, builds the EIP-712 digest with the delegator's nonce, requires ecrecover(digest) == delegator (line 58), bumps the nonce and calls _approveDelegation. approveDelegation (lines 33-35) calls the same _approveDelegation with _msgSender() as the delegator. _approveDelegation writes _borrowAllowances[delegator][delegatee] = amount (line 75); the pool spends that allowance when another account borrows for the delegator (VariableDebtToken.sol, lines 90-92). Both paths set the same entry to the same value, so the direct call does the same act. The signed path has no other guard: no pause, window, cap or per-sender counter. Nothing in the source calls isValidSignature and neither ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns no address for a delegator with real code, so its signed delegation is refused and it must call approveDelegation itself; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a delegator with real code: neither isValidSignature selector is in the implementation's runtime code, and delegationWithSig has no such branch (lines 38-61).
- Ruled out: another recovery site: ecrecover appears once in the verified source of the code that runs, in delegationWithSig (line 58).
- Ruled out: a closed or dormant signed path: delegationWithSig checks only the zero delegator, the deadline and the nonce (lines 47-58); no pause, window or cap applies, and a signed delegation from an account with no code succeeds at the block.
- Ruled out: a fixed gas amount: the source gives ecrecover no gas limit, so the 3,100 more gas a cold recovery costs cannot make this call fail on gas.
- Ruled out: an implementation never used alone: this is the proxy, it carries live variable debt (totalSupply 443,455,997,306,248,745 wei) and was called 3 times in the 90 days to the block.
- Ruled out: another copy of this code: 6 other addresses run it, each is its own row, and every state read here is this address's own.
- Ruled out: a replay of a real signed delegation: the study's record holds none for this code, so the card rests on the source and on a signed delegation that succeeds at the block, not on a real transaction.
- Ruled out: a project slug: the verified source names YLDR only in the token's own name, not in an author or copyright line, so project is left empty.
- Ruled out: a live borrow path: the WETH reserve's configuration word has the borrowing bit clear at the block, so the delegation is dormant, not closed (config-borrow-off).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
