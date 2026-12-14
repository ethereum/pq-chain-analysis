---
id: secret-36391948-signed-shortcut-lost
format: 2
title: Secret token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  name: Secret
  code: bytecode
  code_url: https://etherscan.io/address/0x3639194873f5f30eb00299e6c344775ec686e98b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Give approvals with a direct approve call instead of a permit signature once the holder's account takes
  real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-cmp
  bytecode: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  has: 84810361021a57
  says: permit compares the recovered address with the owner argument and jumps to the revert at 0x021a when they
    differ
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  has: 6325c0072360e11b
  says: the revert at 0x021a is ERC2612InvalidSigner (0x25c00723 shifted left by one bit is 0x4b800e46)
  for:
  - notes
- id: no-1271
  selector: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit
  for:
  - what
- id: approve-sel
  selector: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-tx
  tx: '0x88066699f09ed49ee1fafc5618b997d871e444f5bd64afa366e667a68836522e'
  to: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  ok: true
  says: a holder called approve on the token directly and it succeeded
  for:
  - action
  - evidence-2
- id: no-owner
  selector: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: paused()
  absent: true
  says: the code has no pause
  for:
  - what
- id: name
  call: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: name()(string)
  is: Secret
  says: the token names itself Secret
  for:
  - name
- id: supply
  call: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e9 SEC
  for:
  - what
- id: bal-launch
  call: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e6c8e44b6e904f2bf5cad1aecc8b8af4a757783'
  is: '999999999909488915341838829'
  says: the launch contract holds almost all the supply
  for:
  - what
- id: bal-buyer
  call: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc5dc901ddc3726012ac71c1daf85347fbfaa729'
  is: '90511084658161171'
  says: the one buyer holds the rest; the two balances add to the total supply
  for:
  - what
- id: nonce-launch
  call: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: nonces(address)(uint256)
  args:
  - '0x6e6c8e44b6e904f2bf5cad1aecc8b8af4a757783'
  is: '0'
  says: the launch contract has never had a permit used
  for:
  - what
- id: nonce-buyer
  call: '0x3639194873f5f30eb00299e6c344775ec686e98b'
  fn: nonces(address)(uint256)
  args:
  - '0xcc5dc901ddc3726012ac71c1daf85347fbfaa729'
  is: '0'
  says: the buyer has never used a permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36391948, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "811117892bdca845288bed623a5d0ae158e40f309bc50e0e732c3f0371d24850"
related: []
---

## What happens

The Secret (SEC) token takes approvals by a direct approve call or by a permit signature, checked with ECDSA only. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. Permit is live, with no owner or pause, but unused by its two holders.

## Evidence

- The [contract code](https://etherscan.io/address/0x3639194873f5f30eb00299e6c344775ec686e98b#code) recovers the permit signer with ECDSA and reverts unless it equals the owner; it has no ERC-1271 call.
- A holder [approved a spender directly](https://etherscan.io/tx/0x88066699f09ed49ee1fafc5618b997d871e444f5bd64afa366e667a68836522e), without a signature.

## Reviewer notes

### Mechanism

Unverified 3,030-byte token (code hash 0x85cf8ed3...5a67, the dossier's), an OpenZeppelin v5 ERC20Permit by its errors and layout. permit (selector 0xd505accf, body from 0x00ff) checks the deadline (ERC2612ExpiredSignature, pushed as 0x313c8981<<1), builds the EIP-712 digest (0x1901 prefix), calls the ecrecover precompile with all gas (PUSH1 0x01 GAS STATICCALL at 0x0b22), then at 0x0207 compares the recovered address with the owner argument and, if they differ, reverts with ERC2612InvalidSigner (0x25c00723<<1 = 0x4b800e46) at 0x021a; if equal it jumps to the approve logic. approve (0x095ea7b3) sets the caller's allowance with no signature. No ERC-1271 call, no owner, no pause, no mint or burn selector. Deployed at block 26,120,049; its whole supply of 1e9 SEC was minted to the launch contract 0x6e6c...7783 and one EOA with an EIP-7702 delegation (0xcc5d...a729) bought, approved the launch contract directly and sold back; the two balances add to the total supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so no rated gas finding.
- Ruled out: a path closed for good: no owner or pause selector exists, so permit stays open.
- Ruled out: a signature another party relies on later: a permit is used at once and only sets an allowance, which the holder can change directly.

### Questions

- Whose money is at stake: 99.99% of the supply sits with the launch contract 0x6e6c8e44b6e904f2bf5cad1aecc8b8af4a757783, whose owner and purpose are not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
