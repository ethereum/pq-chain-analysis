---
id: contract-1284dda5-wallets-fixed-signers
format: 2
title: Clone wallet locks its tokens if its fixed owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; no function replaces the owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  code: bytecode
  code_url: https://etherscan.io/address/0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b#code
  proxy_of: '0x3ac2b7bd7183205254c10dbf8d3cb44376d98c0b'
  copies: 4
  family: 09c9b63bd92ca37206486057b55f73a9
  upgradeable: 'no'
  admin: '0x72efe46c422f04cd7bfd0bc85a7439f0c41e20e0'
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the wallet's USDT out with an owner-signed executeOp before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: clone
  code: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  is: contract
  bytes: 45
  says: the address runs 45 bytes of code, a minimal clone
  for:
  - notes
- id: cloneof
  bytecode: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  has: 3ac2b7bd7183205254c10dbf8d3cb44376d98c0b
  says: the clone delegates to the wallet code at 0x3ac2b7bd
  for:
  - notes
- id: owner
  call: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  fn: owner()(address)
  is: '0x72efe46c422f04cd7bfd0bc85a7439f0c41e20e0'
  says: the stored owner key
  for:
  - what
  - whose
- id: ownercode
  code: '0x72efe46c422f04cd7bfd0bc85a7439f0c41e20e0'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x72efe46c422f04cd7bfd0bc85a7439f0c41e20e0'
  is: 0
  says: the owner is a key that has never sent a transaction itself
  for:
  - what
  - whose
- id: nonce
  call: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  fn: getNonce()(uint256)
  is: '1'
  says: one operation has been executed
  for:
  - evidence-2
- id: pass
  call: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  data: '0x3d68aa26000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ebc42f9520880f1c0bb4a201d33493b3a5fcb468ec56f74500eea6495ef0f7d063c0cdbef097ba4edeb082f9c7285acff75764c7136306dbcb10fcf7a8c059851c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: with a test key set as owner, executeOp accepts that key's ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fail
  call: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  data: '0x3d68aa26000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041643bc901db7d6db621b54cff3bda4c0e650dff3612bfd4fdfef5e8d5c2a06e7d60769bc150b958dee15ca44b98ce59ad55fb2239dea277dbead112bae29d71661b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'UGF: invalid user operation'
  says: the same operation signed by another key is rejected
  for:
  - evidence-1
  - justification
  - what
- id: initonce
  call: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x27dc1c167aef232bb1e21073304b526726a8727e'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set the owner again, even from the factory
  for:
  - justification
  - what
- id: noxfer
  selector: '0x3ac2b7bd7183205254c10dbf8d3cb44376d98c0b'
  fn: transferOwnership(address)
  absent: true
  says: the wallet code has no transferOwnership
  for:
  - justification
  - what
- id: nosetowner
  selector: '0x3ac2b7bd7183205254c10dbf8d3cb44376d98c0b'
  fn: setOwner(address)
  absent: true
  says: the wallet code has no setOwner
  for:
  - justification
  - what
- id: nochange
  selector: '0x3ac2b7bd7183205254c10dbf8d3cb44376d98c0b'
  fn: changeOwner(address)
  absent: true
  says: the wallet code has no changeOwner
  for:
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  is: '10765057'
  says: the wallet holds 10.765057 USDT
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: tx
  tx: '0xce0306a4357efe360e553e6337b2eef7eff01be4f1bace3c0e83f8cd2a7ba84d'
  to: '0x1284dda5e4ec136f4288cd0f6fa75971c6dde48b'
  ok: true
  says: an executeOp sending 0.01 ETH succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1284dda5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified clone wallet in use, read from bytecode and simulated calls: it moves funds only on an
    ECDSA signature (all gas) from its stored owner 0x72ef...20e0; a test key set as owner by override passes and
    another key is refused; no ERC-1271. No function replaces the owner (initialize refuses a second call, even
    from the factory) and a direct call from the owner without a signature reverts, so the row moves from rotate-signer
    to wallets-fixed-signers, INFORMATIONAL (was LOW), impact funds-locked: if the owner''s account takes real code,
    the 10.77 USDT stays stuck. whose users (one person''s wallet). Refuter agreed; no corrections. Candidate: bytecode
    evidence; three other copies not reviewed.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOp accepts only the slot-1 owner's signature (pass, fail); initialize reverts for re-setting and no owner setter selector exists; owner codeless, 10.765 USDT held, 0 ETH"
  claims: "34261c2642a25c378574fb5fc165c8453f31e039555cd7004ef909bf412d3ae4"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owner''s signature submits executeOp after calling the owner''s account first, whose code vouches for the operation signature; the call is a general call, so nothing else locks'
related: []
---

## What happens

This clone wallet sends tokens or ETH only on a call signed by its stored owner key, and no function replaces that owner. The path is live: the owner has no code and the wallet holds about 10.77 USDT. If the owner takes real code, they stay locked; an EIP-7702 delegation keeps working.

## Evidence

- [executeOp](https://etherscan.io/address/0x3ac2b7bd7183205254c10dbf8d3cb44376d98c0b#code) accepts a signature of the key set as owner and rejects another key's.
- [An owner-signed operation](https://etherscan.io/tx/0xce0306a4357efe360e553e6337b2eef7eff01be4f1bace3c0e83f8cd2a7ba84d) sent 0.01 ETH out of this wallet and succeeded.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of 0x3ac2b7bd (unverified). executeOp(address,uint256,bytes,bytes) hashes target, value, the nonce in slot 2, the data and chainid, applies the eth_sign prefix, recovers the signer through the ecrecover precompile with all gas forwarded, and compares it with the owner in slot 1; on a mismatch it reverts 'UGF: invalid user operation', else it makes the call and increments the nonce. Anyone may submit the operation; the caller is not checked. initialize(address) sets the owner once, only from the factory 0x27dc1c16, and now reverts InvalidInitialization. The dispatcher has eight selectors (getTokenBalance, executeOp, two constants, owner, factory, initialize, getNonce) and a receive; none writes slot 1 after initialization. Executed check: with slot 1 overridden to a test key's address, that key's signature passes and another key's reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: the only STATICCALLs are the balanceOf read and the ecrecover call; no path asks the owner account itself.
- Ruled out: a direct call by the owner: executeOp does not read the caller, and the receive function only logs.
- Ruled out: a fixed gas amount: the recovery call forwards all gas.
- Ruled out: an unused implementation: this clone is initialized, has executed one operation (nonce 1) and holds USDT; its three copies are separate addresses not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
