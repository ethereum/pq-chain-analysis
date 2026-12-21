---
id: gcsprotocolescrow-232ca715-rotate-signer-before-migrating
format: 2
title: Escrow's backend signature stops verifying if its signer's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner re-keys the signer at once.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x232ca715bf910548a04ced5422895d15260c9638"
  name: GCSProtocolEscrow
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x232ca715bf910548a04ced5422895d15260c9638#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcd3b326d3c37f33fbb869ea1a1ddc4af316fa972"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new backendSigner with updateRoles before the signer's account moves to code.
evidence_level: source
checks:
- id: name
  source: "0x232ca715bf910548a04ced5422895d15260c9638"
  file: GCSProtocolEscrowEVM.sol
  line: 29
  has: contract GCSProtocolEscrow is Ownable2Step, ReentrancyGuard, Pausable, EIP712
  says: the verified contract names itself GCSProtocolEscrow
  for: [name]
- id: recover
  source: "0x232ca715bf910548a04ced5422895d15260c9638"
  file: GCSProtocolEscrowEVM.sol
  lines: [230, 231]
  has: recovered == backendSigner
  says: opening an escrow order requires a backend signature recovering to the stored backendSigner
  for: [what, evidence-1]
- id: rekey
  source: "0x232ca715bf910548a04ced5422895d15260c9638"
  file: GCSProtocolEscrowEVM.sol
  lines: [578, 583]
  has: if (_backendSigner != address(0)) backendSigner = _backendSigner
  says: the owner alone replaces the backend signer with updateRoles
  for: [action, justification]
- id: signer
  call: "0x232ca715bf910548a04ced5422895d15260c9638"
  fn: backendSigner()(address)
  is: "0x42b7385f8c6444616a4f1e4c3e15be05a4aeebea"
  says: the stored backend signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x42b7385f8c6444616a4f1e4c3e15be05a4aeebea"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: owner-code
  code: "0xcd3b326d3c37f33fbb869ea1a1ddc4af316fa972"
  is: empty
  says: the owner's account is a plain key today, so it can still re-key
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L430
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: live
  call: "0x232ca715bf910548a04ced5422895d15260c9638"
  fn: paused()(bool)
  is: false
  says: the escrow is not paused at the block, so new orders can be funded
  for: [what, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fundEscrow requires recovered == backendSigner (GCSProtocolEscrowEVM.sol:230-231); updateRoles is onlyOwner; paused() false and both keys are plain at the block"
  claims: "053d76364cadb166473963544d39cbd5ee695be778754367c9efd5a76e705b54"
related: []
---

## What happens

A verified escrow for a commerce protocol opens every new order only with a backend authorization that must recover to the stored backendSigner, a plain key. Orders are open at the block. If that key's account takes real code, new orders fail until the owner sets a new signer.

## Evidence

- The [verified code](https://etherscan.io/address/0x232ca715bf910548a04ced5422895d15260c9638#code) recovers the backend signature over the order parameters and reverts unless it equals `backendSigner`; only updateRoles re-keys it.
- `backendSigner()` reads 0x42b7385f…ebea, a plain key, and the owner 0xcd3b326d…a972 is also a plain key at block 26,590,000 ([the account](https://etherscan.io/address/0x232ca715bf910548a04ced5422895d15260c9638)).

## Reviewer notes

### Mechanism

fundEscrow (lines 198-231, whenNotPaused) binds order id, seller, buyer, token, amounts, fee and deadline in an EIP-712 struct hash, recovers it with OZ ECDSA 5.6 and requires the stored `backendSigner`. updateRoles (lines 578-585, onlyOwner) replaces it. The backend signer has no function of its own that opens an order, so there is no direct twin. Release, refund and dispute paths of orders already funded run through the buyer, the owner, the dispute agent and the safe wallet, not through the signer, so funded orders are not locked.

### Checks

- backendSigner, its code (empty), the owner's code (empty) and paused() (false) read at block 26,590,000.
- Sourcify exact match; value 0.00 ETH + 0 priced tokens = $0 (no open order at the block).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed from verified source and reads at block 26,590,000 (task #1554).
