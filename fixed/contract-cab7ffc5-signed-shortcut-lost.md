---
id: contract-cab7ffc5-signed-shortcut-lost
format: 2
title: VirtualK-Pop holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a holder moves its account to real code, and a direct approval still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  code: bytecode
  code_url: https://etherscan.io/address/0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell VKT holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: tokname
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: name()(string)
  args: []
  is: VirtualK-Pop
  says: the token's name on chain is VirtualK-Pop
  for:
  - what
- id: symbol-vkt
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: symbol()(string)
  args: []
  is: VKT
  says: the token's symbol on chain is VKT
  for:
  - what
- id: notpaused
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block, so both paths are live
  for:
  - evidence-3
- id: supply
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: totalSupply()(uint256)
  args: []
  is: '20000000000000000000000000000'
  says: 20 billion VKT (18 decimals) are outstanding
  for:
  - evidence-3
- id: holder-vkt
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ddabbc4843ce9ef92f02b3c26b21ac429630215'
  is: '20450177070000000000000000'
  says: the 2024 permit owner still holds 20.45 million VKT at the block
  for:
  - evidence-3
- id: nonce-2dda
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: nonces(address)(uint256)
  args:
  - '0x2ddabbc4843ce9ef92f02b3c26b21ac429630215'
  is: '1'
  says: 'the 2024 permit owner''s nonce is 1: one permit consumed'
  for:
  - evidence-3
- id: nonce-da2c
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: nonces(address)(uint256)
  args:
  - '0xda2c36d94850b2599b1bcca2de16dffb5c417bcf'
  is: '1'
  says: the second address the study recovered has a permit nonce of 1 too
  for:
  - evidence-3
- id: tx2024
  tx: '0xe5b3c134acf60e76b6de96dba8f51a14708ea6297e1b5d2656a9a41c1adb43a7'
  to: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  ok: true
  says: the 2024 transaction called this token and succeeded
  for:
  - evidence-3
- id: reccall
  bytecode: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  has: 6000600187878787604051600081526020016040526040516122ac9493929190612f79565b6020604051602081039080840390855afa
  says: the single recovery ends GAS STATICCALL to precompile 0x01 (ecrecover) with the caller's gas, no fixed amount
  for:
  - evidence-1
  - what
- id: ownercmp
  bytecode: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  has: 73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is masked to 20 bytes and compared with the owner argument
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the EIP-2612 permit typehash is in the code
  for:
  - notes
- id: revstr
  bytecode: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the revert string ''ERC20Permit: invalid signature'' is in the code'
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  data: '0xd505accf000000000000000000000000bd35b41ddbc794a636b2a6aff84c37c7d6156acd000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bb0bc1b197c29b53141c1afffc593bdcbeb16c84fdd1754e4f4fdef8c74dbbea315efb75e73a2e94f30d10c01f1fb44fa52e1ba22dfd662a004b364fcdeddefef'
  is: 0x
  says: a permit call signed by the owner argument (a fresh key, whose address holds no code) does not revert at
    the block
  for:
  - what
- id: permit-mismatch
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000000000000000000000'
  - '4102444800'
  - '27'
  - '0xb0bc1b197c29b53141c1afffc593bdcbeb16c84fdd1754e4f4fdef8c74dbbea3'
  - '0x15efb75e73a2e94f30d10c01f1fb44fa52e1ba22dfd662a004b364fcdeddefef'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature with an owner argument it does not recover reverts this way
  for:
  - justification
  - what
- id: approve-direct
  call: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000000000000000000000'
  from: '0xbd35b41ddbc794a636b2a6aff84c37c7d6156acd'
  is: true
  says: a direct approval from the holder's own account needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-empty
  code: '0xbd35b41ddbc794a636b2a6aff84c37c7d6156acd'
  is: empty
  says: the tested signer's address holds no code, so the permit success is a key-only account
  for:
  - notes
- id: sel-permit
  selector: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit selector is in the code
  for:
  - what
- id: sel-approve
  selector: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: approve(address,uint256)
  says: the approve selector is in the code
  for:
  - evidence-2
  - what
- id: sel-1271
  selector: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'no final ERC-1271 selector: a signer with code is never asked another way'
  for:
  - notes
- id: sel-1271-legacy
  selector: '0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy isValidSignature selector either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cab7ffc5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — unverified bytecode proven by executed calls and the refuter''s
    own disassembly of all 15,296 bytes (one gas-forwarded precompile staticcall, no EXTCODESIZE, no 1271); real
    2024 permit use on chain backs the notice; role holders left as open question.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks re-ran clean at the block: the unverified token's mechanism is proven by executed calls and a fixed 2024 permit transaction, the refuter's own disassembly of all 15,296 runtime bytes found one gas-forwarded precompile staticcall with no EXTCODESIZE and no ERC-1271 selector, approve works directly, and the card claims no roles holder it could not read."
  claims: "85957a93f48eb3495c0a655c7e0fc319798938b9f40d01e49b82f3f544ffd1ec"
related: []
---

## What happens

The VirtualK-Pop token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit: the recovery must equal the permit's owner argument; an EIP-7702 delegation keeps working.

## Evidence

- [Permit](https://etherscan.io/address/0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1#code) ends in a gas-forwarded staticcall to the ecrecover precompile and reverts unless the recovered address equals the owner argument.
- [Approve](https://etherscan.io/address/0xcab7ffc5a5759ab8c4f9a366f33a032bdac28ac1#code) sets an allowance from the caller with no signature, so the act stays open after a holder's account takes real code.
- [A 2024 transaction to the token](https://etherscan.io/tx/0xe5b3c134acf60e76b6de96dba8f51a14708ea6297e1b5d2656a9a41c1adb43a7) succeeded, two permit owners' nonces are 1, the token is not paused, and one of them still holds 20.45 million of 20 billion VKT.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) is the only function in the runtime code that recovers a signature. Its body requires block.timestamp <= deadline, keccaks the EIP-2612 struct (typehash 0x6e71edae..., owner, spender, value, the owner's nonce, deadline) with the contract's domain separator, and calls the single recovery helper. The helper normalizes v when it is not 27/28, writes hash, v, r and s to memory, and ends GAS STATICCALL to address 0x01: the ecrecover precompile gets the caller's remaining gas, no fixed amount. A failed recovery yields address 0. The recovered address is masked to 20 bytes and compared with the permit's owner argument; a mismatch reverts 'ERC20Permit: invalid signature', a match writes the allowance from owner to spender. approve (0x095ea7b3) writes the same allowance from the caller with no signature. The code makes no other external call (one STATICCALL, no CALL, DELEGATECALL, CREATE or SELFDESTRUCT) and holds no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path beside the recovery: neither isValidSignature selector is in the code, and the only external call is to the ecrecover precompile.
- Ruled out: No fixed-gas issue: the recovery forwards the caller's remaining gas (GAS before the staticcall), not a constant below the new 6,100 price.
- Ruled out: Not a proxy and not upgradeable: the code has no delegatecall and the scaffold read no proxy slots, so the logic cannot be swapped under the holders.
- Ruled out: No sender-gas-limits claim: the dossier lists no replay of this family's transactions, and the recovery forwards all its gas.
- Ruled out: The path is not closed: the token is not paused at the block and a valid-signature permit call executes there.

### Questions

- Which addresses hold the token's mint, pause and admin roles at the block shows only in event logs; the reader can read them if outreach needs them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
