---
id: escrow-7f625ba7-rotate-signer-before-migrating
format: 2
title: Escrow's operator key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits and signed withdrawals stop if the operator account takes real code; the admin can set a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f625ba70fa13694218cd68b14f99eef3518ec7c'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x74d61bcced0e2ade1c4b5f9c5b1ef4e8e9d41dce#code
  proxy_of: '0x74d61bcced0e2ade1c4b5f9c5b1ef4e8e9d41dce'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb3bb659844d5699a91c213e159da842d33eccac2'
value:
  usd: 850
  basis: held
activity: {}
impact: liveness
action: Set a new operator key with setOperator before the current operator account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x74d61bcced0e2ade1c4b5f9c5b1ef4e8e9d41dce'
  file: contracts/escrow/EscrowSignature.sol
  line: 98
  has: return ecrecover(digest, signature.v, signature.r, signature.s);
  says: the signer is recovered with ecrecover, with no ERC-1271 path
  for:
  - justification
  - what
- id: deposit
  source: '0x74d61bcced0e2ade1c4b5f9c5b1ef4e8e9d41dce'
  file: contracts/escrow/Escrow.sol
  lines:
  - 323
  - 334
  has: OPERATOR_ROLE,
  says: a deposit needs a signature by an operator
  for:
  - justification
  - what
- id: withdraw
  source: '0x74d61bcced0e2ade1c4b5f9c5b1ef4e8e9d41dce'
  file: contracts/escrow/Escrow.sol
  lines:
  - 450
  - 461
  has: getWithdrawalSigner(
  says: a withdrawal needs a signature recovering an operator
  for:
  - evidence-1
  - justification
  - what
- id: setop
  source: '0x74d61bcced0e2ade1c4b5f9c5b1ef4e8e9d41dce'
  file: contracts/escrow/EscrowAccessControl.sol
  lines:
  - 65
  - 69
  has: function setOperator(address _operator) public onlyAdmin {
  says: the admin replaces the operator key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: adminrole
  call: '0x7f625ba70fa13694218cd68b14f99eef3518ec7c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9fb8a85c827bda2128028ddcfed5da0355da7ea6'
  is: 'true'
  says: 0x9fb8a85c holds the admin role at the block
  for:
  - action
  - justification
  - what
- id: adminlive
  nonce: '0x9fb8a85c827bda2128028ddcfed5da0355da7ea6'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: oprole
  call: '0x7f625ba70fa13694218cd68b14f99eef3518ec7c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x894f1ceaf85431827b36424001b1e3e5a7e57c91'
  is: 'true'
  says: 0x894f1cea holds the operator role at the block
  for:
  - notes
- id: opcode
  code: '0x894f1ceaf85431827b36424001b1e3e5a7e57c91'
  is: empty
  says: the operator account has no code at the block
  for:
  - notes
- id: paused
  call: '0x7f625ba70fa13694218cd68b14f99eef3518ec7c'
  fn: isPaused()(bool)
  is: 'false'
  says: the escrow is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7f625ba7-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: deposit, depositErc20 and withdraw (Escrow.sol lines 312-477) call getDepositSigner or getWithdrawalSigner,
    which run ecrecover over an EIP-712 digest (EscrowSignature.sol line 98) with all gas, and revert InvalidSignature
    unless hasRole(OPERATOR_ROLE, recovered). The operator role at the block is held by 0x894f1ceaf85431827b36424001b1e3e5a7e57c91
    (granted at deployment), an account with no code. INFORMATIONAL PQ-17 (was LOW), as the author found and the
    refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deposits and withdrawals need an ecrecover signature from the operator role, which setOperator (admin-only) can replace, and the admin is a live account with no code; the checks back every claim, and PQ-17, INFORMATIONAL, liveness and the action follow the rules."
  claims: "12d38164e221fc5355fb17c5c1fe8732a3737fe08e5ff50f96866723dd0f8e59"
related: []
---

## What happens

This escrow accepts a deposit or a signed withdrawal only when the signature recovers an address holding the operator role. If the operator account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The admin can name a new operator, and the escrow is not paused.

## Evidence

- [withdraw](https://etherscan.io/address/0x74d61bcced0e2ade1c4b5f9c5b1ef4e8e9d41dce#code) requires the recovered signer to hold the operator role; setOperator replaces that key.

## Reviewer notes

### Mechanism

deposit, depositErc20 and withdraw (Escrow.sol lines 312-477) call getDepositSigner or getWithdrawalSigner, which run ecrecover over an EIP-712 digest (EscrowSignature.sol line 98) with all gas, and revert InvalidSignature unless hasRole(OPERATOR_ROLE, recovered). The operator role at the block is held by 0x894f1ceaf85431827b36424001b1e3e5a7e57c91 (granted at deployment), an account with no code. setOperator (EscrowAccessControl.sol lines 65-69) is admin-only and swaps the role; DEFAULT_ADMIN_ROLE is held by 0x9fb8a85c827bda2128028ddcfed5da0355da7ea6, an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _getSigner only calls ecrecover (EscrowSignature.sol line 98).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas.
- Ruled out: an unset key: hasRole(OPERATOR_ROLE, 0x894f...) is true at the block.
- Ruled out: the implementation 0x74d61bcc itself: its row was removed as never initialized; this proxy has its own state.
- Ruled out: batch_withdraw lets the funds manager or admin pay out without a signature; adminWithdraw lets the admin move funds; deposits have no unsigned path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
