---
id: contract-06a8379d-7702-own-key-only
format: 2
title: Account accepts only its own key; signatures stop if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation its signatures
  still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  code: bytecode
  code_url: https://etherscan.io/address/0x06a8379de0868b95de1491007c928ef038c30ef3#code
  copies: 22
  family: '0x9b627fdf13ad9c5f584f9ba050e19e251eb452360ab80987b8b045b435f5fc3b'
  admin: '0x06a8379de0868b95de1491007c928ef038c30ef3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  is: delegation
  target: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  says: the account holds an EIP-7702 delegation to the logic, which EIP-8151 still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cmp
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 6001600160a01b0316300361017257
  says: validateUserOp compares the recovered address with the account's own address and returns 1 (failure) when
    they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the user operation hash is signed as an Ethereum signed message
  for:
  - evidence-1
  - what
- id: ecall
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 82805260015afa
  says: the signature is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: epgate
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 337f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da0326001600160a01b031614
  says: execute and executeBatch compare the caller with the immutable EntryPoint v0.7
  for:
  - evidence-2
  - what
- id: ep
  call: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the account's logic trusts EntryPoint v0.7
  for:
  - what
- id: owner
  call: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  fn: owner()(address)
  is: '0x06a8379dE0868B95de1491007c928ef038C30EF3'
  says: owner() returns the account itself
  for:
  - evidence-2
- id: stranger
  call: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006a8379de0868b95de1491007c928ef038c30ef3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041902ab11c6cf33e4b014ed565648f0ce93a91ece29676412882e932b8c7d90ce8370ff4bc8c5cba706e3c524cff7c5cef6abac2d4202d0c7d669e34b940d3792b1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a user operation signed by another key is refused: validateUserOp returns 1'
  for:
  - action
  - evidence-1
  - what
- id: own
  call: '0x2e25b7eca7e46b369962bb7d3314a8fd57033a3e'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e25b7eca7e46b369962bb7d3314a8fd57033a3e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041902ab11c6cf33e4b014ed565648f0ce93a91ece29676412882e932b8c7d90ce8370ff4bc8c5cba706e3c524cff7c5cef6abac2d4202d0c7d669e34b940d3792b1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2e25b7eca7e46b369962bb7d3314a8fd57033a3e':
      code: '0xef01003e46b3b413c31dda037ca8a780883495aceac226'
  says: 'an account delegated to this logic accepts a user operation signed by its own key: validateUserOp returns
    0'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notep
  call: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006a8379de0868b95de1491007c928ef038c30ef3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041902ab11c6cf33e4b014ed565648f0ce93a91ece29676412882e932b8c7d90ce8370ff4bc8c5cba706e3c524cff7c5cef6abac2d4202d0c7d669e34b940d3792b1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not entrypoint
  says: validateUserOp refuses a caller other than the EntryPoint
  for:
  - what
- id: selfexec
  call: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  from: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  data: '0xb61d27f60000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not entrypoint
  says: execute refuses the account itself as caller
  for:
  - evidence-2
  - what
- id: selfbatch
  call: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  from: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  data: '0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not entrypoint
  says: executeBatch refuses the account itself as caller
  for:
  - evidence-2
  - what
- id: epexec
  call: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0xb61d27f60000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the EntryPoint can run execute on the account
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - notes
- id: nonce
  nonce: '0x06a8379de0868b95de1491007c928ef038c30ef3'
  is: 2
  says: the account has nonce 2
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06a8379de0868b95de1491007c928ef038c30ef3'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06a8379de0868b95de1491007c928ef038c30ef3'
  is: 0
  says: the account has no deposit at the EntryPoint
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-06a8379d, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-157, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 2) delegated to unverified ERC-4337 logic 0x3e46b3b4: validateUserOp
    accepts only a user operation whose signature recovers the account''s own address, with no stored key, no ERC-1271
    path and no transient-storage vouch; execute and executeBatch answer only EntryPoint v0.7. Re-rated LOW -> INFORMATIONAL
    as PQ-20, a migration notice: nothing breaks while the account stays a delegation, and its own key stops counting
    only if it takes this logic as real code. Fix: keep the delegation, or move to logic with another key first.
    ETH, priced tokens and EntryPoint deposit are 0 at the block; impact stays open with the author''s question
    on unpriced token holdings, so the card stays a candidate. No corrections to the author''s draft; the refuter
    agreed on every attempt.'
- who: "reader-157"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegation, EntryPoint gates, own-key and other-key validation results, and runtime comparison to ADDRESS support the migration notice."
  claims: "9e492116be2d84806ac92a557508b9d89418c624d56885e3731f30c376b718d8"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (17 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. The open question (an unpriced token held) stays open: a check showing one would make it funds-locked."
  claims: "1737776b6596244c494aab6bffcc0ac2df0b677fb4999591838363e714247bdb"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the account delegates to exactly 0x3e46b3b4; family is the hash of that delegation; 22 accounts by a separate code-diff count, at 26,438,999 and at 26,668,129"
  claims: "2345e5e49700ecbc60217c19c4ddfe11f780050340cb6ba02df129c001b0aa10"
related: []
---

## What happens

This account runs ERC-4337 account logic through an EIP-7702 delegation, which keeps working. The logic acts only for the EntryPoint, on a user operation signed by the account's own key. If the account took this logic as real code, its own key would recover nothing.

## Evidence

- [The logic](https://etherscan.io/address/0x3e46b3b413c31dda037ca8a780883495aceac226#code) approves a user operation only when ECDSA returns the account's own address; another key's signature fails.
- [execute and executeBatch](https://etherscan.io/address/0x3e46b3b413c31dda037ca8a780883495aceac226#code) accept calls only from the EntryPoint, not even from the account itself; owner() returns the account.
- [The account](https://etherscan.io/address/0x06a8379de0868b95de1491007c928ef038c30ef3) delegates to this logic, has nonce 2, and holds no ETH and no EntryPoint deposit.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x3e46b3b413c31dda037ca8a780883495aceac226 (1,824 bytes, unverified; its disassembly has no SLOAD, SSTORE or TSTORE). Its functions: validateUserOp (19822f7c, ERC-4337 v0.7 packed user operation), execute (b61d27f6), executeBatch (47e1da2a), owner() (returns ADDRESS) and entryPoint() (an immutable, EntryPoint v0.7 0x0000000071727de22e5e9d8baf0edac6f37da032); empty calldata is accepted, any other call reverts. validateUserOp requires the caller to be the EntryPoint (revert 'not entrypoint'), wraps userOpHash as an Ethereum signed message, recovers the user operation's signature with OpenZeppelin's ECDSA.recover (65 bytes, low s, a staticcall to the precompile with all remaining gas; a zero result reverts), returns 0 when the result equals ADDRESS and 1 otherwise, then pays any missing prefund to the caller. execute and executeBatch also require the caller to be the EntryPoint. So the only route through this logic is an EntryPoint user operation signed by the account's own key. If the account took this logic as real code, EIP-8151 would return no address for its key, ECDSA.recover would revert and no user operation would validate; the logic writes no transient storage, so the amended text's vouch does not apply.

### Checks

- Header facts: this address alone, at block 26,438,999. `copies` counts the accounts that delegate to exactly 0x3e46b3b4…c226: 22, at this block and at 26,668,129.
- Ruled out: an ERC-1271 path or a stored key: the logic has no isValidSignature selector, owner() returns the account itself, and a stranger's signature makes validateUserOp return 1.
- Ruled out: a direct call to execute or executeBatch: both revert 'not entrypoint', from the account itself too; only the EntryPoint runs them.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas to the precompile, so no gas amount is fixed in the code; the dossier lists no replay for this account.
- Ruled out: the old LOW rating: a change that needs the account to move to real code is a migration notice, INFORMATIONAL.
- Ruled out: funds kept for it at the EntryPoint: its deposit there is 0 at the block.

### Questions

- Does the account hold any ERC-20, ERC-721 or ERC-1155 token outside the priced list? Its ETH, priced tokens and EntryPoint deposit are 0 at the block; impact is funds-locked if it holds any and liveness if not, so impact is left empty until a token-transfer list answers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was not set): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: #4940: the count and family follow the owner's keying by delegate address (12-23); the account's own delegation was checked again.
- 2026-12-24: copies stay 22, every account on the delegate at block 26,438,999 (#3670).
