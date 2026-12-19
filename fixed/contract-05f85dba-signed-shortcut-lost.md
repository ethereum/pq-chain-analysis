---
id: contract-05f85dba-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Permit checks only the holder's ECDSA key; a holder with real code loses it but can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  code: bytecode
  code_url: https://etherscan.io/address/0x05f85dbae7347dac38286c3d91bd998b2e542981#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 24
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to call approve directly once their accounts take real code; their permit signatures
  stop counting.
evidence_level: bytecode
checks:
- id: name
  call: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  fn: name()(string)
  is: TESTcUsdc
  says: the vault's on-chain name is TESTcUsdc
  for:
  - what
- id: asset
  call: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
- id: permit-sel
  selector: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: ecrecover
  bytecode: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
- id: invalid-signer
  bytecode: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  has: 16816001600160a01b0316146123c6576040517f4b800e46
  says: the recovered address is compared with the owner, and a mismatch reverts with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c687ffbb88c7f2299055573ddf9602d7acad3c878cf90a8dc74f4c97970b4f0af797a7112171f31fa39291162c96c3ea7f232241baa52006564d15b4e7b1a20d1'
  is: 0x
  says: a permit signed with ECDSA by the owner's own key is accepted at the block
  for:
  - justification
  - what
- id: wrong-owner
  call: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 28
  - '0x687ffbb88c7f2299055573ddf9602d7acad3c878cf90a8dc74f4c97970b4f0af'
  - '0x797a7112171f31fa39291162c96c3ea7f232241baa52006564d15b4e7b1a20d1'
  reverts_with: '0x4b800e46'
  says: a permit whose recovered signer is not the owner reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: no-proxy
  storage: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  is: 24018509
  says: the vault holds 24.018509 USDC
  for:
  - notes
- id: gov
  call: '0x05f85dbae7347dac38286c3d91bd998b2e542981'
  fn: governance()(address)
  is: '0xc167d082c50b32ef0720f65a43ad1f8936e0831f'
  says: the vault's governance address
  for:
  - notes
- id: gov-live
  nonce: '0xc167d082c50b32ef0720f65a43ad1f8936e0831f'
  is: 26
  says: governance is an account that has sent 26 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05f85dba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TESTcUsdc vault, unverified: ERC20Permit (OpenZeppelin 5.x errors) recovers with ecrecover, no
    ERC-1271; approve stays direct; not paused, live. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate
    (bytecode). Refuter agrees; verify_card accepted. Open: who holds the 24 shares.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and reverts for another owner, no ERC-1271 (ecrecover, wrong-owner, no-1271); approve stays a direct call (approve)"
  claims: "2bf8ce2b4b204b21decca3d1ca5e61e5de28b45e9850f061b51e43ea79183668"
related: []
---

## What happens

This unverified USDC vault, named TESTcUsdc, lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer sign permits; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x05f85dbae7347dac38286c3d91bd998b2e542981#code) recovers the permit signer with ecrecover and reverts unless it is the owner; it has no ERC-1271 check.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf) builds the EIP-712 digest with the stored DOMAIN_SEPARATOR, calls the ecrecover precompile with all remaining gas (PUSH 1 ... GAS STATICCALL), and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address equals owner. The custom errors ECDSAInvalidSignature, ECDSAInvalidSignatureLength, ECDSAInvalidSignatureS and ERC2612InvalidSigner match OpenZeppelin Contracts 5.x ERC20Permit with its ECDSA library (exact 5.x release unknown). ERC20Permit never asks ERC-1271, so the order of ECDSA and ERC-1271 does not arise: the code holds no 0x1626ba7e selector. A simulated permit signed by a throwaway key for its own address succeeds at the block; the same signature with another owner reverts with ERC2612InvalidSigner. approve (0x095ea7b3) succeeds for any caller. The vault is not paused at the block; its governance is an EOA with 26 transactions, which holds the pause and unpause functions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount on the recovery: the precompile staticcall forwards GAS, so nothing breaks at activation with nobody migrating.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the dossier lists no copies or proxies.
- Ruled out: a closed path: paused() is false at the block and a simulated permit for a fresh owner succeeds.

### Questions

- Who holds the vault's 24.018509 shares (Transfer logs of this address)? Until that is read, whose money the 24 USDC is stays open; governance 0xc167d082c50b32ef0720f65a43ad1f8936e0831f holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
