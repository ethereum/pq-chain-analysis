---
id: contract-5ba2f06c-unidentified-5ba2f06c-signer-key
format: 2
title: RFQ settlement trusts one ECDSA quote signer its owner can remove
status: candidate
severity: LOW
justification: The live owner can empty the signer list by one call; its own ECDSA key could add one back.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  code: decompiled
  code_url: code/0x28f24a9bf29739f9b9823facb36921bd366e060bf76fdc8aa28867fd993316b0.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Clear signers with setSigners, revoke the vault's approvals, and move both contracts' ownership to a post-quantum
  account.
evidence_level: bytecode
checks:
- id: ecdsa-err
  selector: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  fn: ECDSAInvalidSignature()
  says: the code carries OpenZeppelin's ECDSA invalid-signature error
  for:
  - evidence-1
  - what
- id: signer0
  call: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  fn: signers(uint256)(address)
  args:
  - '0'
  is: '0xfc7993707b79f25a937c8e5ba0357c52f680a1d2'
  says: the one quote signer
  for:
  - evidence-1
  - what
- id: signer1
  call: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  fn: signers(uint256)(address)
  args:
  - '1'
  reverts: true
  says: the list has one entry
  for:
  - evidence-1
  - what
- id: scode
  code: '0xfc7993707b79f25a937c8e5ba0357c52f680a1d2'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: owner
  call: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  fn: owner()(address)
  is: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  says: the owner at the block
  for:
  - justification
  - whose
- id: ownernonce
  nonce: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  min: 209
  says: the owner is a live account
  for:
  - what
- id: vowner
  storage: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  slot: '0x0'
  is: '0x000000000000000000000000c493f943a1fd910d01dcabea86e61415ce43e787'
  says: the maker vault has the same owner
  for:
  - whose
- id: setsigners-owner
  call: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  data: '0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: 0x
  says: the owner can set an empty signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigners-other
  call: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  data: '0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x6db2465f'
  says: no one else can
  for:
  - evidence-2
  - justification
- id: setcp-owner
  call: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  data: '0x2645a82f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: 0x
  says: the owner edits the caller allowlist
  for:
  - justification
- id: allow
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  - '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  is: '115792089237316195423570985008687907853269984665640564039457583988341136111756'
  says: the vault still approves this contract for USDC
  for:
  - action
  - what
  - whose
- id: vbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  is: '1'
  says: the vault holds 0.000001 USDC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: owner-eoa
  code: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: magic
  bytecode: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  has: 630b135d3f60e11b
  says: the ERC-1271 magic is built internally (0x0b135d3f<<1) and returned by the signer-list loop after recovery,
    not asked of the signer
  for:
  - notes
- id: only-ecrecover
  bytecode: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code's only static call goes to address 1, ecrecover, so it never calls isValidSignature on a signer
  for:
  - evidence-1
  - what
  - notes
- id: staticcall
  bytecode: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  has: 5afa
  says: a GAS STATICCALL (the ecrecover precompile call) is in the code
  for:
  - what
- id: no-vault-in-code
  bytecode: '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  has: 9ba0cf1588e1dfa905ec948f7fe5104dd40eda31
  absent: true
  says: the vault address is not a constant in the code
  for:
  - what
- id: vbal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  is: '0'
  says: vault holds no usdt
  for:
  - what
- id: vallow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  - '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: vault approves this contract for usdt without limit
  for:
  - what
- id: vbal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  is: '0'
  says: vault holds no weth
  for:
  - what
- id: vallow-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  - '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: vault approves this contract for weth without limit
  for:
  - what
- id: vbal-pol
  call: '0x455e53cbb86018ac2b8092fdcd39d8444affc3f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  is: '0'
  says: vault holds no pol
  for:
  - what
- id: vallow-pol
  call: '0x455e53cbb86018ac2b8092fdcd39d8444affc3f6'
  fn: allowance(address,address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  - '0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: vault approves this contract for pol without limit
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-5ba2f06c-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): one quote signer; fills need an owner-allowlisted caller; no maker is
    fixed in the code; the maker vault 0x9ba0cf15 approves it without limit for USDC, USDT, WETH and POL (dust balances);
    the owner can empty the signer list or remove callers, though its own key could add them back, so the action
    adds moving ownership: LOW (candidate). Re-rated MEDIUM to LOW. The first refuter''s objections were applied;
    a second round agreed.'
- who: "skylenet:T-01a2d0ac-e35f-7212-a29c-975703bc4d71, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only-ecrecover holds, and the bytecode has one STATICCALL (to address 1, at 0x13f3); 0x0b135d3f<<1 appears twice (0x829 compare, 0xeda return) and no CALL sends it"
  claims: "387d9e1144e6358e415ad95a322516910bbda19bfec0fc3002c0ad34a3634b86"
related: []
---

## What happens

This contract settles a maker's quotes for allowlisted callers on one ECDSA signer's approval; no maker is fixed in its code. Vault 0x9ba0cf15 approves it without limit for USDC, USDT, WETH and POL and holds 0.000001 USDC. The owner, a plain ECDSA account, can remove the signer or add one back.

## Evidence

- [signers(0)](https://etherscan.io/address/0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae#code) is the only quote signer; the code recovers it with ecrecover and never asks a signer's own contract.
- [setSigners](https://etherscan.io/address/0x5ba2f06c91be4495243ffdc9faa9618ca0f5f2ae#code) with an empty list succeeds from the owner and reverts for anyone else.

## Reviewer notes

### Mechanism

Unverified code, read from the decompiler. The fill function (0xb5b50906) checks the reentrancy guard, that the caller is on the counterparty allowlist (set by the owner with setCounterparty), and a price bound (setDiff), then recovers the EIP-712 quote signer with OpenZeppelin ECDSA, requires it to be in signers (one entry, an account without code), marks the quote used and moves the taker's tokens into vault 0x9ba0cf15 and the vault's tokens to the taker with transferFrom. A forger with the signer key must also act through an allowlisted caller; it reaches whatever the vault holds and approves (USDC, USDT, WETH, POL unlimited; the vault holds 0.000001 USDC). setSigners and setCounterparty are owner-only (custom error 0x6db2465f for others); the owner is a live account without code whose own ECDSA key could reinstate a signer, so the path stays dormant once closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: MEDIUM by redeployment: the owner removes the signer by a call (setSigners with an empty list, checked).
- Ruled out: a signer that is a contract. The code holds the ERC-1271 value 0x1626ba7e in shifted form (0x0b135d3f << 1), twice. It returns that value itself once ecrecover gives a listed signer (0xeda), and compares with it (0x829). Its one static call goes to ecrecover (0x13f3), and no other call carries the value. So the owner can't put in a signer contract that checks post-quantum signatures, and the action stays: empty the list.
- Ruled out: a path closed for good: the owner's own ECDSA key can set a signer and caller again.

### Questions

- Which callers are on the counterparty allowlist? Needs the contract's allowlist events.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: the ERC-1271 wording corrected. The value is in the code, but the signer's contract is never asked; the rating stays (#209).
