---
id: contract-69f1bca3-7702-own-key-only
format: 2
title: EIP-7702 account accepts only its own key; do not give it real code
status: confirmed
severity: INFORMATIONAL
justification: Its signed operations work while the account stays a delegation; with real code they would stop.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69f1bca3d5ccd774c0952390a5e8d2f63897f84b'
  code: bytecode
  code_url: https://etherscan.io/address/0x69f1bca3d5ccd774c0952390a5e8d2f63897f84b#code
  copies: 2
  family: '0xb1af28961083f32e8a82af1b3b6f8f69d606cb4598890d5cb7356d881427acf7'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the account as an EIP-7702 delegation, or move its funds to logic with another key, before giving it
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x69f1bca3d5ccd774c0952390a5e8d2f63897f84b'
  is: delegation
  target: '0xa036a5347270055a88f3bb5060a96f794855634c'
  says: the account holds an EIP-7702 delegation to this logic
  for:
  - action
  - justification
  - what
  - whose
- id: ec
  bytecode: '0xa036a5347270055a88f3bb5060a96f794855634c'
  has: 5b5f6001888888886040515f8152
  says: the logic prepares a staticcall to the ecrecover precompile (address 1)
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xa036a5347270055a88f3bb5060a96f794855634c'
  has: 14158061178357503073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614155b156117ba576040517f8baa579f
  says: after recovery, it reverts with 0x8baa579f unless no error occurred and the recovered address equals ADDRESS
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  bytecode: '0xa036a5347270055a88f3bb5060a96f794855634c'
  has: 148061165b57508173ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614155b15611692576040517f83906042
  says: a signed operation names an executor that must be zero or msg.sender, so a relayer can submit it
  for:
  - what
- id: no1271
  selector: '0xa036a5347270055a88f3bb5060a96f794855634c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - what
- id: tx1
  tx: '0xcb9840c7ac9bd7acb732b2c80c2c4644d0a108e6ed8fb1e193812d391dd42c76'
  to: '0x69f1bca3d5ccd774c0952390a5e8d2f63897f84b'
  ok: true
  says: a relayer's call of selector 0x4b58590f to this account succeeded
  for:
  - evidence-2
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x69f1bca3d5ccd774c0952390a5e8d2f63897f84b'
  is: '800000'
  says: the account holds 0.8 USDT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69f1bca3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x69f1bca3 is an account delegated by EIP-7702 to unverified logic 0xa036a534
    that reverts 0x8baa579f unless a signature recovers to the account itself, with no ERC-1271 and no unsigned
    self-call path; recovery forwards all gas. If the account takes this logic as real code its signed operations
    stop and its 0.8 USDT locks, so PQ-20, INFORMATIONAL, funds-locked; the delegation keeps working. The signed
    path is open and a relayer used it (tx 0xcb9840c7). Bytecode evidence only, so it stays a candidate. The refuter
    agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: 7702 delegation to 0xa036...634c; its code at 0x174b-0x17b9 reverts 0x8baa579f unless recovered == ADDRESS, no 1626ba7e; relayer tx 0xcb98... calls 0x4b58590f"
  claims: "c7f2668a261d05816a45d7fb6055f99a8f429f684981cff94b4c5320f28bde88"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's bytecode reverts unless the recovered address is the account's own address. All 7 checks re-ran ok on the node at block 26,438,999."
  claims: "1094db42c5c86db13ec9f948b2c5a0e5bbcdd1a95cb789251a08a06271f7f458"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "40bb8a9e51a9899924d034d5a615b1e65b9a277ff9084bc94d547bcd498e8942"
related: []
---

## What happens

This account is an EIP-7702 delegation to logic that runs operations a relayer submits with a signature. It accepts the signature only when the recovered address is the account itself, and has no ERC-1271 path. With real code, its signatures would stop counting.

## Evidence

- [The delegate's bytecode](https://etherscan.io/address/0xa036a5347270055a88f3bb5060a96f794855634c#code) reverts unless the recovered address is the account's own address.
- [A relayed operation](https://etherscan.io/tx/0xcb9840c7ac9bd7acb732b2c80c2c4644d0a108e6ed8fb1e193812d391dd42c76) shows the account in use through this signed path.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0xa036...634c, unverified. The delegate's signed entry points (selector 0x4b58590f among them) check that an executor field is zero or msg.sender (error 0x83906042 at 0x1624), then recover the signature with an OpenZeppelin-style tryRecover (ecrecover staticcall to precompile 1 at 0x18b4-0x18e8, all gas forwarded) and revert with 0x8baa579f unless there is no recovery error and the recovered address equals ADDRESS (0x174b-0x17b9). There is no stored key and no isValidSignature selector. At the block the account holds about 0.8 USDT and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: an ERC-1271 path for an account with code: selector 0x1626ba7e is absent from the delegate.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS, so nothing here breaks under the change by itself.
- Ruled out: a stored or replaceable key: the recovered address is compared with ADDRESS only; no storage slot holds a signer.
- Ruled out: a direct call without a signature: no branch that skips the recovery for msg.sender == address(this) was found in the disassembly, but not every entry point was traced in full.
- Ruled out: other copies: the row counts 4 addresses running this code; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 4 -> 2, every account on the delegate at block 26,438,999 (#3670).
