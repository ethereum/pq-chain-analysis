---
id: contract-6a5ca86e-fixed-signer
format: 2
title: Signed actions stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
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
unfixed: third-party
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
- id: "who-sends"
  tx: "0xd66388a752cce1a105a35cf6bff0b9e8f6d1a6f5a3b03e936a3a823c4059eecd"
  to: "0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: mint-sel
  selector: '0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637'
  fn: mint(string,uint256,bytes)
  says: the signed mint function's selector 0x10662e91 is dispatched
  for:
  - what
  - evidence-1
  - justification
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
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint(string,uint256,bytes) 0x10662e91 recovers ecrecover and compares constant 0x85c25b99 (bytecode), no setter or ERC-1271; tx succeeded; signer no code; minters lose, unfixed third-party"
  claims: "2e27501a4d748c793327ad6a1f42dcf39b61850914e9773d8dd5231d93691510"
related: []
---

## What happens

This multi-token contract mints on an ECDSA signature from one signer written into its code. If that signer's account takes real code, minting stops for good and minters can't make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x6a5ca86e3b9c4fc2ee32ce524282a65362e3d637#code) compares the recovered address with the constant 0x85c25b9930eff1c87fd1d340afff28b59158f4a9.

## Reviewer notes

### Mechanism

Unverified bytecode. At pc 3953 the code pushes the constant 0x85c25b99...f4a9, masks it and compares it (EQ) with the address returned by a helper that STATICCALLs the precompile forwarding all gas (pc 10039). The result gates the signed path. No storage slot or setter holds the signer, so only a new deployment changes it. At the block the signer account has no code and nonce 0. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is not in the code.
- Ruled out: a fixed gas amount: the STATICCALL forwards GAS (pc 10038), so this is not a fixed-gas card.
- Ruled out: a proxy or upgrade path: the tool found none.
- The signed function is mint(string,uint256,bytes), selector 0x10662e91: the cited successful transaction calls it (mint-sel).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
