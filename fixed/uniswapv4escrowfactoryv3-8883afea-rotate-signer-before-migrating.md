---
id: uniswapv4escrowfactoryv3-8883afea-rotate-signer-before-migrating
format: 2
title: 'UniswapV4EscrowFactoryV3: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed calls are shut at the block (dead operator). The owner can set an operator; then a signer with code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  name: UniswapV4EscrowFactoryV3
  code: verified
  code_url: https://etherscan.io/address/0x8883afea179f21c3f9df20054c76d132ef2f53c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Before a signer's account moves to real code, use setApprovers so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  file: contracts/ApproverRegistry.sol
  line: 133
  has: address signer = _recover(digest, approvals[i]);
  says: _checkApprovals recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  file: contracts/UniswapV4EscrowFactoryV3.sol
  line: 473
  has: function setApprovers
  says: setApprovers changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: create-only-operator
  source: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  file: contracts/UniswapV4EscrowFactoryV3.sol
  lines:
  - 422
  - 425
  has: function createEscrow( bytes32 salt, address userRefund, address recipient, address tokenIn, address tokenOut, uint256 deadline, bytes[] calldata approvals ) external onlyOperator returns (address escrow) {
  says: createEscrow, the factory's own signed call, can be called only by the operator
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: escrow-only-operator
  source: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  file: contracts/UniswapV4EscrowFactoryV3.sol
  lines:
  - 120
  - 121
  has: modifier onlyOperator() { if (msg.sender != _operator()) revert NotOperator();
  says: the escrows' signed calls (swapForward, swapHold, forwardEth, sweep, sweepEth) can be called only by the factory's operator
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: escrow-swap-guard
  source: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  file: contracts/UniswapV4EscrowFactoryV3.sol
  line: 140
  has: external onlyOperator nonReentrant returns (uint256 amountOut) {
  says: swapForward carries that guard
  for:
  - what
  - notes
- id: operator-now
  call: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  fn: operator()(address)
  is: '0x000000000000000000000000000000000000dead'
  says: the operator at the block is the dead address, which nobody controls
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: operator-setter
  source: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  file: contracts/UniswapV4EscrowFactoryV3.sol
  lines:
  - 454
  - 458
  has: function setOperator(address _operator) external onlyOwner { if (_operator == address(0)) revert ZeroAddress(); if (isApprover[_operator]) revert ApproverIsOperator(); emit OperatorChanged(operator, _operator); operator = _operator;
  says: the owner can set a new operator
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x8883afea179f21c3f9df20054c76d132ef2f53c8'
  fn: owner()(address)
  is: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
  min: 1
  says: the owner's account has sent transactions, so it can set an operator
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _recover/ecrecover with isApprover check (ApproverRegistry.sol:133-150), no 1271; all signed calls onlyOperator, operator 0x..dEaD, owner live with setOperator/setApprovers"
  claims: "8a40d2fa230e5e88147ab495ad85c15f1c8f8e7a14bd05a1d8dc42c45f11ab84"
related: []
---

## What happens

UniswapV4EscrowFactoryV3 checks approvers' ECDSA signatures for escrow creation and its escrows' swaps and sweeps, but they are shut at the block: only the operator may make them, and the operator is a dead address. The owner can set a new operator; then an approver with real code breaks them.

## Evidence

- [_checkApprovals](https://etherscan.io/address/0x8883afea179f21c3f9df20054c76d132ef2f53c8#code) recovers approvers' signatures with ECDSA; createEscrow and every signed escrow call can be made only by the operator.
- [setOperator and setApprovers](https://etherscan.io/address/0x8883afea179f21c3f9df20054c76d132ef2f53c8#code) set the operator and change who may sign; only the owner can call them.
- The operator at the block is [0x…dEaD](https://etherscan.io/address/0x000000000000000000000000000000000000dead); the owner is [0x7815…65d7](https://etherscan.io/address/0x781551402fba10bb3df20a3391da5aa43d5e65d7), an account without code.

## Reviewer notes

### Mechanism

_checkApprovals (contracts/ApproverRegistry.sol, line 114) recovers a signer on line 133 and tests it on line 133 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _setApprovers (contracts/ApproverRegistry.sol, line 156) writes it, called by setApprovers. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: createEscrow is onlyOperator (UniswapV4EscrowFactoryV3.sol, line 425) and every escrow call that asks for approvals is onlyOperator against the factory's operator (line 121); requireApprovals is a view that changes nothing. operator() is 0x…dEaD at the block. The owner, an account without code that has sent transactions, can set a new operator with setOperator (line 454); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the dead operator and the owner's way to set a new one; migration notice and rating stand.
