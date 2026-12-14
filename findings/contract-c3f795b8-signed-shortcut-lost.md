---
id: contract-c3f795b8-signed-shortcut-lost
format: 2
title: USDZEUS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: code-here
  code: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  is: contract
  bytes: 3190
  says: 3,190 bytes of contract code run at this address, not a delegation
  for:
  - notes
- id: not-proxy
  storage: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the address''s EIP-1967 implementation slot is empty: this address is no proxy'
  for:
  - notes
- id: not-proxy-admin
  storage: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the address's EIP-1967 admin slot is empty too
  for:
  - notes
- id: version
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: VERSION()(string)
  is: 6.0.0
  says: the code answers VERSION 6.0.0, the version CoreDeployer's verified source declares
  for:
  - notes
- id: vault-fn
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: vault()(address)
  is: '0xF195C4C10D222044F1F07bc9F41b29c2CF6AF53a'
  says: the token names 0xF195C4C10D222044F1F07bc9F41b29c2CF6AF53a as its Vault
  for:
  - evidence-3
  - what
- id: stable-fn
  call: '0xf195c4c10d222044f1f07bc9f41b29c2cf6af53a'
  fn: stable()(address)
  is: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  says: that Vault names this token as its stablecoin
  for:
  - what
- id: symbol
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: symbol()(string)
  is: USDZEUS
  says: the token's symbol is USDZEUS
  for:
  - notes
- id: supply
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: totalSupply()(uint256)
  is: 110138484
  says: 'the token has a supply of 110,138,484 base units at the block: it is in use here'
  for:
  - notes
- id: sep
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x5d1e2d1d4f4cad02cfdf88e99568cf5cdd566eaa517220d3fa4d606ea5238dce'
  says: the EIP-712 domain the permit simulations were built from, read at the block
  for:
  - notes
- id: permit-fn
  selector: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  data: '0xd505accf0000000000000000000000005dbd7e9eb33d244c2bd7ffbd46ec857d23fdb4f4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f4240ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0581bd582d7e841e7539d5a5b0c80961251d737a05f4b7c5c4f325f764d0d23c67ea575375e20aebbf85075fa4de59ae9242bd5443699fa7c605fad9be2bc3dd'
  says: a simulated permit signed by the holder for a fresh spender executes at the block
  is: ''
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f4240ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b2426c7ecd018de09ee3521cbe70f6ac04742686e1f6dc06832486790097d01a61e21faa96f28dca6fb155718295b14718ca2cc77f86093cab4d878015017da18'
  reverts_with: INVALID_SIGNER
  says: 'the same permit naming another holder reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - justification
  - what
- id: mint-gated
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: mint(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x5dbd7E9EB33d244C2Bd7FFbD46ec857D23Fdb4f4'
  reverts_with: '0x8d1af8bd'
  says: mint from an address that is not the Vault reverts with the OnlyVault error
  for:
  - evidence-3
  - what
- id: burn-gated
  call: '0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558'
  fn: burn(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x5dbd7E9EB33d244C2Bd7FFbD46ec857D23Fdb4f4'
  reverts_with: '0x8d1af8bd'
  says: burn from an address that is not the Vault reverts with the OnlyVault error
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3f795b8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A ZStable-family USDZEUS copy with no verified source: the card stays a candidate on executed evidence
    (author and refuter both re-ran a holder-signed permit through the code and watched it succeed, and the refuter''s
    disassembly shows one STATICCALL only, permit''s ecrecover, the recovered word compared with the owner parameter,
    no isValidSignature selector in the 3,190 bytes). Under EIP-8151 a holder whose account takes real code loses
    permit while approve survives; PQ-19 migration notice at INFORMATIONAL. Supply 110,138,484 with holders, address
    holds 0, not a proxy. Fix: tell holders permit stops when their account takes real code and approve does not.
    Kept at the author''s evidence level (executed) and status (candidate); refuter agreed.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999, several as live executions: the EIP-1967 implementation and admin slots read zero and the code holds no DELEGATECALL, so the ZStable token runs here itself and the row's proxy claim is corrected; a simulated permit signed by a fresh key for itself succeeded and the same call naming another owner reverted INVALID_SIGNER, so the recovered address must equal the owner; approve writes the caller's allowance with no signature and neither ERC-1271 selector is present; mint and burn reverted with OnlyVault for a non-vault caller. PQ-19 migration notice at INFORMATIONAL follows from the code, the executed paths and the state."
  claims: "c2fc025a50760ea6cd1c467461eae7407b08da7f1c773b43ab0834e6e4186e5c"
related: []
---

## What happens

This USDZEUS token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is one Vault's stablecoin; its mint and burn refuse a caller that is not the Vault.

## Evidence

- [permit](https://etherscan.io/address/0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558#code) recovers the signer with ECDSA; a simulated permit succeeds, one naming another holder reverts.
- [approve](https://etherscan.io/address/0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558#code) sets the caller's allowance without a signature; no ERC-1271 selector: the holder's account is never asked.
- [vault()](https://etherscan.io/address/0xc3f795b8a48f39e321ddf2e4e94afd22f44aa558#code) names the Vault; its mint and burn refuse a caller that is not the Vault.

## Reviewer notes

### Mechanism

This address runs the ZStable token itself: it answers vault() with 0xF195C4C10D222044F1F07bc9F41b29c2CF6AF53a and VERSION() with 6.0.0, the version string the CoreDeployer 0xb590c2fa06f5b0fc2943b801b135395d6312475a's verified source declares, and that Vault's stable() names this token. Its 16-entry selector table is solmate's ERC20 plus vault(), VERSION() and the vault-gated mint and burn. The row claimed a proxy whose implementation slot named an implementation settled not-affected at its own address: the EIP-1967 implementation and admin slots read zero and the code holds no DELEGATECALL opcode (its three 0xf4 bytes sit inside the embedded Vault address), so the token runs here, as the Coin 0xdef44623 in the same wave turned out to. permit builds its digest from the stored DOMAIN_SEPARATOR (read at the block for the simulations) and recovers with the ecrecover precompile, the code's only precompile call; a simulated permit signed by a fresh key for itself succeeds and the same call naming another owner reverts INVALID_SIGNER, so the recovered address must equal the owner. approve sets the caller's allowance without a signature; neither ERC-1271 selector is present, so the code never asks a holder's account. mint and burn revert with the OnlyVault error for any caller but the Vault (both simulated).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: the EIP-1967 implementation and admin slots read zero at the block and the code holds no DELEGATECALL opcode; the token code runs at this address itself.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: another recovery in the code: the runtime code makes one precompile call, the ecrecover inside permit; mint and burn take no signature and revert with the OnlyVault error for a caller that is not the Vault.
- Ruled out: an unused copy: totalSupply() reads 110,138,484 base units at the block and the Vault names this token as its stablecoin.
- Ruled out: an EIP-7702 delegation at the address: the code is 3,190 bytes of contract code, not a 23-byte delegation indicator.
- Ruled out: a misleading value: the Vault's USDC reserve (mainnet USDC by usdc()) read 0 at the block, so the card claims no backing; the value at stake is the holders' 110.14 token supply, unpriced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
