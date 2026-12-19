---
id: contract-6a5ca86e-fixed-signer
format: 2
title: Signed actions stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the one signer written into the code moves to real code; nothing can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637'
  code: bytecode
  code_url: https://etherscan.io/address/0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer account free of real code, or redeploy the contract with a new signer before it migrates.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637'
  has: 7385c25b9930eff1c87fd1d340afff28b59158f4a973ffffffffffffffffffffffffffffffffffffffff16
  says: the code pushes the fixed signer address and masks it for the comparison
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: erc1155
  selector: '0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637'
  fn: safeTransferFrom(address,address,uint256,uint256,bytes)
  says: the contract is an ERC-1155 multi-token
  for:
  - what
- id: signer-eoa
  code: '0x85c25b9930eff1c87fd1d340afff28b59158f4a9'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-6a5ca86e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified multi-token contract: its code compares the recovered address with a signer fixed
    in the code (0x85c25b99, plain, never sent), recovery with all gas, no ERC-1271 path, no setter, no other mint
    path. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds 0 ETH. Stays a candidate (bytecode only, with its question).
    The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime code pushes signer 0x85c25b99...f4a9 once as a masked constant, has no ERC-1271 selector; signer has no code and nonce 0 at block 26438999."
  claims: "db6babb4338761d5edb847d2cdc64390b9e5d923b365c061ac0d1d982fbea295"
related: []
---

## What happens

This multi-token contract recovers a signature with ecrecover and compares the result with one signer address written into its code. If that signer's account takes real code, no signature matches any more; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637#code) compares the recovered address with the constant 0x85c25b9930eff1c87fd1d340afff28b59158f4a9.

## Reviewer notes

### Mechanism

Unverified bytecode. At pc 3953 the code pushes the constant 0x85c25b99...f4a9, masks it and compares it (EQ) with the address returned by a helper that STATICCALLs the precompile forwarding all gas (pc 10039). The result gates the signed path. No storage slot or setter holds the signer, so only a new deployment changes it. At the block the signer account has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is not in the code.
- Ruled out: a fixed gas amount: the STATICCALL forwards GAS (pc 10038), so this is not a fixed-gas card.
- Ruled out: a proxy or upgrade path: the tool found none.

### Questions

- Which function reaches the signature check (likely selector 0x10662e91) and what it mints or releases is read from bytecode only; a reader with the source should confirm.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
