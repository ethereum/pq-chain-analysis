---
id: contract-7b3d6f62-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its voucher signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the voucher signer moves to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b3d6f627011db3125f33540b9123f91b61935d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff92e5f9ceb79fa83978dd6f61e5b8e5718c464a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 128
impact: liveness
action: Replace the voucher signer with setVoucherSigner before moving that signer's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  fn: voucherSigner()(address)
  is: '0x4896c22a83edf6d5896b5c4bc93edc3c9cd25858'
  says: the stored voucher signer at the block
  for:
  - justification
  - what
- id: signercode
  code: '0x4896c22a83edf6d5896b5c4bc93edc3c9cd25858'
  is: empty
  says: the voucher signer has no code at the block
  for:
  - what
- id: ep
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the paymaster serves EntryPoint v0.7
  for:
  - what
- id: good
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006071ec694464c0372f48cf1184e76c2e270031b943c355d556d4099e137a4c6ad400000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000104df9e67456e07e60645cf86724f918d72e250d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000004897e0000000000000000000000000000b233000000000000000000000000000000000000000000000000000000000000de3f00000000000000000000000000000000000000000000000000000000053939720000000000000000000000000000000000000000000000000000000000000420000000000000000000000000000000000000000000000000000000000000056000000000000000000000000000000000000000000000000000000000000001b8aac5d4240af87249b3f71bc8e4a2cae074a3e419ea6d13ac0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001243c3b752b01845adb2c711129d4f3966735ed98a9f09fc4ce570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000144896c22a83edf6d5896b5c4bc93edc3c9cd258580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4e9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000078a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000095ea7b30000000000000000000000007b3d6f627011db3125f33540b9123f91b61935d8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001097b3d6f627011db3125f33540b9123f91b61935d80000000000000000000000000000e7a80000000000000000000000000000ea600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aebc7f2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071afd498d00004b4f49f8ca9a32c5db60a9ea79b83fad848eb53ee78df0e2709e274010bfc9167195cbe11edbf472a85070dc9e394aa611070825cf2e40f7aa7d27e0492adcb46fba4c3ed040c18b6401048134fd00fe742a5077ef2a291e7ca7bae93fd192b01b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416218acc0eafcc89e7595f5adc916b0dbfc7347a4b46182f3268c70f7e8d7049b4a946d69f75aae5073293e288df9528f1a2d129941b9512b8126aa1d376da0771c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  at: 26344843
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000006aebc7f200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the real voucher operation validates with signature status 0 at the block before its transaction
  for:
  - evidence-1
  - justification
  - what
- id: bad
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006071ec694464c0372f48cf1184e76c2e270031b943c355d556d4099e137a4c6ad400000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000104df9e67456e07e60645cf86724f918d72e250d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000004897e0000000000000000000000000000b233000000000000000000000000000000000000000000000000000000000000de3f00000000000000000000000000000000000000000000000000000000053939720000000000000000000000000000000000000000000000000000000000000420000000000000000000000000000000000000000000000000000000000000056000000000000000000000000000000000000000000000000000000000000001b8aac5d4240af87249b3f71bc8e4a2cae074a3e419ea6d13ac0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001243c3b752b01845adb2c711129d4f3966735ed98a9f09fc4ce570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000144896c22a83edf6d5896b5c4bc93edc3c9cd258580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4e9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000078a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000095ea7b30000000000000000000000007b3d6f627011db3125f33540b9123f91b61935d8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001097b3d6f627011db3125f33540b9123f91b61935d80000000000000000000000000000e7a80000000000000000000000000000ea600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aebc7f2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071afd498d00004b4f49f8ca9a32c5db60a9ea79b83fad848eb53ee78df0e2709e274010bfc9167195cbe11edbf472a85070dc9e394aa611070825cf2e40f7aa7c27e0492adcb46fba4c3ed040c18b6401048134fd00fe742a5077ef2a291e7ca7bae93fd192b01b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416218acc0eafcc89e7595f5adc916b0dbfc7347a4b46182f3268c70f7e8d7049b4a946d69f75aae5073293e288df9528f1a2d129941b9512b8126aa1d376da0771c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  at: 26344843
  reverts_with: '0xc9d4e063'
  says: the same operation with one byte of the voucher signature changed reverts InvalidVoucherSignature
  for:
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x8016f56d83ca1b3518e75495d9dfe278bbce5fe19ddbbe3abc0be5503848e9e6'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the bundle with the voucher operation succeeded
  for:
  - evidence-1
- id: rotate
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  data: '0xaf6e40d00000000000000000000000004896c22a83edf6d5896b5c4bc93edc3c9cd25858'
  from: '0xff92e5f9ceb79fa83978dd6f61e5b8e5718c464a'
  is: 0x
  says: setVoucherSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  data: '0xaf6e40d00000000000000000000000004896c22a83edf6d5896b5c4bc93edc3c9cd25858'
  from: '0x4896c22a83edf6d5896b5c4bc93edc3c9cd25858'
  reverts_with: '0x118cdaa7'
  says: setVoucherSigner reverts OwnableUnauthorizedAccount for anyone else
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  fn: owner()(address)
  is: '0xff92e5f9ceb79fa83978dd6f61e5b8e5718c464a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xff92e5f9ceb79fa83978dd6f61e5b8e5718c464a'
  is: 9
  says: the owner account has sent transactions
  for:
  - notes
- id: no1271
  bytecode: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: sel
  selector: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  fn: setVoucherSigner(address)
  says: the setter is in the runtime code
  for:
  - evidence-2
- id: paused
  call: '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  fn: paused()(bool)
  is: false
  says: the paymaster is not paused at the block
  for:
  - notes
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b3d6f627011db3125f33540b9123f91b61935d8'
  is: 6973232451158841
  says: the paymaster's own gas deposit at the EntryPoint, which pays for sponsored operations
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x7b3d6f627011db3125f33540b9123f91b61935d8"
  data: "0xaf6e40d0000000000000000000000000abababababababababababababababababababab"
  from: "0xff92e5f9ceb79fa83978dd6f61e5b8e5718c464a"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVoucherSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x7b3d6f627011db3125f33540b9123f91b61935d8"
  data: "0xaf6e40d0000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b3d6f62, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 paymaster (unverified): sponsored operations need a voucher signed by the stored voucher
    signer; the live owner replaces it with setVoucherSigner; INFORMATIONAL PQ-17, candidate. Refuter agreed; check
    accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the real voucher operation validates and a one-byte change reverts InvalidVoucherSignature; owner-only setVoucherSigner succeeds from the live owner; no ERC-1271"
  claims: "09b2cd36359bfa3b98a5cfab58e0cfc96c595b797989bcf6b1e92f947a123e61"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "94148f1fc9a33ff29462489b18bfcc35e76f0ab8f7e5cda7debcedba63bf7bf4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "8d8d5c73d494204b8fdb9cd36e32bc3dc185745f7df01a8bc2286bd6723a3290"
related: []
---

## What happens

This ERC-4337 paymaster pays gas for operations that carry a voucher signed with ECDSA by its stored voucher signer. If that signer's account takes real code, vouchers stop validating; the check runs in the bundler's transaction, so no vouch can be set. The owner can replace the signer.

## Evidence

- [A sponsored operation](https://etherscan.io/tx/0x8016f56d83ca1b3518e75495d9dfe278bbce5fe19ddbbe3abc0be5503848e9e6) passes the paymaster's check with its voucher, and the same voucher with one byte changed is refused.
- [setVoucherSigner](https://etherscan.io/address/0x7b3d6f627011db3125f33540b9123f91b61935d8#code) replaces the signer when the owner calls it and reverts for anyone else.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (selector 0x52b7512c) accepts calls from EntryPoint v0.7 only. For a voucher operation the paymasterAndData after the 52-byte header carries a validity time, a cap, a voucher id and a 65-byte ECDSA signature; it names no signer. The code recovers the signer and compares it with the stored voucherSigner (0x4896...5858 at the block, an account with no code); a mismatch reverts InvalidVoucherSignature (0xc9d4e063), a used voucher reverts VoucherAlreadyUsed. Replaying the real operation of the cited transaction against validatePaymasterUserOp from the EntryPoint at the block before returns validation data with signature status 0; flipping one byte of the voucher signature reverts InvalidVoucherSignature. setVoucherSigner (0xaf6e40d0) is guarded by OpenZeppelin Ownable: the owner's call succeeds, another sender gets OwnableUnauthorizedAccount (0x118cdaa7). The owner is an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer chosen by the voucher itself: the voucher bytes name no address, and the recovered signer in real use equals voucherSigner().
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the runtime code; with the signer migrated the check reverts like any wrong signature.
- Ruled out: a pause closing the path: paused() is false at the block.
- Ruled out: the study's replay of the cited transaction with code at the signer: not cited, because the operation's account-creation data names the same address, so the account's own check may break too.
- Ruled out: a rated issue: the replay under EIP-8151 alone succeeds and no fixed gas amount for the recovery was found by the scan.
- Ruled out: the voucher as a signature others relied on: it is checked in the same call that uses it, so nobody acted on it before.
- Covered: the owner 0xff92…464a replaces the signer by setVoucherSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
