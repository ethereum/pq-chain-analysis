---
id: contract-28a203d7-wallets-fixed-signers
format: 2
title: Unused two-of-three fixed-owner wallet locks if two owners take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  code: decompiled
  code_url: code/0x530005e5ded8ac67415e95320de9f18c2e49103872f210f86bedf7fa5a410fe1.sol
  copies: 4
  family: 62a1e2cdb87c3c3640415fd4f19be320
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  has: 60806040526004361061007c575f3560e01c8063a67dd5091161004c578063a67dd50914610146578063affed0e0146101c0578063d01aa318146101d5578063ed516d51146101e8575f80fd5b8063025e7c27146100875780630db02622146100d05780632f54bf6e146100f357806342cde4e814610131575f80fd
  says: the dispatcher lists eight functions; none sets owners or threshold
  for:
  - what
- id: ecrec
  bytecode: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  has: 602081039080840390855afa158015
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: order
  bytecode: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  has: 8573ffffffffffffffffffffffffffffffffffffffff168573ffffffffffffffffffffffffffffffffffffffff16118015610646575073ffffffffffffffffffffffffffffffffffffffff85165f9081526001602052604090205460ff16
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 1)
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  has: 5b600480549192505f6102ba8361094e565b9190505550
  says: execute increments the nonce in slot 4
  for:
  - what
- id: thr
  call: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cnt
  call: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  fn: ownerCount()(uint256)
  is: 3
  says: the wallet has three owners
  for:
  - justification
  - what
- id: nonce
  call: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  fn: nonce()(uint256)
  is: 0
  says: no signed payout has run
  for:
  - what
- id: o0
  call: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x5210f72ae9d90138a091c21f4284d209a69847db'
  says: owner 1
  for:
  - action
- id: o1
  call: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0x6166dafabb70051c794e183b183fe5d64c046daa'
  says: owner 2
  for:
  - action
- id: o2
  call: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  fn: owners(uint256)(address)
  args:
  - 2
  is: '0xb15c804f1765bb85ad02efd98bcb797d93700c46'
  says: owner 3
  for:
  - action
- id: o3
  call: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  fn: owners(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  is: '1000000000000000'
  says: the wallet holds 0.001 ETH
  for:
  - what
- id: no1271a
  bytecode: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x28a203d71d96b80b48e15d9d6e6e08998d62b180'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0x5210f72ae9d90138a091c21f4284d209a69847db'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x6166dafabb70051c794e183b183fe5d64c046daa'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0xb15c804f1765bb85ad02efd98bcb797d93700c46'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-28a203d7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (0.001 ETH, never paid out): three stored owners, two signatures, nothing
    checks the caller. Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed
    with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out only when two of its three owners sign with ECDSA; no function changes the owners and the caller never counts. It never paid out. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.001 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x28a203d71d96b80b48e15d9d6e6e08998d62b180#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Layout: owners array slot 0, isOwner mapping slot 1, ownerCount slot 2, threshold slot 3, nonce slot 4. The dispatcher has eight functions: owners(uint256), ownerCount(), isOwner(address), threshold(), nonce(), two hash helpers (0xa67dd509, 0xd01aa318) and execute 0xed516d51. execute requires a non-zero threshold and a signature blob of at least threshold x 65 bytes, then for each of threshold signatures calls precompile 1 by STATICCALL with all remaining gas and requires each recovered address to exceed the previous one and be flagged in isOwner (revert WTF5007). It then increments the nonce (the runtime's only SSTORE) and makes the call with all remaining gas. The runtime never reads CALLER, has no delegatecall and no function that writes owners or threshold. At the block: threshold 2, ownerCount 3, owners(3) reverts, nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the runtime never reads CALLER.
- Ruled out: a way to replace owners or upgrade: the only SSTORE writes the nonce; no delegatecall.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: the other three addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
