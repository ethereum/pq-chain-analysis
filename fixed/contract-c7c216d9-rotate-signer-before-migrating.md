---
id: contract-c7c216d9-rotate-signer-before-migrating
format: 2
title: This contract's signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  code: bytecode
  code_url: https://etherscan.io/address/0xc7c216d955ead4214866179f20b32d9f7a588525#code
  copies: 22
  family: 1fd4b291259afc10d7fbbc19553822cb
  upgradeable: 'no'
  admin: '0x606c75d04b7dadbe4316741ff05fb3f9aafe2322'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  has: 6020600160805f60015afa5191503d613b0257638baa579f
  says: the signature is recovered with the ECDSA precompile, all gas forwarded, and the call reverts when the precompile
    returns nothing
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  has: 613acc565b6001600160a01b03166134b4610b14565b6001600160a01b03161461252c57604051638baa579f
  says: the recovered address must equal the address read from the signer slot, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer-load
  bytecode: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  has: 5f610b1d61208e565b546001600160a01b0316
  says: the signer address is read from storage through the slot helper
  for:
  - evidence-1
  - what
- id: signer-slot
  bytecode: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  has: 7fe324de090914c0e33bf1b52a97e1a5645f72eca28ce8b824551b86f4fd31c4009056
  says: the slot helper returns the namespaced slot that holds the signer
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  slot: '0xe324de090914c0e33bf1b52a97e1a5645f72eca28ce8b824551b86f4fd31c400'
  is: '0x039a8df29012d218396695830fe2875ee8a09647'
  says: the stored signer is 0x039a…9647
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x039a8df29012d218396695830fe2875ee8a09647'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - evidence-1
- id: setsigner-bytes
  bytecode: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  has: 5f611190610b14565b90508161119b61208e565b80546001600160a01b0319166001600160a01b03928316179055
  says: setSigner reads the old signer and writes the new address into the signer slot
  for:
  - action
  - evidence-2
- id: setsigner-owner
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x606c75d04b7dadbe4316741ff05fb3f9aafe2322'
  is: []
  says: setSigner called by the owner goes through at the block
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-other
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x82b42900'
  says: setSigner from any other caller reverts Unauthorized
  for:
  - evidence-2
- id: owner
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  fn: owner()(address)
  is: '0x606c75d04b7dadbe4316741ff05fb3f9aafe2322'
  says: the owner
  for:
  - evidence-2
- id: owner-code
  code: '0x606c75d04b7dadbe4316741ff05fb3f9aafe2322'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: pay
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  fn: paymentAssetAddress()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the payment asset is USDC
  for:
  - what
- id: phase
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  data: '0x0a88e8f0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract's phase is 0, before the deposit phase
  for:
  - what
- id: closed
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  data: '0x69ea07de0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000041abababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x433528b6'
  says: the signed deposit call reverts on the phase check, before the signature check (0x8baa579f)
  for:
  - evidence-3
  - what
- id: open
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  data: '0xa24b7c1e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x606c75d04b7dadbe4316741ff05fb3f9aafe2322'
  is: 0x
  says: the owner can move the phase to 1 at the block
  for:
  - what
- id: invested
  call: '0xc7c216d955ead4214866179f20b32d9f7a588525'
  fn: totalInvested()(uint256)
  is: 0
  says: nothing has been invested
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc7c216d955ead4214866179f20b32d9f7a588525'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7c216d955ead4214866179f20b32d9f7a588525'
  is: 0
  says: the contract holds no USDC
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7c216d9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified USDC investment contract (read from the bytecode and a decompilation): its signed
    calls go through only if the signature recovers its stored signer 0x039a...9647 (an account with no code); no
    ERC-1271 path, and the owner, an account with no code, can replace it with setSigner. A signer that takes real
    code makes those calls revert until then: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL,
    impact liveness. It has not opened its deposit phase and holds nothing; the owner can open it. Its copy in use,
    0xae7e5e25 (open, USDC invested, the same signer, its own owner), gets a row added from this one. A candidate:
    unverified code. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovered sig must equal stored signer slot (bytecode+storage confirmed, signer has no code); setSigner is owner-only and owner can still call it"
  claims: "287ef12bce96d93b4d851f94b0787c9495abcf2fc9e25b86414d1721613a0e2a"
related: []
---

## What happens

Set to take USDC, this contract accepts signed calls only if the signature recovers to its stored signer. If that signer's account takes real code, its signatures stop recovering and those calls revert; an EIP-7702 delegation still works. It is not open yet and holds nothing; the owner can open it.

## Evidence

- [Its bytecode](https://etherscan.io/address/0xc7c216d955ead4214866179f20b32d9f7a588525#code) recovers each signature with ECDSA and reverts unless it equals the stored signer, an account with no code.
- [setSigner](https://etherscan.io/address/0xc7c216d955ead4214866179f20b32d9f7a588525#code) lets the owner, an account with no code, replace the signer; other callers are refused.
- [A signed call](https://etherscan.io/address/0xc7c216d955ead4214866179f20b32d9f7a588525#code) reverts at this block before its signature is checked; nothing is invested and it holds no ETH or USDC.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. Three internal call sites reach one verify routine (0x3497): it calls an ECDSA recover (0x3acc) that staticcalls the precompile with all gas and reverts InvalidSignature (0x8baa579f) when nothing is returned, then compares the result with the address stored at the namespaced slot 0xe324…c400 (read by 0x0b14, the signer() getter) and reverts 0x8baa579f on mismatch. setSigner (0x6c19e783) is owner-only (Solady Ownable, error 0x82b42900), refuses the zero address and writes the new address into that slot. The signed external functions take a bytes signature and require the named user to be msg.sender; the deposit one (0x69ea07de) requires phase 1, the claim/redeem ones require a later status. At the block the phase (0x0a88e8f0) is 0, totalInvested is 0 and the owner can move the phase to 1 (0xa24b7c1e).

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the bytecode and the recovered address is compared directly with the stored signer.
- Ruled out: a fixed gas amount: the recover staticcall forwards all gas (GAS STATICCALL), so the new price breaks nothing by itself.
- Ruled out: a replay: the family's replay (0x7e532a9f…, an EntryPoint bundle) runs on the copy 0xae7e5e2557ce0f863e82a01a31660aa306054d40, not on this address; it succeeds under EIP-8151 alone and loses its effect only with code at the same signer 0x039a…9647.
- Ruled out: the path closed for good: the owner is an account with no code and nonce 75, and an eth_call from it to the phase setter (0xa24b7c1e, phase 1) does not revert.
- Ruled out: a local run of the code with the deposit phase opened: the three signed functions (0x6017f0c2, 0x69ea07de, 0xb0c0cc40) reach the recovery and revert 0x8baa579f with a signature from another key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
