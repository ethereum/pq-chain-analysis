---
id: contract-c1f7fe7b-signed-shortcut-lost
format: 2
title: Artcoin holders whose accounts take real code lose permit and relayed transfers
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve and transfer
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  code: bytecode
  code_url: https://etherscan.io/address/0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0#code
  proxy_of: '0xb4b08ffc1d1b9ad664fa44221bfe97fb940374f5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb8783b49fcd12ca2baef7851c7789baea41f9831'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and transfer once their accounts take real code, or upgrade permit to ask such
  accounts via ERC-1271.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b4b08ffc1d1b9ad664fa44221bfe97fb940374f5'
  says: the proxy runs implementation 0xb4b08ffc
  for:
  - evidence-1
  - what
- id: name
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  fn: name()(string)
  is: Artcoin
  says: the token's name is Artcoin
  for:
  - what
- id: permit-ok
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b2a6bdb72e91c1e1b87f855562a31db0363cb1c3214afd9174e6539ce646bb992020fbc59d3ad03eca763e69463e6f87a459edcd8e206102969e0699fbc636eeb'
  is: 0x
  says: permit accepts an EIP-712 ECDSA signature by the holder (a test key)
  for:
  - what
- id: permit-bad
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b2a6bdb72e91c1e1b87f855562a31db0363cb1c3214afd9174e6539ce646bb992020fbc59d3ad03eca763e69463e6f87a459edcd8e206102969e0699fbc636eeb'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature for another value does not recover to the holder and permit reverts
  for:
  - evidence-1
  - what
- id: twp-ok
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xfdd9589400000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b3b428cc0e41f231f925d1d2d3ed651992fe5726a202cd74b15aa4f5511be8418375e209955c8f79be64f072a31a17485ca9d7f93d28cb1c367bbab85bd8573cd'
  is: 0x
  says: transferWithPermit(owner, spender, to, amount, fee, deadline, v, r, s) succeeds from the permitted spender
    with the holder's ECDSA permit
  for:
  - evidence-2
  - what
- id: twp-fee
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xfdd9589400000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b3b428cc0e41f231f925d1d2d3ed651992fe5726a202cd74b15aa4f5511be8418375e209955c8f79be64f072a31a17485ca9d7f93d28cb1c367bbab85bd8573cd'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'with a fee of 1 the same permit (signed for value 0) fails: the permit must cover amount plus fee'
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xb4b08ffc1d1b9ad664fa44221bfe97fb940374f5'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-sel
  selector: '0xb4b08ffc1d1b9ad664fa44221bfe97fb940374f5'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no isValidSignature function to ask a holder with code
  for:
  - evidence-1
  - justification
  - what
- id: all-gas
  bytecode: '0xb4b08ffc1d1b9ad664fa44221bfe97fb940374f5'
  has: 855afa
  says: the recovery staticcall forwards all remaining gas (DUP6 GAS STATICCALL)
  for:
  - notes
- id: approve-direct
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 5
  is: true
  says: a holder can approve by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: transfer-direct
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  is: true
  says: a holder can transfer by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: proxy-admin
  storage: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b8783b49fcd12ca2baef7851c7789baea41f9831'
  says: the proxy's admin is ProxyAdmin 0xb8783b49
  for:
  - action
- id: admin-owner
  call: '0xb8783b49fcd12ca2baef7851c7789baea41f9831'
  fn: owner()(address)
  is: '0x0329d5c2dcfde2ff534bc6cba6fbc44f97b5b2ca'
  says: the ProxyAdmin, which can upgrade the token, is owned by 0x0329d5c2
  for:
  - action
- id: token-owner
  call: '0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0'
  fn: owner()(address)
  is: '0x0329d5c2dcfde2ff534bc6cba6fbc44f97b5b2ca'
  says: the token's owner is the same account
  for:
  - notes
- id: owner-eoa
  code: '0x0329d5c2dcfde2ff534bc6cba6fbc44f97b5b2ca'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0x0329d5c2dcfde2ff534bc6cba6fbc44f97b5b2ca'
  min: 76
  says: the owner has sent transactions
  for:
  - notes
- id: signer-7702
  code: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: delegation
  says: the test signer holds an EIP-7702 delegation, and its permit verifies
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c1f7fe7b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (proxy or token in use behind a removed row): ECDSA-only signed path beside a direct
    call, a migration notice, INFORMATIONAL (was LOW). Author and refuter agree.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "fcbe1423d040dfff78deb51be90dda9f041e4dfdc71fd225ff383d06223f0d70"
related: []
---

## What happens

The Artcoin token lets a holder approve by a signed permit, or have someone else move its tokens with transferWithPermit, which also pays the caller a fee. Both accept only ECDSA signatures, so a holder whose account takes real code loses them. Direct approve and transfer keep working.

## Evidence

- The token's [code](https://etherscan.io/address/0xb4b08ffc1d1b9ad664fa44221bfe97fb940374f5#code) has no ERC-1271 check; permit rejects a signature that does not recover to the holder.
- [transferWithPermit](https://etherscan.io/address/0xc1f7fe7b421aad3fab9fb5bd4289b77ab14332a0#code) needs the holder's permit signed for the amount plus the fee.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xb4b08ffc, an OpenZeppelin-style ERC20 with Pausable, Ownable, ERC20Permit (Permit typehash 0x6e71edae in the code) and a custom transferWithPermit (0xfdd95894). Read from the disassembly: transferWithPermit(owner, spender, to, amount, fee, deadline, v, r, s) runs the permit routine (deadline >= block.timestamp, nonce, EIP-712 hash, ECDSA recovery, recovered == owner, else 'ERC20Permit: invalid signature') for amount + fee, then transferFrom(owner, to, amount) and transferFrom(owner, msg.sender, fee), both spending the caller's allowance, so the caller must be the permitted spender. The recovery is the code's only STATICCALL and forwards all gas (GAS before STATICCALL); the code has no CALL and no isValidSignature selector, so a holder with real code is never asked. Guards at the block: paused() is false; the owner 0x0329d5c2 (no code, nonce 76) can pause and, as owner of ProxyAdmin 0xb8783b49, upgrade. Calls at the block with a test key: a valid permit and a valid transferWithPermit (from the permitted spender) succeed; changing the value or the fee reverts with 'ERC20Permit: invalid signature'. Direct approve and transfer from the same account return true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for holders with code: the implementation has no 0x1626ba7e selector or constant and no CALL opcode; its only STATICCALL is the recovery.
- Ruled out: Breaks by itself (fixed gas): the recovery staticcall forwards all gas (bytes 85 5a fa: DUP6 GAS STATICCALL), so EIP-8151's higher price breaks nothing for accounts that do not migrate.
- Ruled out: Unused implementation: this address is the proxy users call; it is initialized (name Artcoin, owner set, total supply 1e28 tokens).
- Ruled out: Path closed: the token is not paused at the block, and its owner is a live EOA.
- Ruled out: The test signer 0x19e7e376 holds an EIP-7702 delegation and its permit verifies at the block, as it still would under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
