---
id: souls-d21657f8-signed-shortcut-lost
format: 2
title: SOULS permit stops for accounts that take real code; approve stays
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder's account takes real code; the same allowance can still be granted
  by approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  name: SOULS
  label: 'ERC-20: SOULS (SOULS)'
  code: bytecode
  code_url: https://etherscan.io/address/0xd21657f8c821bc08877e3c7414fcf1a23883e04b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34ee34294b7ae764a7e8cf33ba0c372b19a4d2ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to grant allowances with approve once their account takes real code; permit keeps working for
  keys and EIP-7702 delegations.
evidence_level: executed
checks:
- id: name-souls
  call: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  fn: name()(string)
  is: SOULS
  says: the token's name is SOULS
  for:
  - name
- id: permit-ok
  call: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  data: '0xd505accf000000000000000000000000847ec68dc02594c94a97665f2353d4015efa79ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cfe3a46fa06de4d76bd9854869170ffdc45bf1076f0366acb7013112feb4f178231ee1047058b6dde1d2e933b7b4b230e292ef1ca6ef8680142e2dcec2f58eede'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a permit with a valid signature succeeds when an address other than the holder submits it
  for:
  - action
  - what
- id: permit-wrongowner
  call: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cfe3a46fa06de4d76bd9854869170ffdc45bf1076f0366acb7013112feb4f178231ee1047058b6dde1d2e933b7b4b230e292ef1ca6ef8680142e2dcec2f58eede'
  reverts_with: INVALID_SIGNER
  says: when the recovered address is not the permit's owner argument, the permit reverts with INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: approve-code
  call: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x847ec68dc02594c94a97665f2353d4015efa79ff'
  override:
    '0x847ec68dc02594c94a97665f2353d4015efa79ff':
      code: '0x600160005500'
  is: true
  says: an account with real code at it can still grant an allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: permit-code-today
  call: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  data: '0xd505accf000000000000000000000000847ec68dc02594c94a97665f2353d4015efa79ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cfe3a46fa06de4d76bd9854869170ffdc45bf1076f0366acb7013112feb4f178231ee1047058b6dde1d2e933b7b4b230e292ef1ca6ef8680142e2dcec2f58eede'
  from: '0x847ec68dc02594c94a97665f2353d4015efa79ff'
  override:
    '0x847ec68dc02594c94a97665f2353d4015efa79ff':
      code: '0x600160005500'
  is: 0x
  says: 'the same permit still succeeds today with real code at the signer: the contract never reads the signer''s
    code'
  for:
  - notes
- id: nonce-zero
  call: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  fn: nonces(address)(uint256)
  args:
  - '0x847ec68dc02594c94a97665f2353d4015efa79ff'
  is: 0
  says: the simulated signer's permit nonce is zero at the block
  for:
  - notes
- id: recovery-allgas
  bytecode: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  has: '0x90855afa'
  says: the recovery staticcall is given GAS, the whole remaining gas, not a fixed amount
  for:
  - evidence-1
- id: no-erc1271
  selector: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-erc1271-final
  selector: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: usertx
  tx: '0x7c333fe77b58a60294b5ca7e303d0533f026f9b62691e9b853b4d421e7dea52e'
  to: '0xd21657f8c821bc08877e3c7414fcf1a23883e04b'
  ok: true
  says: a holder's permit transaction to this contract succeeded in September 2023
  for:
  - evidence-2
- id: usercode
  code: '0xf0420fd65f4a173092ef052e42dfdd2d27586c03'
  is: empty
  says: the account that used the two permits still has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d21657f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SOULS token: holders grant an allowance without paying gas by an EIP-2612 permit that reverts INVALID_SIGNER
    unless ECDSA recovers the permit''s owner. INFORMATIONAL PQ-19 migration notice: nothing breaks until a holder''s
    own account takes real code, approve called directly still grants the same allowance, and an EIP-7702 delegation
    recovers permit (fix: approve directly or keep the delegation). No corrections: author and refuter agree, and
    the draft already carries the ruling''s attempts as checks — permit-ok (a valid permit succeeds from a non-holder
    sender), permit-code-today (the same permit executed with real code overridden at the signer still succeeds,
    so the contract never reads the signer''s code) and approve-code (approve from a code-holding account).'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by an executed check: a valid permit succeeds from a non-holder sender, a mismatched owner reverts INVALID_SIGNER, approve works from an account with code overridden at it, and permit-code-today runs the same permit with real code at the signer to show the contract never reads the signer's code \u2014 the attempt the lead's ruling asks for, not reasoning. The real usage (usertx, September 2023) and that account's empty code are read at the block; both ERC-1271 selectors are absent. Header facts re-read clean."
  claims: "ee102355b9d4918ca377faae25967df61561f2d537316d0d5a6b441d871743e2"
related: []
---

## What happens

Holders can grant an allowance without paying gas by signing a permit; it reverts with INVALID_SIGNER unless the recovered signer is the permit's owner. Once a holder's account takes real code the recovery no longer returns that owner, so the permit fails; approve called directly still works.

## Evidence

- Permit recovers its signer and requires the owner argument, reverting INVALID_SIGNER otherwise ([bytecode](https://etherscan.io/address/0xd21657f8c821bc08877e3c7414fcf1a23883e04b#code)).
- A holder granted an allowance by permit in September 2023 ([transaction](https://etherscan.io/tx/0x7c333fe77b58a60294b5ca7e303d0533f026f9b62691e9b853b4d421e7dea52e)).

## Reviewer notes

### Mechanism

Permit (selector 0xd505accf) is the only function in the runtime code that reads a signature. It decodes owner, spender, value, deadline, v, r, s; reverts PERMIT_DEADLINE_EXPIRED when the deadline has passed; reads nonces[owner] (mapping at slot 4) and hashes 0x1901, the cached DOMAIN_SEPARATOR (constant bytes 0x0d32adf6d2b58c4a0b088b807e9b03deff711f98b0668ea6984c0ea39c4f47b2, chain id 1, version "1") and keccak256(abi.encode(typehash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9, owner, spender, value, nonce, deadline)). It recovers the signer with one staticcall to the precompile at 0x01 given GAS (pc 0x0c09, the only precompile call in the runtime code), masks the result to 20 bytes, requires it nonzero, and requires it to equal the owner argument, reverting Error("INVALID_SIGNER") otherwise; on success it stores allowance[owner][spender] = value and emits Approval. approve (0x095ea7b3) stores the allowance for msg.sender directly, with no signature. The code holds no ERC-1271 path (neither final nor legacy selector) and the privileged functions (mint, setStakingContract) are gated on stored addresses the owner sets, not on signatures. Under the change a signer whose account takes real code recovers to zero, fails the owner comparison and the permit reverts; an account holding an EIP-7702 delegation still recovers as itself and keeps working, and nothing in this code reads the signer's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery: the precompile call takes GAS, the whole remaining gas, so the recovery itself does not fail from gas under the change.
- Ruled out: An ERC-1271 path for signers with code: neither ERC-1271 selector is in the runtime code, and the same permit call with real code placed at the signer still succeeds today.
- Ruled out: A comparison with the caller or a stored key: the recovered address is compared with the permit's owner argument, and the success path stores the allowance for that argument.
- Ruled out: Another signed path: the jump table holds 20 functions, permit is the only one that reaches the precompile, and the DAI-style permit selector is absent.
- Ruled out: A holder with an EIP-7702 delegation: the change still recovers a delegation as its account, and this code never reads the signer's code, so only real code loses the permit.
- Ruled out: Thin use: the study's tables show the two permit calls of September 2023 and one transaction in the 90 days to the block; the notice does not rest on how much the path is used.
- Ruled out: A replay: the study's record has no run for this code family, so the evidence here is the executed checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
