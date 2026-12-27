---
id: contract-7a956fd3-rotate-signer-before-migrating
format: 2
title: Paymaster's verifying signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifying signer's account takes real code; the live owner can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  code: decompiled
  code_url: code/0x908080d0b1644083a6b21b849104456741741b123c9f2ae7e6bb553d8ee4770f.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xf6e22abb52013aab032c496e5edd313d1b533323'
value:
  usd: 1040
  whose: operator
  basis: held
activity:
  txs_90d: 48018
impact: liveness
action: Set a new verifying signer with changeVerifyingSigner from the owner before the current signer's account
  takes real code.
evidence_level: executed
checks:
- id: rec-call
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 82805260015afa156113ac57
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: rec-zero
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 5f5173ffffffffffffffffffffffffffffffffffffffff811615611eca57
  says: a zero recovered address is treated as an error
  for:
  - what
- id: cmp-signer
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 5b809473ffffffffffffffffffffffffffffffffffffffff8060025416911603611b2a57
  says: the recovered address is compared with the signer in slot 2; a mismatch jumps to 0x1b2a
  for:
  - evidence-1
  - justification
  - what
- id: sig-fail
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 5b93509079ffffffffffff00000000000000000000000000000000000000007fffffffffffff000000000000000000000000000000000000000000000000000060019360d01b169160a01b1617179056
  says: 0x1b2a returns validation data with the signature-failure bit set
  for:
  - evidence-1
  - justification
  - what
- id: ep-only
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 53656e646572206e6f7420456e747279506f696e74
  says: validation reverts 'Sender not EntryPoint' for other callers
  for:
  - what
- id: no-1271
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: signer
  storage: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  slot: '0x2'
  is: '0x000000000000000000000000d14929833f115b7b7ed0dc437159459e65c3f00c'
  says: slot 2 holds the verifying signer 0xd1492983…f00c
  for:
  - evidence-2
  - what
- id: signer-call
  call: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  fn: verifyingSigner()(address)
  args: []
  is: '0xd14929833f115b7b7ed0dc437159459e65c3f00c'
  says: the getter returns the same signer
  for:
  - notes
- id: code-signer
  code: '0xd14929833f115b7b7ed0dc437159459e65c3f00c'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: owner
  call: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  fn: owner()(address)
  args: []
  is: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  says: the owner is 0xf6e22abb…3323
  for:
  - action
  - justification
- id: code-owner
  code: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: nonce-owner
  nonce: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: 34
  says: the owner has nonce 34, a live key
  for:
  - justification
- id: set-owner
  call: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  data: '0xa0ad70d30000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: 0x
  says: the owner can set a new verifying signer
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  data: '0xa0ad70d30000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: another address cannot
  for:
  - action
- id: ep-v08
  call: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  data: '0x2f29c9620000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: EntryPoint v0.8 is listed
  for:
  - notes
- id: ep-deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  is: '79210687518322373'
  says: the paymaster has 0.079 ETH deposited at the EntryPoint
  for:
  - notes
- id: tx-op
  tx: '0x6cfbd08b8e3f7fb67d585838fc4cc1fa04d4fd92f3da384cdeb88aceafb06dae'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a real bundle with one operation sponsored by this paymaster succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0x6cfbd08b8e3f7fb67d585838fc4cc1fa04d4fd92f3da384cdeb88aceafb06dae'
  run: today
  ok: true
  says: the bundle succeeds as sent
  for:
  - evidence-2
- id: replay-code
  replay: '0x6cfbd08b8e3f7fb67d585838fc4cc1fa04d4fd92f3da384cdeb88aceafb06dae'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer under EIP-8151 it reverts
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x6cfbd08b8e3f7fb67d585838fc4cc1fa04d4fd92f3da384cdeb88aceafb06dae'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer it succeeds
  for:
  - evidence-2
  - what
- id: r-postop-delta
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: 5b5060408101358203918211611d5357
  says: postOp subtracts the validation-time token balance from the current one and panics if the balance fell
  for:
  - whose
- id: r-fee-logs
  logs: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  topic: '0x8eac73c060a009dc041f45bb6ceb6bab7c79a4e3659e2d74bce1bbfbdcf0f554'
  from: 26437000
  to: 26438999
  count: 110
  says: '110 postOp payment records in the last 2,000 blocks: the path is in use and users pay tokens'
  for:
  - whose
- id: r-sweep-owner
  call: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000f6e22abb52013aab032c496e5edd313d1b533323000000000000000000000000000000000000000000000000000000002b7b60b500000000000000000000000000000000000000000000000000000000'
  from: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: 0x
  says: the owner's execute batch transfers the whole USDT balance to itself, with no signature
  for:
  - whose
- id: r-sweep-other
  call: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000f6e22abb52013aab032c496e5edd313d1b533323000000000000000000000000000000000000000000000000000000002b7b60b500000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: anyone else is refused
  for:
  - whose
- id: validate-sel
  bytecode: '0x7a956fd329d0c616f2d1dde98bb35694f397df46'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x7a956fd329d0c616f2d1dde98bb35694f397df46"
  data: "0xa0ad70d3000000000000000000000000abababababababababababababababababababab"
  from: "0xf6e22abb52013aab032c496e5edd313d1b533323"
  is: "0x"
  says: the owner replaces the signer by a direct call (changeVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x7a956fd329d0c616f2d1dde98bb35694f397df46"
  data: "0xa0ad70d3000000000000000000000000abababababababababababababababababababab"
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7a956fd3, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: set whose to operator instead of ''not established''. The paymaster''s 729.5 USDT (and
    its other priced token) are gas fees users paid: postOp requires the token balance not to fall and logs the
    amount received. Only the owner''s execute batch 0x3f707e6b moves them (the owner can transfer the full USDT
    balance; others revert 0x118cdaa7), and the EntryPoint deposit is withdrawn only by the owner. Back it with
    a sweep call from the owner, a refused call from a plain address, and the postOp byte (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified VerifyingPaymaster (EntryPoint v0.8): sponsored operations need the stored signer
    0xd149...f00c (OZ tryRecover, no ERC-1271); users pay token fees in postOp (110 in the last 2,000 blocks); no
    one can get sponsorship without the signature, so not the automation ruling; the live owner can changeVerifyingSigner.
    Collected fees are the operator''s (owner sweep plus postOp fee accounting). LOW -> INFORMATIONAL PQ-17, liveness.
    Refuter objected only to whose; the reader set operator with its checks and resubmitted ACCEPTED.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored verifying signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "4d2f2fc9d6248124d5e5c2a32707db05bee9b234f5770b3e0b3a16a27905e64a"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp compares the recovered address with stored signer slot 2; replays show real code fails and a delegation passes; no-vouch holds since check runs in bundler validation"
  claims: "a1f441865dc9566373e372c8571a3e9ee0a172a2fd9cb4097bf513436dc4c142"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "7e7a2fa460bb7721006ecf2e6a31f5d228a812f5836d7fd3bad4a11022f02093"
related: []
---

## What happens

This ERC-4337 paymaster sponsors an operation only when its ECDSA signature recovers to the verifying signer the owner stores. If that signer's account takes real code, sponsored operations fail until the owner sets another signer; no vouch can be set in the bundler's validation.

## Evidence

- [The runtime code](https://etherscan.io/address/0x7a956fd329d0c616f2d1dde98bb35694f397df46#code) compares the recovered address with the stored signer and flags a mismatch as a failed signature.
- [A sponsored operation](https://etherscan.io/tx/0x6cfbd08b8e3f7fb67d585838fc4cc1fa04d4fd92f3da384cdeb88aceafb06dae) reverts when replayed with real code at signer 0xd1492983…f00c and succeeds with a delegation.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. validatePaymasterUserOp (0x52b7512c) requires the caller to be a listed EntryPoint ('Sender not EntryPoint'), hashes the operation, and recovers the paymaster signature by a STATICCALL to address 1 with no fixed gas amount (pc 0x1e9a; a zero result is an error, OpenZeppelin tryRecover shape). At pc 0x1a23 the recovered address is compared with slot 2, the verifying signer (getter 0x23d9ac9b); a mismatch jumps to pc 0x1b2a, which returns validation data with the failure bit 1, so the EntryPoint rejects the operation and handleOps reverts. On a match, tx.origin must be in the bundler list (mapping slot 4) or it reverts 'VerifyingPaymaster: bundler verify failure'. changeVerifyingSigner (0xa0ad70d3) is owner-only (OwnableUnauthorizedAccount 0x118cdaa7). The owner 0xf6e22abb…3323 has no code and nonce 34. EntryPoints 0x4337084d…f108 (v0.8) and 0x00000000…a032 (v0.7) are both listed. All 8,395 recoveries in the two-week window returned 0xd1492983…f00c, the stored signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route: the code holds neither 0x1626ba7e nor 0x20c13b0b; the recovered address is compared with slot 2 directly.
- Ruled out: The replay belonging to another step: 0x6cfbd08b…6dae bundles one operation from an EIP-7702 account; the signer 0xd1492983…f00c is not in the calldata and only this paymaster recovers it.
- Ruled out: A dead owner: the owner has no code and nonce 34; changeVerifyingSigner succeeds from it and reverts from another address.
- Ruled out: A sender-gas-limits fault folded in: the replays under EIP-8151 alone succeed; any gas row for the EntryPoint's bundlers is not this card.
- Ruled out: A lock: operations can still be sent without this paymaster, paying their own gas; only the sponsorship stops.
- Ruled out: Whose money: the paymaster holds USDT and has 0.079 ETH deposited at the v0.8 EntryPoint; only the owner moves them, which shows control, not ownership, so whose is left empty.
- Ruled out: The old LOW rating: the signer holder must move its own account to real code first, so this is a migration notice.
- Covered: the owner 0xf6e2…3323 replaces the signer by changeVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-26: value recounted with the prices of #5500.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
