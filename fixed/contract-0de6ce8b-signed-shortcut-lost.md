---
id: contract-0de6ce8b-signed-shortcut-lost
format: 2
title: Theta Wheel share holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  code: bytecode
  code_url: https://etherscan.io/address/0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520#code
  proxy_of: '0xe9be165abb896f09d9569e1769a4f92242a1bd26'
  copies: 96
  family: fc3e535c4465d9d23fd6a64bbd871515
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  fn: name()(string)
  is: Theta Wheel WBTC/USDC - 80000
  says: the token names itself a Theta Wheel WBTC/USDC share
  for:
  - what
- id: permit-sel
  selector: '0xe9be165abb896f09d9569e1769a4f92242a1bd26'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the clone runs has an EIP-2612 permit
  for:
  - what
- id: permit-ecdsa
  bytecode: '0xe9be165abb896f09d9569e1769a4f92242a1bd26'
  has: 805260015afa1561183f575f516001600160a01b03811615611835
  says: the signature is recovered by the ecrecover precompile (address 1) with all remaining gas, and a zero result
    is rejected
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0xe9be165abb896f09d9569e1769a4f92242a1bd26'
  has: 5b1681810361027e5761027c868686611580565b005b86516325c0072360e11b8152
  says: the recovered address must equal the owner argument to reach the approval, else permit reverts ERC2612InvalidSigner
    (0x4b800e46)
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cb0653840625617e6919fa621c4057abd1a020e9f2bc6d9723e2b9f09255e98877993962ce4ec6a53d0c3a23914909a791327c4724da0127955429cd90bef0f93'
  is: 0x
  says: a permit signed with ECDSA by the holder's own key (test key 1 for its address) is accepted
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000beef'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit whose signature recovers another address than the holder is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: approve-sel
  selector: '0xe9be165abb896f09d9569e1769a4f92242a1bd26'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: approve-call
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any address can approve a spender by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: vault
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  fn: vault()(address)
  is: '0xb1af423604d27922b8dc80caadf51442787fab08'
  says: the share token's vault
  for:
  - evidence-3
- id: mint-vault
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb1af423604d27922b8dc80caadf51442787fab08'
  is: 0x
  says: the vault can mint shares
  for:
  - evidence-3
- id: mint-other
  call: '0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8d1af8bd'
  says: any other sender is refused when it tries to mint
  for:
  - evidence-3
- id: no1271
  bytecode: '0xe9be165abb896f09d9569e1769a4f92242a1bd26'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0de6ce8b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault share token clone (unverified): permit is ECDSA-only, approve works directly: INFORMATIONAL
    under PQ-19 (was LOW). No shares at the block. Bytecode evidence, stays a candidate. Refuter agreed; no reader
    corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA permit with signer==owner check (permit-ecdsa, permit-cmp, permit-ok/bad), direct approve open (approve-call), zero supply and vault-only mint all pass on the node"
  claims: "e4bbdb0afe232118b476262f9143c82076020297b96916a4c0c75f179018a5c0"
related: []
---

## What happens

This Theta Wheel vault share token lets a holder approve a spender by signing a permit, which it checks with ECDSA against the holder. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and approve stays a direct call. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xe9be165abb896f09d9569e1769a4f92242a1bd26#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0x0de6ce8b8ec6b92ef2e3cac4a88185781cee0520#code) is a direct call any holder can make without a signature.
- Only its [vault](https://etherscan.io/address/0xb1af423604d27922b8dc80caadf51442787fab08) can mint shares, and the share supply is zero at the block.

## Reviewer notes

### Mechanism

The address is a minimal clone (EIP-1167) of unverified code at 0xe9be165a...; read from the bytecode. permit (0xd505accf) checks the deadline (ERC2612ExpiredSignature), increments nonces[owner], hashes the EIP-2612 struct with PERMIT_TYPEHASH 0x6e71edae... under the EIP-712 domain 'WheelVaultShare' version 1, and calls the ecrecover precompile with all remaining gas (GAS then STATICCALL at 0x1817, OpenZeppelin 5 tryRecover: ECDSAInvalidSignature on a zero result). At 0x269 the recovered address is compared with the owner argument: equal jumps to _approve (0x1580), else it reverts ERC2612InvalidSigner (0x4b800e46). An eth_call with a permit signed by a test key for its own address succeeds; one whose signature recovers another address reverts ERC2612InvalidSigner. approve (0x095ea7b3) sets the caller's allowance with no signature. mint succeeds from vault() and reverts 0x8d1af8bd from any other sender. totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 96 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector bytes (0x1626ba7e absent) and the scan counts one recovery call in it.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), no constant amount.
- Ruled out: a closed path: permit runs at the block (a holder-signed permit passes in an eth_call); the supply is zero, so no holder has shares today, but the vault can mint new ones.
- Ruled out: another signed act: mint is gated by the vault address, not by a signature; this is the code's only recovery.
- Ruled out: copies: the study counts 95 more addresses running this code; the dossier lists none, and their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
