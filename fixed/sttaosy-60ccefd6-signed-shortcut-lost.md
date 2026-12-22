---
id: sttaosy-60ccefd6-signed-shortcut-lost
format: 2
title: Permit approvals stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost for such a holder; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60ccefd60ba522f9221f122bb80a1e8cbab9285f'
  name: StTAOSY
  code: verified
  code_url: https://etherscan.io/address/0x820a7f7cce3c799ef032fbd0cb27094c0a66db63#code
  proxy_of: '0x820a7f7cce3c799ef032fbd0cb27094c0a66db63'
  copies: 2
  family: f9986825061aa0cdc9a5604c6e5a1c1c
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with the direct approve call, not a permit signature, before moving the account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x820a7f7cce3c799ef032fbd0cb27094c0a66db63'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20PermitUpg.sol'
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: compare
  source: '0x820a7f7cce3c799ef032fbd0cb27094c0a66db63'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20PermitUpg.sol'
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x60ccefd60ba522f9221f122bb80a1e8cbab9285f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xf7306b87c4101c149b9b8806bbd58585c3afd1df28a0bc7f7777147ee775e827'
  - '0x57b3bf3332514d392b29a38b94649d6bada356e9aae989ef3007f584e6fda8e4'
  is: []
  says: a valid permit signature by the owner's key executes
  for:
  - justification
- id: permit-wrong-owner
  call: '0x60ccefd60ba522f9221f122bb80a1e8cbab9285f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xf7306b87c4101c149b9b8806bbd58585c3afd1df28a0bc7f7777147ee775e827'
  - '0x57b3bf3332514d392b29a38b94649d6bada356e9aae989ef3007f584e6fda8e4'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature for another owner is refused
  for:
  - notes
- id: stub-same
  call: '0x60ccefd60ba522f9221f122bb80a1e8cbab9285f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xf7306b87c4101c149b9b8806bbd58585c3afd1df28a0bc7f7777147ee775e827'
  - '0x57b3bf3332514d392b29a38b94649d6bada356e9aae989ef3007f584e6fda8e4'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with code at the owner that answers the ERC-1271 magic value is refused the same way
  for:
  - justification
  - what
- id: approve-ok
  call: '0x60ccefd60ba522f9221f122bb80a1e8cbab9285f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: the holder's direct approve call succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x60ccefd60ba522f9221f122bb80a1e8cbab9285f'
  fn: totalSupply()(uint256)
  is: '25635697554'
  says: the token has a nonzero supply
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x60ccefd6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (PendleERC20PermitUpg.sol:51) and requires signer == owner (:52); stub-same shows no ERC-1271 branch; permit-ok and approve-ok show both halves live."
  claims: "57dd6d1a51a1b058da45ba066b34a50faca83ea1d9d315a8d6a9c85cf3808ed6"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA only and requires it to equal the owner; an account with real code is never asked through ERC-1271. A holder whose account takes real code can no longer sign a permit, but can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x820a7f7cce3c799ef032fbd0cb27094c0a66db63#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

permit-ok and permit-wrong-owner show the signed path runs and checks the owner. recover and compare cite the ECDSA recovery and the equality check. stub-code and stub-same show an owner with code that answers ERC-1271 fails identically to one without code. supply shows tokens exist. approve-ok shows the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: stub-same returns the same invalid-signature revert with and without code at the owner.
- Ruled out: dormancy: supply is nonzero and permit-ok succeeds for a valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
