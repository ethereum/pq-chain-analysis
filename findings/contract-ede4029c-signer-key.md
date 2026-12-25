---
id: contract-ede4029c-signer-key
format: 2
title: "Checkpoint store trusts one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key fakes any checkpoint; the set is fixed, but the validator still signs and can act."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  name:
  project:
  label:
  code: decompiled
  code_url: code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a store that checks a post-quantum signature and move the vault's funds to a vault that reads it."
evidence_level: bytecode
checks:
- id: "sent"
  tx: "0x82c2274ee244bffc8663a54425730e3d59285485d52cf12c9e1f2baeda0f3ec3"
  to: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  ok: true
  says: "a checkpoint was stored"
  for: [what, evidence-1, notes]
- id: "set-now"
  call: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  fn: "validatorSetHash()(bytes32)"
  is: "0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1"
  says: "the validator set is the same at the block"
  for: [what, evidence-2, justification, action, notes]
- id: "vault"
  bytecode: "0x03a068513bfd50fc05c955c52481a2dc3bb5bee9"
  has: "ede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  says: "the USDC vault that reads these checkpoints names this contract in its code"
  for: [evidence-3, what, notes]
- id: "vault-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03a068513bfd50fc05c955c52481a2dc3bb5bee9"]
  is: "266347"
  says: "the vault holds 0.266347 USDC"
  for: [evidence-3, what, notes]
- id: "no-setter"
  selector: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  fn: "updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64)"
  absent: true
  says: "the code has no updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64) function"
  for: [justification, notes]
- id: "recent"
  tx: "0x79208134cb5b4578258693eb36c7e0b09a8599d7fc3bd837c23bf78d46f434f6"
  to: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  ok: true
  says: "a signed checkpoint was stored in block 26,541,504"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: checkpoint store trusts one validator's forgeable ECDSA signature."
  claims: "73cdf2b45f979826fcfd2374ad4e74cee1f7ebe558c3f2fa98934c119a5c00d0"
related:
- contract-ede4029c-fixed-signer
---

## What happens

This contract stores checkpoints of another chain that a validator set, fixed as a hash, signed with ECDSA. The set is one account. A USDC vault pays withdrawals on those checkpoints. A quantum attacker who derives that key can store a false checkpoint and withdraw the vault's USDC.

## Evidence

- A [checkpoint](https://etherscan.io/tx/0x82c2274ee244bffc8663a54425730e3d59285485d52cf12c9e1f2baeda0f3ec3) was stored this way; with one digit of the validator's signature changed, the same call is refused.
- The [decompiled code](code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol) compares the validator set's hash with a stored one that no function changes; the set in that checkpoint is one [account](https://etherscan.io/address/0x2ab5bb28ba02df952f6b64dd2dc2c628cba08e11).
- A [USDC vault](https://etherscan.io/address/0x03a068513bfd50fc05c955c52481a2dc3bb5bee9#code) has this contract's address fixed in its code and holds 0.266347 USDC.

## Reviewer notes

### Mechanism

Unverified code. 0x7abc822d takes a height, a time, a root, the validators, their powers, a threshold and signatures, wants the set's hash to equal validatorSetHash (slot 0), recovers each signature with ecrecover and adds the powers. It does not restrict the sender, and nothing writes slot 0. The vault 0x03a068 has this address fixed in its code and holds 0.266347 USDC. The signed path is live: the stored set hash is set, no function changes it, and any account may store a checkpoint. Rated MEDIUM (exposure rubric, step 3): new contracts; the operator that still signs can move the funds first.

### Checks

- eth_getCode at block 26,700,000: 6,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xede4029cf0d5d33244405c2619bcd9cf5ad6b262: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the vault 0x03a068 holds 0.266347 USDC, which a forged checkpoint could release (value.basis escrow; value.usd stays 0)
- Ruled out: a function that replaces the validator set: none is in the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; value basis set to escrow.
