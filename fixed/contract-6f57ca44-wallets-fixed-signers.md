---
id: contract-6f57ca44-wallets-fixed-signers
format: 2
title: Multisig wallet locks if all its fixed signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until signers move to real code; no function replaces a signer, so a migrated one stops counting.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  code: bytecode
  code_url: https://etherscan.io/address/0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e#code
  copies: 2
  family: fb93e2881224afac93822fa236558ae0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Move any funds to a new wallet before the signers move their accounts to real code; this wallet cannot replace
  its signers.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  has: 80630dcd7a6c1461011d5780632079fb9a146101e457806339125215146102515780637df73e271461033e578063a0b7967b14610399578063abe3219c146103c4578063fc0f392d146103f3575b
  says: 'the dispatcher lists exactly seven functions: two sends, signers, isSigner, getNextSequenceId, safeMode,
    activateSafeMode; none sets signers'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller-token
  bytecode: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  has: 041633610934565b1515610421
  says: the token send reverts unless the caller is a signer
  for:
  - what
- id: caller-eth
  bytecode: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  has: 064533610934565b1515610650
  says: the ETH send reverts unless the caller is a signer
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  has: 5b42841015610b1f57600080fd5b610b2883610c4f565b610b3181610934565b1515610b3c57600080fd5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610b7557600080fd
  says: after the expiry and sequence checks, the recovered address must be a signer and must differ from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  has: 60206040516020810390808403906000865af1
  says: the signature is recovered with a call to the ecrecover precompile that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: signer0
  call: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x661bc50d077355bc359cbc8da4154f0300859581'
  says: first signer
  for:
  - what
- id: signer1
  call: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x6cb807c696d9888ac2e827fee2c9519b86c07c9b'
  says: second signer
  for:
  - what
- id: signer2
  call: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x10799427e3068483e8806864304f41b909cd0794'
  says: third signer
  for:
  - what
- id: nsigners
  storage: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  slot: '0x0'
  is: 3
  says: the signer array holds three addresses
  for:
  - what
- id: s0code
  code: '0x661bc50d077355bc359cbc8da4154f0300859581'
  is: empty
  says: the first signer has no code
  for:
  - what
- id: s1code
  code: '0x6cb807c696d9888ac2e827fee2c9519b86c07c9b'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: s2code
  code: '0x10799427e3068483e8806864304f41b909cd0794'
  is: empty
  says: the third signer has no code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: seq
  call: '0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e'
  fn: getNextSequenceId()(uint256)
  is: 1
  says: no sequence id has been used, so no send has gone through
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-6f57ca44, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo WalletSimple-style 2-of-3 wallet (bytecode, decompile): both send paths need
    a signer as caller and a different signer''s ECDSA signature recovered with all gas; signers fixed (only safe
    mode and sequence ids are written), no ERC-1271. Unused at the block (no ETH, next sequence id 1). Locks only
    when all three signers have real code: migration notice PQ-17 INFORMATIONAL, re-rated from HIGH. Refuter agrees;
    no corrections.'
- who: "reader-11"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show caller signer plus a different ECDSA signer, no signer setter, all-gas recovery; dormant wallet"
  claims: "7ab2af945a3885204cb8a3dde5caa3c34e60bbd2189aea005e17a59e0e05a103"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. A signer whose account takes real code no longer signs; if all three do, nothing leaves the wallet. It holds no ETH and has made no send.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x6f57ca44b9fcb73786a6572ca600b0e98fdb2c9e#code), a send needs a signer as caller and a different signer's recovered signature; no function changes the signers.

## Reviewer notes

### Mechanism

Unverified code of the BitGo WalletSimple shape. The dispatcher has seven functions (send ETH 0x39125215, send tokens 0x0dcd7a6c, signers, isSigner, getNextSequenceId, safeMode, activateSafeMode) and a payable fallback that logs deposits. Both sends first require isSigner(msg.sender) (0x411, 0x640), hash an 'ERC20' or 'ETHER' prefixed message, recover the other signer with ecrecover (CALL to precompile 1 with all remaining gas, 0xc29), then (0xb12-0xb75) check safe mode, the expiry against block.timestamp, insert the sequence id, require isSigner(recovered) and recovered != msg.sender. The signer array (slot 0, length 3) is written only by the constructor: the runtime has two SSTOREs, safe mode (0xa71) and the sequence-id window (0xd20). Under EIP-8151 a signer with real code recovers to nothing, so isSigner fails. A send still works while one signer signs with ECDSA (an ordinary account or an EIP-7702 delegation) and a different signer can make the call; when all three take real code, no send passes and the only CALLs that move value are in the two sends.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or other path for a signer with code: the code has no STATICCALL and its three CALLs are the token transfer, the ETH send and the ecrecover precompile.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS then CALL), so nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade: no DELEGATECALL, EIP-1967 slots empty, no upgrade selector.
- Ruled out: a direct path without a signature: every send needs a second signer's recovered signature; activateSafeMode only restricts destinations.
- Ruled out: a key that already has code: the three signers have no code at the block and have never sent a transaction, so they are presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
