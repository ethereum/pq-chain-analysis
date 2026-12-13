---
id: supervault-007039f3-signed-shortcut-lost
format: 2
title: SuperVault signed operator approval stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the controller can still approve an operator by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x007039f3d19da05afc533e357e4ac18cb9a4ede4'
  name: SuperVault
  project: superform
  code: verified
  code_url: https://etherscan.io/address/0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb#code
  proxy_of: '0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb'
  copies: 29
  family: f0d9040fdac1fadeccc0cdcfb8a49a89
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve operators with setOperator, a direct call, once a controller's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb'
  file: src/SuperVault/SuperVault.sol
  lines:
  - 603
  - 604
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: the signature check recovers with ECDSA and compares with the controller, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: authop
  source: '0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb'
  file: src/SuperVault/SuperVault.sol
  lines:
  - 275
  - 277
  has: isOperator[controller][operator] = approved;
  says: authorizeOperator sets the operator once the controller's signature checks
  for:
  - evidence-1
  - what
- id: setop
  source: '0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb'
  file: src/SuperVault/SuperVault.sol
  lines:
  - 246
  - 248
  has: isOperator[msg.sender][operator] = approved;
  says: setOperator lets the caller approve an operator without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb'
  file: src/SuperVault/SuperVault.sol
  line: 157
  has: _mint(receiver, shares);
  says: deposits mint vault shares to the depositors' receivers
  for:
  - whose
- id: team
  source: '0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb'
  file: src/SuperVault/SuperVault.sol
  line: 33
  has: /// @author Superform Labs
  says: the verified source names Superform Labs as author
  for:
  - project
  - what
- id: supply
  call: '0x007039f3d19da05afc533e357e4ac18cb9a4ede4'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has no shares outstanding at the block
  for:
  - what
- id: open
  call: '0x007039f3d19da05afc533e357e4ac18cb9a4ede4'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the vault accepts deposits at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-007039f3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x007039f3 is a Superform SuperVault clone (Demo SuperUSDC, verified implementation): authorizeOperator
    accepts only an ECDSA signature from the controller (lines 602-604), with no ERC-1271 path; setOperator gives
    the same approval directly. Initialized with USDC, no shares, deposits open. PQ-19, INFORMATIONAL (re-rated
    from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled: SuperVault.sol:603 recovers with ECDSA only (no ERC-1271) beside the direct twin setOperator:246, and the node shows supply 0 with deposits open at block 26438999"
  claims: "a210422a52cce9b4b2d0d3903f8f3ab3497ec77429c860c10f0456f0898729a9"
related: []
---

## What happens

This Superform vault lets a controller approve an operator by an ECDSA-signed message or by calling setOperator itself. A controller whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. At the block it has no shares and accepts deposits.

## Evidence

- [authorizeOperator](https://etherscan.io/address/0xb2fa782406453fb345cdd7f2c3586003a3fe2bbb#code) sets an operator only if ECDSA.recover returns the controller; setOperator does it for the caller.

## Reviewer notes

### Mechanism

The address is a minimal clone of the SuperVault implementation 0xb2fa7824. authorizeOperator (lines 254-284) checks the deadline and nonce, builds the EIP-712 digest and calls _isValidSignature (lines 602-605), which returns ECDSA.recover(digest, signature) == controller; on success it sets isOperator[controller][operator]. setOperator (lines 246-251) sets isOperator[msg.sender][operator] without a signature. Operators may then request, cancel and claim redemptions for the controller (_validateController, lines 575-577). Under EIP-8151 a controller whose account has real code cannot pass the signature check, but it can still call setOperator or act itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 29 addresses run this code.
- Ruled out: an ERC-1271 path for controllers with code: _isValidSignature only compares ECDSA.recover with the controller (lines 602-605).
- Ruled out: the clone being unused implementation code: it is initialized (Initializable slot is 1), has asset USDC and accepts deposits (maxDeposit is the maximum).
- Ruled out: a rated issue: nothing is locked, setOperator and direct calls by the controller stay open; no fixed gas is given to the recovery (OpenZeppelin ECDSA uses staticcall with all gas).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
