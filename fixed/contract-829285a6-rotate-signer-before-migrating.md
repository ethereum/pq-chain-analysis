---
id: contract-829285a6-rotate-signer-before-migrating
format: 2
title: Vault factory's request signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed requests stop only if the signer's account takes real code; the admin can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  code: bytecode
  code_url: https://etherscan.io/address/0x829285a66709ec611f760c0bf829c46cf8d84ea8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 117
impact: liveness
action: Have the admin Safe set a new request signer with 0x2a5f2f21 before the current signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: version
  call: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  data: '0xa0a8e460'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000486170696f6d7a2d706978656c2d72656c656173652d67617465642d7265636f76657261626c652d6c656e6465722d657468657265756d2d7661756c742d666163746f72792d763136000000000000000000000000000000000000000000000000'
  says: the contract's version string calls it a release-gated recoverable lender vault factory
  for:
  - what
- id: rec
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 600092839182805260015afa1562
  says: the signature is recovered by a staticcall to the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 60025462001891906001600160a01b0316620003f0565b6001600160a01b0385161415
  says: the recovered address is compared with the address stored in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: init-guard
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 5b60ff60015460a01c1615620026ae57
  says: the signed path requires the initialized flag at bit 160 of slot 1
  for:
  - what
- id: pause-guard
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 5b60ff60015460a81c16620007ef57
  says: the signed path reverts when the paused flag at bit 168 of slot 1 is set
  for:
  - what
- id: signer-guard
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 60025460ff8160a01c161590811562002d8f57
  says: the signed path requires the enabled flag at bit 160 of slot 2 and a non-zero signer
  for:
  - what
- id: slot1
  storage: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  slot: '0x1'
  is: '0x000000000000000000000001ef2a27f6d0dccee4cce9e6bd626a96476c7a2ce1'
  says: the initialized flag is set and the paused flag is clear at the block
  for:
  - what
- id: signer
  storage: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  slot: '0x2'
  is: '0x0000000000000000000000018ecd192f431d9cad7a4962f86cca1d3d98564313'
  says: the stored signer is 0x8ecd192f, enabled
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x8ecd192f431d9cad7a4962f86cca1d3d98564313'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: setter
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 5b60005462000a3a906001600160a01b0316620003f0565b33036200055957
  says: the signer setter 0x2a5f2f21 reverts unless the caller is the admin in slot 0
  for:
  - action
  - evidence-1
  - justification
- id: setter-write
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 6002805460ff60a01b84151560a01b166001600160a81b03199091166001600160a01b03841617179055
  says: the setter writes the new signer address and its enabled flag into slot 2
  for:
  - action
  - evidence-1
  - justification
- id: admin
  storage: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  slot: '0x0'
  is: '0x000000000000000000000000496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  says: the admin in slot 0 is the Safe 0x496624c2
  for:
  - action
  - evidence-1
  - justification
- id: admin-owner
  call: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  fn: getOwners()(address[])
  args: []
  is:
  - '0xb351ff905C42e3FdC35088c3705d67B7a9b4206A'
  says: the admin Safe has one owner
  for:
  - action
  - justification
- id: admin-threshold
  call: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  fn: getThreshold()(uint256)
  args: []
  is: '1'
  says: the admin Safe's threshold is one
  for:
  - action
- id: admin-live
  tx: '0xd57e6d119f5bce1c7666c921daba0336c271d41ffc7947886961a0cefcd2404e'
  to: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  ok: true
  says: the admin Safe's owner sent a transaction through it at block 26,276,832
  for:
  - notes
- id: approve
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 5b600080549092906001600160a01b0316330362000559
  says: the approval function 0xcf6076de reverts unless the caller is the admin
  for:
  - what
- id: approve-write
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 61018085945b01359384875260086020526040872055
  says: the approval stores the request's hash in the mapping at slot 8
  for:
  - what
- id: exec
  bytecode: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  has: 61018081013590620005ec826000526008602052604060002090565b548015620007dd57
  says: 0x14d7005c runs a request only when the mapping at slot 8 holds its approval, with no signature
  for:
  - what
- id: tx-signed
  tx: '0x4c06455055c750d7ddfaee004b259043824533ffb023f76851a728352bc39806'
  to: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  ok: true
  says: a signed request to this address succeeded at block 26,154,736
  for:
  - evidence-2
- id: log-signed
  logs: '0x829285a66709ec611f760c0bf829c46cf8d84ea8'
  topic: '0x4b36d266acd19fc7ef0cd90448b115ebbdf10772b3047ee2f1ca0c20cddb6fa5'
  from: 26154736
  to: 26154736
  has: 8ecd192f431d9cad7a4962f86cca1d3d98564313
  says: the signed request's event names the stored signer
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-829285a6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. The vault factory 0x829285a6''s signed request
    function (fe242097) has one ecrecover whose result must equal the stored signer in slot 2, with no ERC-1271
    path; the slot-0 admin, a live 1-of-1 Safe, can replace that signer (2a5f2f21) or approve requests that run
    unsigned (cf6076de, 14d7005c): PQ-17, INFORMATIONAL. The path is live at the block (initialized, not paused,
    signer enabled). The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at 0x16ad compares ecrecover's result with slot 2 and has no ERC-1271 branch; only 0x2a5f2f21 (admin-gated) writes slot 2; slot 1/2 read live; signed tx succeeded"
  claims: "c167c61507f1bfa062a3e54e2cb93db9e8f8df99152a89d2767b46499c10f485"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every guard read in bytecode and confirmed by storage (initialized, not paused, enabled signer in slot 2); the setter is admin-only and the admin Safe is live; an unsigned admin approval path runs the same act"
  claims: "c167c61507f1bfa062a3e54e2cb93db9e8f8df99152a89d2767b46499c10f485"
related: []
---

## What happens

This vault factory carries out a request signed by one stored signer; at the block it is initialized, not paused, and the signer is enabled. If that signer's account takes real code, signed requests stop; an EIP-7702 delegation keeps working, and the admin can still approve requests to run unsigned.

## Evidence

- [Bytecode](https://etherscan.io/address/0x829285a66709ec611f760c0bf829c46cf8d84ea8#code): a request's signature is recovered and compared with a stored signer that only the admin Safe can replace.
- [A signed request](https://etherscan.io/tx/0x4c06455055c750d7ddfaee004b259043824533ffb023f76851a728352bc39806) whose signature recovers to the stored signer.

## Reviewer notes

### Mechanism

Selector 0xfe242097 (a 20-word request) dispatches to 0x16ad. It requires initialized (slot 1 bit 160, else 0x1c72fad4), not paused (slot 1 bit 168), and an enabled, non-zero signer (slot 2: address plus an enabled flag at bit 160, else 0x6d26b8f1); it validates the request fields, checks a deadline against block.timestamp and a used-request mapping (slot 9), then recovers the signature with OpenZeppelin-style ECDSA (staticcall to the precompile with all gas) and compares the result with the address in slot 2; a mismatch reverts 0x2cbec506. On a match it marks the request used and calls the target with 0xd5298217, sharing the tail at 0x6d2 with the unsigned path. 0x2a5f2f21 (address,bool) requires initialized and msg.sender == slot 0 (admin) and writes slot 2; it has no pause check. Slot 0 is a Safe 1.4.1 with one owner and threshold 1; that owner sent a transaction through the Safe to this contract at block 26,276,832. Other path to the same act: cf6076de (admin only) stores an approval in mapping slot 8, and 14d7005c (initialized, not paused) runs an approved request with no signature and the same call tail.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the recovered address is compared with slot 2 directly, then the call reverts.
- Ruled out: a fixed gas amount: the precompile staticcall passes GAS (all remaining gas).
- Ruled out: a closed path: initialized is set, paused is clear and the signer is set and enabled in storage at the block, and a signed request succeeded at block 26,154,736.
- Ruled out: a signature another party already relies on: the signature is checked in the same call that carries out the request.
- Ruled out: a direct path for the signer itself: no function lets the signer address act without its signature; the unsigned path (cf6076de then 14d7005c) is the admin's.
- Ruled out: copies and proxies: the dossier lists no other address running this code and no proxy pointing here.

### Questions

- Who holds the request signer key 0x8ecd192f431d9cad7a4962f86cca1d3d98564313, and whose assets do the vaults it acts on hold?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
