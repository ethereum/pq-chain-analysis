---
id: royalcrown-667ee41b-signed-shortcut-lost
format: 2
title: RCR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  name: RoyalCrown
  code: bytecode
  code_url: https://etherscan.io/address/0x667ee41bccddbab98440dad029b4886d9fd0a37a#code
  copies: 49
  family: 6d2d3664102d145420f39fab63cefcbf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell RCR holders to call approve directly, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  is: contract
  bytes: 7313
  says: this address runs 7,313 bytes of its own code at the block
  for:
  - notes
- id: name-call
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: name()(string)
  is: RoyalCrown
  says: the token's name on chain is RoyalCrown
  for:
  - name
  - what
- id: symbol-call
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: symbol()(string)
  is: RCR
  says: the token's symbol on chain is RCR
  for:
  - what
- id: supply-call
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: totalSupply()(uint256)
  is: '25000000000000000000000000'
  says: the token has 25,000,000 RCR in issue, in 18 decimals
  for:
  - evidence-3
- id: holder-balance
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1bffD68B840De19F386Ba8ECb97D27C027CCA187'
  is: '25000000000000000000000000'
  says: one account holds all 25,000,000 RCR
  for:
  - evidence-3
- id: holder-code
  code: '0x1bffd68b840de19f386ba8ecb97d27c027cca187'
  is: empty
  says: that holder has no code at the block, so it signs with an ECDSA key today
  for:
  - evidence-3
- id: permit-fn
  selector: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit that takes v, r and s
  for:
  - what
- id: approve-fn
  selector: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: approve(address,uint256)
  says: the code has a direct approve(address,uint256)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-args
  bytecode: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  has: 5f600188888888
  says: permit encodes the digest and the three signature words for a call to address 1, the recovery
  for:
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  has: 6020604051602081039080840390855afa
  says: the recovery is given all remaining gas, not a fixed amount
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the digest is the EIP-2612 Permit typehash over owner, spender, value, nonce and deadline
  for:
  - what
- id: invalidsigner
  bytecode: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  has: 4b800e46
  says: a recovered address that is not the owner reverts ERC2612InvalidSigner
  for:
  - evidence-1
  - what
- id: invalidsig
  bytecode: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  has: f645eedf
  says: a zero recovered address reverts ECDSAInvalidSignature
  for:
  - justification
  - what
- id: no-1271
  selector: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks the owner's account
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 selector either
  for:
  - evidence-1
- id: guard-open
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c101b9f124ea6199e3b486a1a3c814116251beba5c18a21e55f2087afd664dc0548853b6c8dc0d6797cf837a62e51d5cbcdb17f1a424d49e07f0561c2da030557'
  is: 0x
  says: 'guard: a permit signed by an EOA owner for this block still sets the allowance'
  for:
  - what
- id: guard-deadline
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c101b9f124ea6199e3b486a1a3c814116251beba5c18a21e55f2087afd664dc0548853b6c8dc0d6797cf837a62e51d5cbcdb17f1a424d49e07f0561c2da030557'
  reverts_with: '0x62791302'
  says: 'guard: block.timestamp <= deadline holds; a permit past its deadline reverts ERC2612ExpiredSignature'
  for:
  - notes
- id: guard-nonce
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0
  says: 'guard: the digest carries the owner''s current nonce; this owner''s nonce is 0'
  for:
  - notes
- id: no-owner
  selector: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: owner()
  absent: true
  says: 'guard: the code has no owner() function, so no owner can switch permit off'
  for:
  - what
- id: no-pause
  selector: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: pause()
  absent: true
  says: 'guard: the code has no pause() function'
  for:
  - what
- id: no-paused
  selector: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: paused()
  absent: true
  says: 'guard: the code has no paused() flag'
  for:
  - what
- id: no-impl-slot
  storage: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'guard: the EIP-1967 implementation slot is zero, so no upgrade can replace this code'
  for:
  - what
- id: approve-live
  call: '0x667ee41bccddbab98440dad029b4886d9fd0a37a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve call from an account's own address succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-667ee41b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RoyalCrown (RCR, unverified, bytecode evidence) has one signed path, an EIP-2612 permit that
    recovers with ecrecover and requires the recovered address to equal the owner named in the call; a direct approve
    stays open, and the code has no owner, pause or ERC-1271 path and no proxy. A holder loses only the signed way,
    and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration notice, PQ-19), a
    candidate on bytecode. The path is live: a permit signed for the block succeeds and the same signature with
    another owner or nonce reverts. The family''s other 48 addresses are ruled out of this card. Refuter agreed
    after re-running the permit and approve calls; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: permit (0xd505accf) recovers via a STATICCALL to 0x01 with GAS and compares the result with the owner argument, then writes the allowance; approve from a code account works; no 1271, no proxy"
  claims: "63f325ff43ae359eeea259573c630f8eca1935fc50d840e322d3158a1701d1b3"
related: []
---

## What happens

RCR lets a holder approve by permit or a direct call. permit recovers the signer and requires it to be the owner. A holder whose account takes real code loses permit; approve and EIP-7702 delegations still work. The signed way is live: no owner or pause can close it, and a permit still succeeds.

## Evidence

- [permit](https://etherscan.io/address/0x667ee41bccddbab98440dad029b4886d9fd0a37a#code) recovers the signer with ecrecover, requires it to be the owner, and never asks the owner's account or calls ERC-1271.
- [approve](https://etherscan.io/address/0x667ee41bccddbab98440dad029b4886d9fd0a37a#code) sets the caller's own allowance with no signature, so a holder whose account has real code keeps that way.
- [This account](https://etherscan.io/address/0x1bffd68b840de19f386ba8ecb97d27c027cca187) holds all 25,000,000 RCR and has no code at the block.

## Reviewer notes

### Mechanism

Unverified code: an OpenZeppelin 5 style ERC20 with ERC20Permit and ERC20Burnable. permit (0xd505accf) reverts ERC2612ExpiredSignature when block.timestamp > deadline, hashes the EIP-2612 Permit typehash with the owner's nonce, builds the EIP-712 digest (name RoyalCrown, version 1, chain 1, this address) and calls the ecrecover precompile at 0x1 with all remaining gas. It does not check the size of the answer: it reads the 32 bytes at its return slot and compares them with the owner. With no data written there that word is zero, so a zero address raises ECDSAInvalidSignature, and any other address but the owner raises ERC2612InvalidSigner. It then sets the allowance through the same internal approve that approve (0x095ea7b3) runs for msg.sender. No ERC-1271 selector is in the code, and the recovery is its only external call. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts; an EIP-7702 delegation still recovers. The dispatcher holds 15 functions and no owner, pause, blacklist or upgrade function; the EIP-1967 slots are zero; the fallback reverts. A permit signed by an EOA owner succeeds at the block. All 25,000,000 RCR sit at one account with no code; the dossier's 90-day read found no call to this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 49 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for an owner with real code: neither isValidSignature selector is in the runtime code, and the only external call in the code is the recovery to 0x1.
- Ruled out: a fixed or capped gas amount, which would break permit for everyone on activation: the recovery is given GAS, not a constant, and the dossier lists no replay of this family to cite.
- Ruled out: a recovery that returns nothing (what EIP-8151 gives an owner with real code): I ran the code locally with the recovery answering no data, and permit reverted ECDSAInvalidSignature, because the word it reads back is zero.
- Ruled out: a signature this contract checks later, after another party relied on it: permit checks it in the same call that uses it, and no other function recovers a signature.
- Ruled out: a path closed at the block: no owner, pause, paused, blacklist or upgrade function is in the dispatcher, the EIP-1967 slots are zero, and a permit signed for an EOA owner still succeeds.
- Ruled out: an unused implementation: the address is not a proxy, has no delegatecall, and holds its own name, supply and holder.
- Ruled out: a holder with real code today: the one account holding RCR has no code at the block, so permit works for it today.
- Ruled out: other copies: 48 other addresses run this code (the study's family); this card reads this address's own name, supply, holder and use, and names none of them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
