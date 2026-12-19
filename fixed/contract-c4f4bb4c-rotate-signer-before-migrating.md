---
id: contract-c4f4bb4c-rotate-signer-before-migrating
format: 2
title: Voucher calls stop if the voucher signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer moves its account to real code, and the owner can replace
  that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4f4bb4cd9c2098dd1eb11e0055fd0e212c967fc'
  code: bytecode
  code_url: https://etherscan.io/address/0xc4f4bb4cd9c2098dd1eb11e0055fd0e212c967fc#code
  proxy_of: '0x8482e56398265ed783c067a26addcd4722eb8276'
  copies: 2
  family: aa3d98ebbae8ff37aab981bac868da26
  upgradeable: 'yes'
  admin: '0x7213d217c120495e1b183f6677d95447f768a825'
value:
  usd: 199
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Replace the voucher signer with setVoucherSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xc4f4bb4cd9c2098dd1eb11e0055fd0e212c967fc'
  fn: voucherSigner()(address)
  is: '0x8bfce4a1d7e02a0764cdc11bfd31715eeec2ab8a'
  says: the stored voucher signer at the block
  for:
  - what
- id: signercode
  code: '0x8bfce4a1d7e02a0764cdc11bfd31715eeec2ab8a'
  is: empty
  says: the voucher signer's account has no code at the block, so it signs today
  for:
  - notes
- id: owner
  call: '0xc4f4bb4cd9c2098dd1eb11e0055fd0e212c967fc'
  fn: owner()(address)
  is: '0x7213d217c120495e1b183f6677d95447f768a825'
  says: the owner who can replace the voucher signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7213d217c120495e1b183f6677d95447f768a825'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ecrec
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp1a
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 6003546001600160a01b0316612b55612b196107ff86612206
  says: the first voucher path loads the voucher signer from slot 3 before recovering the voucher
  for:
  - evidence-1
  - what
- id: cmp1b
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 5b6001600160a01b031614612b7c5760405163c9d4e06360
  says: the first voucher path reverts with error 0xc9d4e063 when the recovered address is not the stored signer
  for:
  - evidence-1
  - what
- id: cmp2
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 6003546001600160a01b0316612f0a612b196107ff866124f2565b6001600160a01b031614612f315760405163c9d4e06360e01b815260040160405180910390fd
  says: the second voucher path compares the recovered address with slot 3 and reverts with 0xc9d4e063 when they
    differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: setsel
  selector: '0x8482e56398265ed783c067a26addcd4722eb8276'
  fn: setVoucherSigner(address)
  says: the implementation has setVoucherSigner
  for:
  - evidence-2
- id: disp
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 63af6e40d01461061c57
  says: the dispatcher sends setVoucherSigner to its handler at 0x061c
  for:
  - evidence-2
- id: handler
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 5b34801561062857600080fd5b50610293610637366004614687565b611c5d56
  says: the handler decodes the address and jumps to the body at 0x1c5d
  for:
  - evidence-2
- id: setter
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 5b611c6561234e565b611c6e81612803565b5056
  says: the body runs the owner check (0x234e) and then the write of the signer (0x2803)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 5b336123807f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b0316146110515760405163118cdaa760
  says: the owner check compares the caller with the Ownable owner slot and reverts with OwnableUnauthorizedAccount
    otherwise
  for:
  - action
  - evidence-2
  - what
- id: write
  bytecode: '0x8482e56398265ed783c067a26addcd4722eb8276'
  has: 5b6001600160a01b03811661282a5760405163d92e233d60e01b815260040160405180910390fd5b600380546001600160a01b0319166001600160a01b038316908117
  says: the write rejects the zero address and stores the new signer in slot 3, the slot both voucher paths compare
    with
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4f4bb4c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Upgradeable proxy (unverified implementation 0x8482..., read from bytecode): two voucher functions
    (0x95203d78, 0xd7353127) recover a voucher tied to the caller, with a deadline and a one-time nonce, and compare
    it with the stored voucherSigner (slot 3), which only the owner (an account without code) replaces with setVoucherSigner;
    no ERC-1271 path. A voucherSigner that takes real code stops vouchers until replaced: PQ-17, INFORMATIONAL (was
    LOW), liveness. Not PQ-15: checked in the same call that uses it, and the owner can already void outstanding
    vouchers. Candidate on bytecode evidence, with an open question on what a voucher grants; whose left empty.
    Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both voucher paths compare the recovered address with slot 3 and revert with 0xc9d4e063 (cmp1a, cmp1b, cmp2); setVoucherSigner is onlyOwner and writes slot 3, and the owner has no code"
  claims: "5164ece0827a791b2d4c0ba8ae65bc49c1cd257fd5211bf4f40a6d0e53261172"
related: []
---

## What happens

Two functions of this contract accept a call only with a voucher whose ECDSA signature recovers to the stored voucher signer. If that signer's account moves to real code, those calls revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x8482e56398265ed783c067a26addcd4722eb8276#code) compares the recovered address with the stored voucher signer and reverts if they differ.
- The [owner](https://etherscan.io/address/0x7213d217c120495e1b183f6677d95447f768a825), an account without code, can replace the signer with setVoucherSigner.

## Reviewer notes

### Mechanism

Unverified implementation 0x8482...8276 behind an EIP-1967 proxy. Selector 0x95203d78 (entry 0x1881) checks a per-account status byte (slot 1 mapping) equals 4, then 0x2a58 requires msg.sender to equal an address in the voucher struct, loads slot 3 (voucherSigner) at 0x2aff, recovers the voucher through OpenZeppelin ECDSA (tryRecover at 0x430a, ecrecover with all gas at 0x4388) and reverts with 0xc9d4e063 if the address differs (0x2b5f). Selector 0xd7353127 (entry 0x1e6c) requires status 5, then 0x2e4b does the same sender check and the same slot 3 comparison at 0x2ef0-0x2f30. setVoucherSigner (0xaf6e40d0, dispatcher to 0x061c, body 0x1c5d) runs onlyOwner (0x234e: caller vs the OpenZeppelin Ownable namespaced slot, error 0x118cdaa7), rejects the zero address (0x2803) and writes slot 3. Under EIP-8151 an account with real code recovers nothing, so OpenZeppelin recover reverts; the owner must install a new signer first.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation bytecode; the EXTCODESIZE near the recovery (0x42d8) belongs to Address.verifyCallResultFromTarget, not to a signer branch.
- Ruled out: an unset or contract signer: voucherSigner() is 0x8bfc...ab8a and that account has no code at the block.
- Ruled out: an owner who cannot act: owner() is 0x7213...a825, an account without code, not zero.
- Ruled out: breaks by itself: the dossier's replay of 0x15dbf297... succeeds under EIP-8151 alone and with a delegated signer; only the run with real code at the signer changes the outcome. The recovery forwards all gas, so no fixed gas amount.
- Ruled out: a rated rechecked-voucher issue: the owner can already void every outstanding voucher today by setVoucherSigner, without anyone migrating; what the vouchers grant is not readable from unverified code (see questions).

### Questions

- What do the two voucher functions (selectors 0xd7353127 and 0x95203d78) grant, and whose is the ETH this address holds? The implementation is unverified, so the card leaves whose money it is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
