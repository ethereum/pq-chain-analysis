---
id: contract-59f33e4c-wallets-fixed-signers
format: 2
title: Multisig wallet locks once two of its three fixed owners take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless two of the three owners move their accounts to real code; no function replaces
  an owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  code: bytecode
  code_url: https://etherscan.io/address/0x59f33e4cefeefcc5b28ca18621e0b58682b21388#code
  copies: 3
  family: 55895d5fa12847af2dbf47b7f5c11066
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Move out anything the wallet holds, with two owner signatures, before two of its three owners move their
  accounts to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 600183888381518110610fd557fe5b6020026020010151601b01
  says: the signed path pushes precompile 1 and v+27 to recover each signature with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: staticcall
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 602081039080840390855afa15801561105c
  says: the recovery is a STATICCALL with all remaining gas
  for:
  - what
- id: prefix
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - what
- id: bounds
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 5b60025484511115610f5457600080fd5b60035484511015610f6457600080fd
  says: the signature count must be at most the owner count (slot 2) and at least required (slot 3)
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 01600160a01b031682528101919091526040016000205460ff1661134757
  says: each recovered address must be flagged as an owner in mapping slot 1
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 6001600160a01b0316141561139d57
  says: a recovered address equal to an earlier one is rejected
  for:
  - evidence-1
  - what
- id: factoryonly
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 5b6000546001600160a01b0316331461093a57
  says: initialize requires the caller to be the address in slot 0
  for:
  - evidence-2
  - justification
  - what
- id: initguard
  call: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  fn: initialize(address[],uint256)
  args:
  - - '0x0000000000000000000000000000000000000001'
  - 1
  reverts_with: 'Fintoch: FORBIDDEN'
  says: initialize refuses a caller that is not the factory
  for:
  - evidence-2
- id: slot0
  storage: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  slot: '0x0'
  is: '0x000000000000000000000000eab84325b4b20e591e3e43819f892d7c39d1f4bd'
  says: slot 0 holds the factory address
  for:
  - evidence-2
  - what
- id: fcreate2
  bytecode: '0xeab84325b4b20e591e3e43819f892d7c39d1f4bd'
  has: f59050806001600160a01b03166360b5bb3f8989
  says: the factory calls initialize on the address its CREATE2 just returned
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  fn: getOwners()(address[])
  is:
  - '0x083bf11982fc072e3c08e7ecdd60422601aaa14e'
  - '0x4bbb30d9ea448a64c4e0335b21855aa8d34af1e4'
  - '0x99af181a9c41838abb682e567b86ed9f67734d03'
  says: the wallet has three owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req
  call: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  fn: getSpendNonce()(uint256)
  is: 2
  says: two signed spends have been made
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: c0
  code: '0x083bf11982fc072e3c08e7ecdd60422601aaa14e'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x4bbb30d9ea448a64c4e0335b21855aa8d34af1e4'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0x99af181a9c41838abb682e567b86ed9f67734d03'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
- id: no1271a
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x59f33e4cefeefcc5b28ca18621e0b58682b21388'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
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
- who: r-59f33e4c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: 2-of-3 owners set once by the factory''s initialize, breaks only
    if owners migrate. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 fixed ECDSA owners (owners, req, ecrec, isown) and the factory-only initialize, called only after CREATE2 at both factory sites, settle the PQ-17 lock"
  claims: "62d0f76699eb59c0585332a8c3029086dc0064c82403a5c2c036779d5d813bd5"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet moves funds only when two of its three fixed owners sign with ECDSA; anyone may submit the call. No function replaces an owner, so once two owners' accounts take real code nothing leaves; an EIP-7702 delegation keeps working. It holds no ETH now and has made two signed spends.

## Evidence

- The [bytecode](https://etherscan.io/address/0x59f33e4cefeefcc5b28ca18621e0b58682b21388#code) recovers each signature with ecrecover and needs 2 distinct addresses from its list of 3 owners.
- Only the [factory](https://etherscan.io/address/0xeab84325b4b20e591e3e43819f892d7c39d1f4bd) may set the owners, and it does so once, on the wallet it has just created.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. spend (0x85b2566a), spendERC20 (0x01173672) and spendAny (0xb7d5e564) call a check that requires equal-length v, r, s arrays, at most owners.length (slot 2, 3) and at least required (slot 3, 2) signatures, hashes the wallet address, the call's arguments and the spend nonce (slot 4, now 2) under the Ethereum Signed Message prefix, recovers each signature through a STATICCALL to precompile 1 with all remaining gas, and requires every recovered address to be an owner (mapping slot 1) and all to be distinct. It then increments the nonce and performs the transfer or call; a call to the wallet itself is refused. The code has two CALLER reads: the deposit event in the receive path and the guard of initialize(address[],uint256), which requires msg.sender to be the factory stored in slot 0 (0xeab84325...) and writes the owner flags, the owner list and required. The other SSTOREs only increment the spend nonce. The factory calls initialize only on the address its CREATE2 just returned, in both of its creating functions (borrowPledge, borrowPledgeETH); CREATE2 to this existing address fails, so the setter cannot run here again. With two owners' accounts holding real code, at most one owner recovers and every signed path reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a direct call by an owner instead of a signature: the only CALLER reads are the deposit event and the factory guard.
- Ruled out: a fixed gas amount to the precompile: both recovery STATICCALLs forward GAS, so nothing breaks with nobody migrating.
- Ruled out: replacing owners: initialize is the only writer of the owner list, callable only by the factory, which calls it only on a fresh CREATE2 result; it reverts with 'Fintoch: FORBIDDEN' for any other caller.
- Ruled out: owners already with code: all three owners hold no code at the block; two have never sent a transaction and are presumed live.
- Ruled out: a delegatecall or selfdestruct path: neither opcode is in the code.
- Ruled out: the project: the revert string names Fintoch, but no verified source or team confirms it, so it is left unset; whose money it is is left unset for the same reason.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
