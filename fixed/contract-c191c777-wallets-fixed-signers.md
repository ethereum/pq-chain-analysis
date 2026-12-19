---
id: contract-c191c777-wallets-fixed-signers
format: 2
title: Two-of-two spend wallet locks once its second fixed owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing replaces an owner; the two owners must move funds before the second takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  code: decompiled
  code_url: code/0x26e3512a06d4b28ff6745c596c2cdb6456300ffe9fa612fa6e16e0e384caf587.sol
  copies: 277
  family: 3dc7422764236a872c91400df280eff8
  upgradeable: 'no'
value:
  usd: 8991
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move this wallet's funds to a wallet with replaceable owners before its second owner's account takes real
  code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  has: 608060405260043610610083576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff16806301173672146100d35780631398a5f61461020957806385b2566a14610234578063a0e67e2b1461034a578063c6a2a9f1146103b6578063d0590bad146103e1578063d74f8edd1461044a57
  says: the dispatcher lists seven functions; none writes a new owner
  for:
  - notes
- id: spend
  bytecode: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  has: 6385b2566a
  says: the dispatcher has a selector 0x85b2566a, the ETH spend, which takes packed signatures per the decompiled
    read
  for:
  - what
- id: spenderc20
  bytecode: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  has: '6301173672'
  says: the dispatcher has a selector 0x01173672, the token spend, which also takes packed signatures per the decompiled
    read
  for:
  - what
- id: owners
  call: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  fn: getOwners()(address[])
  is:
  - '0x6d98befc39fd5f04ade003ff56ce420f21e0abe0'
  - '0xf499f5d49ecb34453e40179bf289058e982c8b13'
  says: the wallet has exactly two fixed owners, the same two addresses recovered in the real spend
  for:
  - action
  - evidence-1
  - justification
  - what
- id: required
  call: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  fn: getRequired()(uint256)
  is: '2'
  says: both owners must sign a spend
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x6d98befc39fd5f04ade003ff56ce420f21e0abe0'
  is: empty
  says: owner 1 holds no code
  for:
  - evidence-2
  - what
- id: c2
  code: '0xf499f5d49ecb34453e40179bf289058e982c8b13'
  is: empty
  says: owner 2 holds no code
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  is: '9000000000'
  says: the wallet holds 9,000 USDT
  for:
  - evidence-2
- id: tx1
  tx: '0x1d69bd278bd09dedcc7b42cdf2633356e57350e758e25809df1dde07ef4d0b79'
  to: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  ok: true
  says: a real spend on this wallet succeeded
  for:
  - evidence-1
- id: no1271a
  selector: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271b
  selector: '0xc191c777a1d8185e139805fc90d4282b1ac58db0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c191c777, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-2 wallet (getOwners, getRequired): spends need both owners'' ECDSA signatures;
    owners fixed, no direct owner-only spend among its 7 selectors. Holds 8,991 USDT; locks once either owner takes
    real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Candidate (bytecode); 276 other copies not covered. Refuter
    agreed with no objection (read the disassembly).'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet moves ETH or a token once both of its two fixed owners sign the call with ECDSA, checked against an increasing nonce. A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so one more owner taking real code locks it.

## Evidence

- [A real spend](https://etherscan.io/tx/0x1d69bd278bd09dedcc7b42cdf2633356e57350e758e25809df1dde07ef4d0b79) on this wallet recovered both stored owners.
- [The wallet](https://etherscan.io/address/0xc191c777a1d8185e139805fc90d4282b1ac58db0) holds no ETH and $8,991 of USDT; both owners hold no code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (the decompiler's flow is unreliable here, but the storage layout and the owner mapping match). getOwners() and getRequired() read a fixed owner array and a required-signature count (2, slot 1) set once; MAX_OWNER_COUNT is a constant 9. spend and spendERC20 recover `required` ECDSA signatures over a hash from generateMessageToSign (recipient, nonce, and for ERC20 the token too), require each recovered address to be flagged in the owner mapping (base slot 0) and in increasing order so no signer repeats, then bump the nonce (slot 3, the only SSTORE besides the dispatcher's two call sites) and forward all remaining gas to the ETH transfer or the token's transfer call. No function in the seven-selector dispatcher writes a new owner or a new `required`.

### Checks

- Header facts: this address alone, at block 26,438,999; 277 addresses run this code.
- Ruled out: a direct-call path for a signer: no CALLER opcode reads msg.sender for authorisation; only the recovered signatures are checked.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a function that replaces an owner or `required`: the only SSTOREs bump the spend nonce.
- Ruled out: an upgrade: no proxy and no DELEGATECALL in the runtime.
- Ruled out: a fixed gas amount for the recovery: both CALLs take GAS, forwarding all remaining gas.
- Ruled out: that this card speaks for the 276 other addresses with this code: each has its own owners and balance; the replayed spend went to this address itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
