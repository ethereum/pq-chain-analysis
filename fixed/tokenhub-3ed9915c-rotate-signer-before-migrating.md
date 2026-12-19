---
id: tokenhub-3ed9915c-rotate-signer-before-migrating
format: 2
title: TokenHub's signed token moves stop if the admin's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the admin key's account takes real code; the owner can set a new admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8'
  name: TokenHub
  code: bytecode
  code_url: https://etherscan.io/address/0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8#code
  proxy_of: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  copies: 3
  family: 91b5a9b0702aeb06c7c17e265c075b11
  upgradeable: 'yes'
  admin: '0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Replace the stored admin with setAdmin before its account takes real code.
evidence_level: bytecode
checks:
- id: recover-cmp
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 60fc549091506001600160a01b038083169116146114ad57
  says: the shared check loads storage slot 252 and compares it (EQ) with the recovered address; only a match jumps
    on
  for:
  - evidence-1
  - justification
  - what
- id: revert-msg
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 546f6b656e4875623a20696e76616c6964207369676e6174757265
  says: 'the mismatch branch reverts with ''TokenHub: invalid signature'''
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0831115611958
  says: the code has the standard ECDSA recovery's s-value bound check, so the signature is recovered with ecrecover
  for:
  - evidence-1
- id: nonce-msg
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 546f6b656e4875623a20696e76616c6964206e6f6e6365
  says: 'the code reverts with ''TokenHub: invalid nonce'', so a used nonce is rejected'
  for:
  - what
- id: nonce-store
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 60fe60205260409020805460ff19166001179055
  says: after the check, the nonce is marked used in the mapping at slot 254
  for:
  - what
- id: deposit-flow
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 6323b872dd33
  says: 'two calls transferFrom with the caller as the source: the signed call 0xd36364ad and the unsigned deposit
    0xecabdc35'
  for:
  - what
  - whose
- id: payout-flow
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 63a9059cbb33
  says: 'two calls transfer to the caller: the signed calls 0xe895d5b3 and 0xed6d54ad'
  for:
  - what
  - whose
- id: setter-sel
  selector: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  fn: setAdmin(address)
  says: the code has setAdmin(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 6033546001600160a01b0316331461065a57
  says: setAdmin's guard requires the caller to equal the address in storage slot 51 (owner())
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-store
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 60fc80546001600160a01b0319166001600160a01b038316908117909155
  says: after the owner check, setAdmin writes its argument into slot 252
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 ask for a signer with code
  for:
  - notes
- id: name-str
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 546f6b656e4875623a
  says: the code's own revert strings name the contract TokenHub
  for:
  - name
- id: admin-call
  call: '0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8'
  fn: admin()(address)
  is: '0x11187fbf707f176a45796302b263fa2812017707'
  says: the stored admin (the key the signed calls trust) at the block
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8'
  slot: '0xfc'
  is: '0x11187fbf707f176a45796302b263fa2812017707'
  says: slot 252, the one the recovery is compared with, holds that admin address
  for:
  - what
- id: admin-eoa
  code: '0x11187fbf707f176a45796302b263fa2812017707'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x11187fbf707f176a45796302b263fa2812017707'
  is: 0
  says: the admin key has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: owner
  call: '0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8'
  fn: owner()(address)
  is: '0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be'
  is: 45
  says: the owner key has sent transactions, so it can act
  for:
  - action
  - justification
  - what
- id: paused-call
  call: '0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8'
  is: '0'
  says: the contract's ETH balance at the block
  for:
  - notes
- id: gasfwd
  bytecode: '0xc781e0259024bb4a05acad30a7753037c3ece8a9'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery's static call targets precompile 1 (ecrecover) and forwards all gas (GAS immediately before
    the call)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3ed9915c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenHub proxy over an unverified implementation: its three signed calls recover with ecrecover
    (all gas) and revert ''TokenHub: invalid signature'' unless the recovered address equals the admin stored in
    slot 252 (a key account with no code that has never transacted, presumed live), while the unsigned deposit and
    the owner paths are unaffected; the owner (a live EOA) re-keys with setAdmin. INFORMATIONAL PQ-17 notice, not
    LOW: if that admin account takes real code, the three signed calls die until the key moves. Bytecode evidence
    with named-selector windows keeps it a candidate; no project could be verified (name from the code''s own revert
    strings). Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the three signed selectors share one recovery compared with the slot-252 admin, the nonce is checked then marked, the plain deposit needs no signature, and the owner-gated setAdmin writes that slot"
  claims: "40d64430a17518f737850a5d205669f1c98aa0f5f6b4faa1079f1c6f3d5f8c04"
related: []
---

## What happens

TokenHub's signed calls revert unless the signature they recover is one stored admin address. They move tokens both ways with a caller, with an unused nonce; a plain deposit needs none. If the admin's account takes real code, recovery stops and the signed calls fail until the owner sets a new one.

## Evidence

- [Bytecode](https://etherscan.io/address/0xc781e0259024bb4a05acad30a7753037c3ece8a9#code): signed calls revert "TokenHub: invalid signature" unless the recovered address equals slot 252.
- [admin()](https://etherscan.io/address/0x3ed9915c42b8026483e81a0621a3d07bb4c2ffe8#readContract) is an account without code that never sent a transaction; the owner can replace it with setAdmin.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode of the implementation 0xc781e0259024bb4a05acad30a7753037c3ece8a9 behind this ERC1967 proxy. Three functions (selectors 0xd36364ad, 0xe895d5b3, 0xed6d54ad; names unknown) share one signature check: after a Pausable guard (slot 101 byte 0, false at the block) and a per-token flag (slot 253 mapping; the owner's createPool sets it), each hashes its action and parameters over the eth-signed-message prefix (0xe895d5b3's message names removeLiquidityFromPool; 0xed6d54ad's includes the stored chainId at slot 251 and an action starting executeSw), calls the ecrecover precompile with all gas (the code has OpenZeppelin's ECDSA s-bound check), and requires the recovered address to equal storage slot 252, else reverts 'TokenHub: invalid signature'. The nonce mapping at slot 254 must be unset ('TokenHub: invalid nonce'). 0xd36364ad pulls the caller's tokens in with transferFrom(caller, this, amount); 0xe895d5b3 and 0xed6d54ad transfer tokens to the caller. A plain deposit (0xecabdc35) pulls tokens in unsigned. setAdmin(address) (0x704b6c02) requires the caller to equal slot 51 (owner()), writes its argument into slot 252 and emits AdminUpdated; admin() (0xf851a440) reads slot 252. At the block: paused() false; admin 0x11187fbf707f176a45796302b263fa2812017707, an account without code with nonce 0 (never sent a transaction, so presumed live); owner 0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be, without code, nonce 45. No ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the isValidSignature(bytes32,bytes) selector is absent, and the recovered address is compared raw with slot 252.
- Ruled out: a fixed gas amount: the recovery's static call forwards all gas (GAS before STATICCALL, right after the ECDSA s-bound check), so the higher recovery price does not break it.
- Ruled out: breaks by itself: nothing fails until the admin account takes real code; the recovery gets all gas, and an EIP-7702 delegation still recovers.
- Ruled out: path closed: paused() is false at the block, the admin is set, and the owner (a live account, nonce 45) can restart or re-key with setAdmin, createPool and unPausePool, so it is dormant, not closed.
- Ruled out: a direct path without the admin's signature: the unsigned deposit (0xecabdc35) moves tokens in, and the owner's removeTokens and withdrawNative move them out; the signed calls are the caller's signed actions, not the only exit.
- Ruled out: the row names 2 more addresses running this code; nothing about them is claimed here.
- Ruled out: the address is the initialized proxy itself (owner and admin set, paused false), not unused implementation code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
