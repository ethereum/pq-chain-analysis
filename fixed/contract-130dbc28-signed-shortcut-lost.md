---
id: contract-130dbc28-signed-shortcut-lost
format: 2
title: CRV777 holders whose accounts take real code lose permit signatures
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit but keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  name: "Wrapped777"
  code: verified
  code_url: https://etherscan.io/address/0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1#code
  copies: 15
  family: f07b80cc5ba3c1c377f027b9b51ac08d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call instead of permit once their accounts take real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  fn: symbol()(string)
  is: CRV777
  says: the token's symbol is CRV777
  for:
  - what
- id: underlying
  call: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  fn: token()(address)
  is: '0xD533a949740bb3306d119CC777fa900bA034cd52'
  says: the wrapped token is Curve DAO Token (CRV)
  for:
  - what
- id: supply
  call: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  fn: totalSupply()(uint256)
  is: 0
  says: no CRV777 exists at the block
  for:
  - what
- id: permit-ok
  call: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b31417c057f3122988e3b81c2d98db410d756aef57a79d31ddf95ff16f29acb971b9e70edd398785c5ab361761a9c494b266fde665ba1a7634a03a276c44efc0e'
  is: 0x
  says: permit accepts an ECDSA signature of the owner 0x367e7b6e... (an account with no code)
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b31417c057f3122988e3b81c2d98db410d756aef57a79d31ddf95ff16f29acb971b9e70edd398785c5ab361761a9c494b266fde665ba1a7634a03a276c44efc0e'
  reverts_with: Permit INVALID_SIG
  says: permit reverts when the recovered address is not the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  has: 5065726d697420494e56414c49445f534947
  says: the code carries the revert text Permit INVALID_SIG
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: approve
  call: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12'
  is: true
  says: approve succeeds by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: all-gas
  bytecode: '0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1'
  has: 5afa1580156115cf
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-130dbc28, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CRV777 wrapper: permit recovers the owner by ECDSA only, reverting on a failed recovery;
    approve works directly. INFORMATIONAL PQ-19 notice, not LOW. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_call at the block: permit with the owner's ECDSA signature succeeds, with another owner reverts Permit INVALID_SIG; no ERC-1271 selector; approve from a plain account returns true"
  claims: "cd02d17dec1d7d22d885590e292a76ec3eb7f758bc37a43f2ff78be5e553983d"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live signed permit, its owner-bound revert, both absent ERC-1271 selectors and the direct approve are checked; the zero supply is stated and checked"
  claims: "73956fd4d7f192abfe90d0a2cc25f40e750f9608de3279271c537863f5825c48"
related: []
---

## What happens

CRV777 wraps Curve DAO Token and lets a holder approve a spender by a signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block its supply is zero, so nobody holds it.

## Evidence

- [permit](https://etherscan.io/address/0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1#code) recovers the signer with ECDSA and reverts with Permit INVALID_SIG unless it is the owner.
- [approve](https://etherscan.io/address/0x130dbc285fbdd65ac70b4a1d7a6b8485e65e6ab1#code) sets an allowance by a direct call that takes no signature.

## Reviewer notes

### Mechanism

The code was read from bytecode. permit (selector 0xd505accf) checks the deadline (EXPIRED), increments nonces[owner], hashes the Uniswap V2 permit typehash 0x6e71edae... with owner, spender, value, nonce and deadline under the constant domain separator 0xb8bfff30..., and STATICCALLs the precompile forwarding all gas (GAS STATICCALL at 0x15bd). It then requires the recovered address to be non-zero and equal to owner, else reverts with 'Permit INVALID_SIG'. Executed at the block with eth_call: a permit signed by a fresh EOA key (0x367e7b6e...) for owner 0x367e7b6e... succeeds; the same signature with owner 0x...dead reverts with Permit INVALID_SIG. approve(address,uint256) called from that EOA returns true with no signature. Under EIP-8151 an owner whose account has real code makes ecrecover return nothing, so permit reverts for it; approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (bytes 5afa1580156115cf), so the higher price breaks nothing by itself.
- Ruled out: a second recovery: the other STATICCALLs either follow an EXTCODESIZE check or send selector-encoded calldata to a contract, not the precompile.
- Ruled out: an unused implementation: the code is not a proxy target; it embeds its own underlying token (Curve DAO Token) and domain separator, so it is its own token; the 14 other addresses of its code family were not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
