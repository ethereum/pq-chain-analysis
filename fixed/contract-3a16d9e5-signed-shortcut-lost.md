---
id: contract-3a16d9e5-signed-shortcut-lost
format: 2
title: suprUSD vault holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders that move to real code lose the gasless permit; approving by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a16d9e5a8722fb359a2091d09dcc006b57897b0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - justification
  - what
- id: typehash
  bytecode: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  has: 6325c00723
  says: the code reverts with ERC2612InvalidSigner when the recovered address is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: approve-call
  call: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve called directly by an account succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-name
  call: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  fn: name()(string)
  is: suprUSD
  says: the token's name is suprUSD
  for:
  - what
- id: asset
  call: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  is: '1000000'
  says: the vault holds 1 USDC
  for:
  - evidence-2
- id: supply
  call: '0x3a16d9e5a8722fb359a2091d09dcc006b57897b0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: one share (18 decimals) is outstanding
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a16d9e5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): the suprUSD vault token over
    USDC has a standard EIP-2612 permit (ECDSA only, no ERC-1271 path); approve works by a direct call. Holds 1
    USDC; whose open. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit requires ecrecover to return the owner with no ERC-1271 path, and approve gives the same allowance by a direct call. PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "218493ce076e7994297a895b8c19bd00e64d69e5cfe5eb04065dd95423809781"
related: []
---

## What happens

The suprUSD vault token over USDC has a permit that sets an allowance when the ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [The code](https://etherscan.io/address/0x3a16d9e5a8722fb359a2091d09dcc006b57897b0#code) recovers the permit signer with ECDSA and reverts when it is not the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x3a16d9e5a8722fb359a2091d09dcc006b57897b0#code) sets the same allowance by a direct call from the holder; the vault holds 1 USDC against 1 share.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (selector d505accf, body at 0x291d) reverts with ERC2612ExpiredSignature past the deadline, hashes the EIP-2612 Permit typehash with the owner's nonce (slot 7 mapping, incremented), builds the EIP-712 digest, and calls ECDSA.recover (0x41b8 -> tryRecover 0x4955, s-bound check, STATICCALL to precompile 1 with all gas). If the recovered address differs from owner it reverts ERC2612InvalidSigner (0x25c00723<<1 = 0x4b800e46), else _approve (0x35be). This is the code's only recovery: 0x41b8 is jumped to only from permit and tryRecover only from 0x41b8. approve(address,uint256) is the direct path to the same _approve. At the block: totalSupply 1e18 shares (1 share), totalAssets 1,000,000 (1 USDC), asset USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to precompile 1 at 0x49d0 is given GAS (all remaining gas), so nothing breaks by itself.
- Ruled out: other signed paths: functions taking bytes (489560a3, d22a34df, dafa3d00, 1b8d0010, a333f4fb, 72b72843, d6c611cc) do not reach the recovery routine; the single jump to ECDSA.recover is in permit.
- Ruled out: a proxy: the tool reads no proxy and the code has a single recovery site of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
