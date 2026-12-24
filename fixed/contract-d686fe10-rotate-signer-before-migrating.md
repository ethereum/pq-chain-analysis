---
id: contract-d686fe10-rotate-signer-before-migrating
format: 2
title: Smart account owner must hand over ownership before taking real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  code: bytecode
  code_url: https://etherscan.io/address/0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to another ECDSA key with transferOwnership, sent as a signed operation, before the owner's
  account takes real code.
evidence_level: executed
checks:
- id: owner
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  fn: owner()(address)
  is: '0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5'
  says: the account's owner at the block
  for:
  - notes
- id: owner-slot
  storage: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  slot: '0x5'
  is: '0x0000000000000000000000006a6d4c13780405b8ed4995b9b928241e0c34f3d5'
  says: the owner is kept in storage slot 5, the slot the signature check reads
  for:
  - evidence-1
  - what
- id: owner-eoa
  code: '0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5'
  is: empty
  says: the owner account holds no code at the block, so its key still signs
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5'
  min: 13
  says: the owner key has sent transactions, so it is live
  for:
  - notes
- id: entrypoint
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  data: '0x94430fa5'
  is: '0x0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032'
  says: the account names the ERC-4337 EntryPoint v0.7 it trusts
  for:
  - what
- id: sig-match
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d686fe10aeb2bccc52ce1e02d4ca4822e9910e1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  override:
    '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with slot 5 set to a test key, validateUserOp from the EntryPoint accepts that key's signature (returns
    0)
  for:
  - action
  - evidence-1
  - what
- id: sig-other
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d686fe10aeb2bccc52ce1e02d4ca4822e9910e1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same signature with the real owner in slot 5 returns 1 (failure): the recovered address must equal
    the stored owner'
  for:
  - evidence-1
  - justification
  - what
- id: vu-guard
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d686fe10aeb2bccc52ce1e02d4ca4822e9910e1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'account: not EntryPoint'
  says: validateUserOp answers only the EntryPoint
  for:
  - what
- id: rotate-ep
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  reverts: false
  says: transferOwnership passes when the EntryPoint calls it, which it does after validateUserOp accepts the owner's
    signature
  data: '0xf2fde38b00000000000000000000000000000000000000000000000000000000000000aa'
  for:
  - action
  - evidence-2
  - justification
- id: rotate-owner
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  fn: transferOwnership(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5'
  reverts_with: not owner
  says: the owner calling transferOwnership directly is refused
  for:
  - action
  - evidence-2
  - what
- id: withdraw-owner
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  data: '0x3ccfd60b'
  from: '0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5'
  reverts_with: not owner
  says: the owner calling withdraw directly is refused
  for:
  - evidence-2
  - what
- id: withdraw-ep
  call: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  data: '0x3ccfd60b'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  reverts: false
  says: withdraw passes when the EntryPoint calls it
  for:
  - evidence-2
  - what
- id: recover-gas
  bytecode: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  has: 60015afa
  says: the recovery is a STATICCALL to precompile 1 that forwards all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: no-1271
  selector: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account has no ERC-1271 isValidSignature function
  for:
  - what
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  - 0
  is: 1
  says: the EntryPoint has run one operation for this account
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  bytecode: '0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b'
  has: '71727de22e5e9d8baf0edac6f37da032'
  says: "the code names EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d686fe10, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-4337 smart account: user operations pass only when the signature recovers to the
    owner in slot 5 (read from bytecode and calls); transferOwnership through the EntryPoint replaces it. PQ-17
    migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the owner''s account takes real code, and
    the owner (live, 13 transactions) can transfer ownership first. Candidate: bytecode evidence, and two open questions
    (whether the relayer functions can move funds, which team runs it). The old note''s setRelayer as signer setter
    was wrong; the author corrected it. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Probes settle it: validateUserOp is EntryPoint-only and matches the slot-5 owner; owner/self calls to transferOwnership and withdraw revert; the bytecode has one STATICCALL, to precompile 1"
  claims: "1a30602d8c2d100e07edc8ec8c1cecd4a642f53655ef61dd99b8190c16e9622e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the owner functions it gates take only the EntryPoint."
  claims: "55517bff75dafbb0725ef72e40c9e86640a2e7ad484bd024361828c1e4461df8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "d5a26981f25027c2a27e2f5727764bf97a6d885f473933d6ba2490a04987be76"
related: []
---

## What happens

This ERC-4337 account runs owner functions such as withdraw only for the EntryPoint, after ECDSA recovers the stored owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7, so its wallet runs first and vouches; it can't call them directly.

## Evidence

- [The account](https://etherscan.io/address/0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b#code) accepts an operation only when its signature recovers to the owner kept in storage; other keys are refused.
- [The account](https://etherscan.io/address/0xd686fe10aeb2bccc52ce1e02d4ca4822e9910e1b#code) refuses transferOwnership and withdraw called directly by the owner, and accepts them from the EntryPoint.

## Reviewer notes

### Mechanism

The code is unverified; this reading rests on the bytecode and on simulated calls at the block. validateUserOp (selector 0x19822f7c) answers only the EntryPoint v0.7 at 0x0000000071727De22E5E9d8BAf0edAc6f37da032. It hashes the operation hash with the Ethereum signed-message prefix, recovers the 65-byte signature through precompile 1 with all remaining gas, and returns 0 when the recovered address equals the owner in slot 5, else 1 (signature failure). This is the only call to precompile 1 in the code. Probes: with slot 5 set to a test key, that key's signature validates; with the real owner the same signature fails. transferOwnership and withdraw revert 'not owner' for the owner itself and for the account, and pass for the EntryPoint, so every owner act goes through a signed operation. The owner is a key with no code and nonce 13. Under EIP-8151 a recovery of an account with real code returns nothing, so once the owner's account takes real code no operation validates and the owner functions cannot be reached; an EIP-7702 delegation still recovers. Before migrating, the owner can send a signed operation that calls transferOwnership to another ECDSA key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old note's claim that setRelayer replaces the signer: the signature check compares with the owner in slot 5 (probes sig-match and sig-other), not with the relayer list.
- Ruled out: An ERC-1271 path for an owner with code: the bytecode has neither the 0x1626ba7e nor the legacy 0x20c13b0b selector, and validateUserOp has a single ECDSA recovery.
- Ruled out: A direct path for the owner: transferOwnership and withdraw refuse the owner's own call ('not owner').
- Ruled out: A fixed-gas recovery: the call to precompile 1 forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: A re-checked signature: each operation's signature is checked once, in the EntryPoint's validation of that operation.
- Ruled out: Copies: the dossier lists no other address running this code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Whether any function besides the EntryPoint-gated ones (the relayer-gated functions 0x03d994b8 and 0x7031ac7c, 0xc3a2ed42) moves this account's ETH or tokens was not read, so the card does not say the funds would be locked.
- Which team or person runs this account is not known from verified source or the chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
