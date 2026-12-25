---
id: contract-c79df9d5-owner-keys
format: 2
title: "Wallets act on weighted guardians' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys take an account; the account can replace them by its own call."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  name:
  project:
  label:
  code: decompiled
  code_url: code/cec6b4cbdb1f0865358a56a299f425038648794b9f53d973f60c96e81970e24a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Install a module that checks post-quantum signatures and uninstall this one."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  has: "6020600160805f825afa"
  says: "validation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL, retSize 0x20) and credits only a guardian with weight"
  for: [what, evidence-1, justification, action, notes]
- id: "renew-selector"
  selector: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  fn: "renew(address[],uint24[],uint24,uint48)"
  says: "the calling wallet replaces the whole guardian set by its own call"
  for: [justification, notes]
- id: "validate-selector"
  selector: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)"
  says: "validateUserOp is in the deployed code, so the check runs in the account's user-operation validation"
  for: [what, notes]
- id: "strings"
  bytecode: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  has: "477561726469616e20616c726561647920656e61626c6564"
  says: "the same guardian errors as the verified build of this module family are in the deployed bytes"
  for: [what]
- id: "approve-direct"
  call: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  data: "0xb2e2c99b1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000176f9d5cd42303f9bb0a1dfee5a36fe5eb2f1a9f"
  from: "0xd00ec6b2b2450007e07864e718b6b3dac7ee9626"
  is: "0x"
  says: "a guardian approves a proposal by a direct call, with no signature"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches a passing check: ecrecover in validation credits only stored guardians, and the account replaces its set by its own call; MEDIUM fits."
  claims: "03a2c278fa990d11fa8ca0f3825a3be6f01aae7724bb109cb07252625c24c706"
related:
- contract-c79df9d5-rotate-signer-before-migrating
---

## What happens

Wallets that install this module act when guardians with enough weight sign with ECDSA. A quantum attacker who derives those guardians' keys can sign operations that move everything the account holds.

## Evidence

- The [decompiled code](code/cec6b4cbdb1f0865358a56a299f425038648794b9f53d973f60c96e81970e24a.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xc79df9d5b229fef82d07bc06ff2a514f194ee022#code).

## Reviewer notes

### Mechanism

Decompiled code. validateUserOp reads a packed word for the calling account (threshold, weights, delay, first guardian), recovers signatures with ecrecover and adds a stored guardian's weight. renew, called by the account, replaces the whole set. Rated MEDIUM (exposure rubric, step 3): each account acts for itself.

### Checks

- eth_getCode at block 26,700,000: 7,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xc79df9d5b229fef82d07bc06ff2a514f194ee022: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one guardian being enough where the threshold asks for more weight.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
