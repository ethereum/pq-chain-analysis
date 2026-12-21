---
id: tetherusd-b0fd08cb-signed-shortcut-lost
format: 2
title: Permit signature check recovers the owner with ECDSA
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ECDSA, and a direct approve is declared in the same contract.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  name: TetherUSD
  code: verified
  code_url: https://etherscan.io/address/0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9da62d45d82353533e07f867dc9d6a5633297519'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-decl
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: contract-c00d513c74.sol
  has: contract TetherUSD is
  says: the contract declaration line
  line: 11
  for:
  - name
- id: permit-head
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20Permit.sol
  has: function permit(
  says: permit is declared here
  line: 42
  for:
  - notes
- id: permit-body
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20Permit.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function recovers a signer with the ECDSA library
  lines:
  - 42
  - 65
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20Permit.sol
  has: if (signer != owner) {
  says: permit compares the recovered address with the owner argument
  line: 60
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20Permit.sol
  has: _approve(owner, spender, value);
  says: permit approves the owner's allowance for the spender
  line: 64
  for:
  - what
- id: permit-deadline
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20Permit.sol
  has: if (block.timestamp > deadline) {
  says: permit refuses a deadline before the block time
  line: 51
  for:
  - notes
- id: permit-nonce
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20Permit.sol
  has: _useNonce(owner)
  says: permit takes the owner's next nonce
  line: 55
  for:
  - notes
- id: recover-lib
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery line
  line: 190
  for:
  - what
- id: recover-wrap
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ECDSA.sol
  has: (address recovered, RecoverError error, bytes32 errorArg) = tryRecover(hash, v, r, s);
  says: ECDSA.recover with v, r, s calls tryRecover
  line: 203
  for:
  - what
- id: approve-head
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20.sol
  has: function approve(address spender, uint256 value)
  says: a direct approve is declared
  line: 120
  for:
  - justification
  - what
- id: approve-act
  source: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  file: ERC20.sol
  has: _approve(owner, spender, value);
  says: approve calls _approve with the caller as owner
  line: 122
  for:
  - what
- id: no-1271
  bytecode: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - what
- id: paused
  call: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: supply
  call: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  fn: totalSupply()(uint256)
  is: '1000000000000000'
  says: totalSupply() reads 1000000000000000
  for:
  - notes
- id: nonce-fresh
  call: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  fn: nonces(address)(uint256)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: 0
  says: the throwaway owner's nonce reads 0
  for:
  - notes
- id: valid
  call: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4e6c80396204bec9e7d642a7b6fe87d0d389faa156bb1ee090996701d0500196315a1782c78920071bd2e7d825044f06978c4612cc7fe2be46f15999ff6d9130'
  is: 0x
  says: permit signed by the throwaway key for its own address returns
  for:
  - what
- id: changed
  call: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4e6c80396204bec9e7d642a7b6fe87d0d389faa156bb1ee090996701d0500196315a1782c78920071bd2e7d825044f06978c4612cc7fe2be46f15999ff6d9130'
  reverts_with: '0x4b800e46'
  says: the same call with a changed value reverts with ERC2612InvalidSigner's selector
  for:
  - what
- id: stub-changed
  call: '0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4e6c80396204bec9e7d642a7b6fe87d0d389faa156bb1ee090996701d0500196315a1782c78920071bd2e7d825044f06978c4612cc7fe2be46f15999ff6d9130'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: with the owner given code that returns the ERC-1271 magic value, the changed-value call reverts the same
    way
  for:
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
- who: r-0xb0fd08cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ECDSA, and a direct approve is declared in
    the same contract.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-body/compare/act, recover-lib/wrap, approve-head/act, no-1271, valid vs changed vs stub-changed and paused=false back every sentence of the card."
  claims: "9eb964854e48dc286720faaa66ace30e2788afcc12fadf3d4ab22b8ffc4ba2e9"
related: []
---

## What happens

Permit recovers the signer with ECDSA and compares it with the owner before approving. A permit from a test key returns; changed value reverts, also when the owner holds code answering ERC-1271. A direct approve is declared. paused() reads false.

## Evidence

- [permit](https://etherscan.io/address/0xb0fd08cbbd5990c6acd3621c24cf56fcc476935f#code) recovers a signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

permit-body recovers a signer through ECDSA (recover-wrap, recover-lib); permit-compare compares it with owner; permit-act approves. changed and stub-changed show the same revert with and without code at the owner; no-1271 reads no 1626ba7e. This card names permit. approve-head and approve-act show the direct approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub-changed shows the changed-value call reverting with code at the owner, and no-1271 reads the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
