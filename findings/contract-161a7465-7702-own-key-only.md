---
id: contract-161a7465-7702-own-key-only
format: 2
title: Account's funds lock if it takes its smart-account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account moves to real code; as an EIP-7702 delegation its own signatures still
  count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  code: decompiled
  code_url: code/0xd6ba1ee2f298c1128f0a2311eb45aeda29a6fbaceee25c27f4adb7db1853a021.sol
  copies: 1
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds to an account with another key, before giving
  it real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  is: delegation
  target: '0x41be68d2d312046f1602143932818a9f25834e68'
  says: the account's code is an EIP-7702 delegation to 0x41be68d2
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  is: 6
  says: 'the account has nonce 6: an EOA that has sent transactions'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  is: '2512125189695951'
  says: the account holds 0.0025 ETH
  for:
  - evidence-3
  - what
- id: ep
  bytecode: '0x41be68d2d312046f1602143932818a9f25834e68'
  has: 7f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032161461011c57
  says: validateUserOp compares CALLER with EntryPoint v0.7 and reverts otherwise
  for:
  - evidence-2
  - what
- id: own
  bytecode: '0x41be68d2d312046f1602143932818a9f25834e68'
  has: 6104b6565b6001600160a01b0316146101bf575060015b
  says: the recovered address is compared with ADDRESS, and validation returns 1 (failed) when they differ
  for:
  - action
  - evidence-1
  - what
- id: ec
  bytecode: '0x41be68d2d312046f1602143932818a9f25834e68'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: ethmsg
  bytecode: '0x41be68d2d312046f1602143932818a9f25834e68'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the user operation hash is signed as an Ethereum signed message
  for:
  - evidence-1
- id: dispatch
  bytecode: '0x41be68d2d312046f1602143932818a9f25834e68'
  has: 8063b0d691fe14610087575f5ffd5b3661003d57005b5f5ffd
  says: after the third known selector the dispatcher reverts; empty calldata only receives ETH
  for:
  - evidence-2
  - what
- id: junk-op
  call: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000161a7465c143eabdf53f64f02d4f95f01301196c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by another key fails validation (returns 1) when the EntryPoint asks
  for:
  - evidence-1
  - what
- id: notep
  call: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  from: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000161a7465c143eabdf53f64f02d4f95f01301196c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts NotEntryPoint for any caller but the EntryPoint
  for:
  - evidence-2
- id: self-exec
  call: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  from: '0x161a7465c143eabdf53f64f02d4f95f01301196c'
  data: '0x34fcd5be00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd663742a'
  says: executeBatch reverts NotEntryPoint even when the account calls itself
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-161a7465, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegated to unverified ERC-4337 logic (0x41be…4e68) that runs calls only
    through EntryPoint v0.7 after a signature recovering to the account itself; nothing breaks while delegated,
    and with this logic as real code its 0.0025 ETH would lock: migration notice, INFORMATIONAL (PQ-20, funds-locked),
    down from the study''s LOW. Bytecode evidence plus calls, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show validateUserOp compares ecrecover result with ADDRESS, executeBatch is EntryPoint-only even for self-calls, and the account is a 7702 delegation holding 0.0025 ETH"
  claims: "fdaf11ffb1c0cb6b156e1c9184e34c63ebc09df96e0c066acefcbe43a2bee6a0"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic accepts a user operation only when ecrecover returns the account's own address. All 13 checks re-ran ok on the node at block 26,438,999."
  claims: "025404821c6c5826cea5a3ad09761de3d783910854ae261a490b47e9c3c536d1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "1b9de758712da5029d45ec69a0329fb0c68d748d2e258b0f94ccc2fda11575f2"
related: []
---

## What happens

This account runs unverified smart-account logic through an EIP-7702 delegation, which keeps working. It runs calls only for the EntryPoint, after a signature that recovers to the account itself. As real code its key would recover nothing and it could not send: its ETH would lock.

## Evidence

- [The logic](https://etherscan.io/address/0x41be68d2d312046f1602143932818a9f25834e68#code) accepts a user operation only when ecrecover returns the account's own address.
- [The account](https://etherscan.io/address/0x161a7465c143eabdf53f64f02d4f95f01301196c) runs calls only when the EntryPoint asks, even if the account itself calls.
- [The account](https://etherscan.io/address/0x161a7465c143eabdf53f64f02d4f95f01301196c) delegates to this logic, has nonce 6 and holds 0.0025 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 6) whose code is the EIP-7702 indicator to unverified 0x41be68d2d312046f1602143932818a9f25834e68 (2,064 bytes, no proxy, no storage use). Its dispatcher knows three selectors: validateUserOp 0x19822f7c, executeBatch 0x34fcd5be and the view entryPoint 0xb0d691fe; empty calldata is accepted (receive), anything else reverts. validateUserOp requires CALLER to be EntryPoint v0.7 (0x0000000071727De22E5E9d8BAf0edAc6f37da032, an immutable), returns 1 when userOp.sender is not ADDRESS, prefixes the userOpHash with the Ethereum signed message header, recovers the 65-byte signature with the ecrecover precompile (all gas forwarded) and returns 1 (validation failed) unless the result equals ADDRESS; then it pays missingAccountFunds to the EntryPoint. executeBatch also requires CALLER to be the EntryPoint and runs the calls. There is no stored key, no ERC-1271 path and no owner. As a delegation the account keeps recovering under EIP-8151, and as an EOA it can also send its own transactions. If it took this logic as real code, ecrecover would return nothing for it, so every user operation would fail validation, and EIP-3607 would stop it sending: its 0.0025 ETH would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: a direct path that runs calls without the EntryPoint: executeBatch reverts NotEntryPoint even when the account calls itself, and the dispatcher knows no other function that moves value.
- Ruled out: another signer through ERC-1271 or a stored key: the logic has no isValidSignature and reads no storage; the recovered address is compared with ADDRESS only.
- Ruled out: a fixed gas amount: the recovery's STATICCALL forwards GAS, so nothing breaks with nobody migrating; the dossier lists no replays and no calls in 90 days.
- Ruled out: the old rating LOW: a change that needs the account to move to real code first is a migration notice, INFORMATIONAL; the account holds ETH, so funds-locked.
- Ruled out: copy rows: the dossier counts 3 addresses running this code but names none; other delegated accounts are their own accounts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
