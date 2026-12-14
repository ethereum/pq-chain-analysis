---
id: contract-20abec27-rotate-signer-before-migrating
format: 2
title: Signed calls stop if the safety signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the safety signer's account takes real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  code: bytecode
  code_url: https://etherscan.io/address/0x20abec2783d090c7b1c1f64048b79898e26f34f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1fb80c820a1e988b56f1bfbc05441e6937458c75'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Set a new safety signer, an account without code, with setSafetyPolicy before the current signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  data: '0xadb423aa'
  is: '0x00000000000000000000000000c4199d1b25060e6907e4190d6046e89b53014a'
  says: safetySigner() returns the address the recovered signer is compared with (slot 7), 0x00c4…014a
  for:
  - evidence-3
- id: f-signer-code
  code: '0x00c4199d1b25060e6907e4190d6046e89b53014a'
  is: empty
  says: the safety signer's account has no code at the block, so it signs today
  for:
  - evidence-3
- id: owner
  call: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  data: '0x8da5cb5b'
  is: '0x0000000000000000000000001fb80c820a1e988b56f1bfbc05441e6937458c75'
  says: owner() returns the address that may call setSafetyPolicy and setPaused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: paused() is true at the block, so the signed entry points revert until the owner unpauses
  for:
  - evidence-3
  - what
- id: required
  call: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  data: '0xe02e5e48'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: safetyRequired() is true, so execute and the unsigned batch are shut and only signed calls run
  for:
  - evidence-3
  - what
- id: epoch
  call: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  data: '0xa858c9f4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: safetyEpoch() is 1, not zero, so this guard of the signed path passes for an authorization naming epoch
    1
  for:
  - evidence-3
- id: recover
  bytecode: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  has: '0x5b6007546001600160a01b03166129b66129af8661301d565b8484613731565b6001600160a01b0316146129dd57604051638baa579f60e01b815260040160405180910390fd'
  says: at 0x2997 the address recovered at 0x3731 must equal slot 7, else revert InvalidSignature (0x8baa579f)
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: at 0x37eb the recovery is a static call to address 1 that forwards all gas
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  has: '0x5b5f546001600160a01b0316331461175d576040516330cd747160e01b815260040160405180910390fd5b6001600160a01b038716158061177c57506001600160a01b0387163b15155b8061178c575061271061ffff8516115b8061179c575061271061ffff8416115b806117ae57506001600160401b038216155b806117c35750610e106001600160401b038316115b806117d557506001600160401b038116155b806117ea57506101006001600160401b038216115b1561180857604051630adede3160e01b815260040160405180910390fd5b600780546001600160a01b0319166001600160a01b038916908117909155'
  says: at 0x1733 only the owner passes; a zero signer or one with code reverts; then slot 7 takes the new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsel
  selector: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  fn: setSafetyPolicy(address,bool,uint256,uint16,uint16,uint64,uint64)
  says: selector 0x59dc842d, whose dispatcher entry jumps to the body at 0x1733, is setSafetyPolicy's
  for:
  - action
  - evidence-2
- id: gate
  bytecode: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  has: '0x5b600854600160a01b900460ff16156115b257604051630283916360e21b815260040160405180910390fd'
  says: 0x3299, called by execute and the unsigned batch only, reverts (0x0a0e458c) while slot 8 byte 20 is set
  for:
  - what
- id: entry
  bytecode: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  has: '0x5b5f546001600160a01b031633148015906115dd5750335f9081526004602052604090205460ff16155b156115fb5760405163ea8e4eb560e01b815260040160405180910390fd5b600154600160a01b900460ff1615611626576040516313d0ff5960e31b815260040160405180910390fd5b60018054600160a81b900460ff16146116525760405163769dd35360e11b815260040160405180910390fd5b6001805460ff60a81b1916600160a91b17905560405161169990849061167c908790602001614d9c565b60405160208183030381529060405280519060200120848461298d56'
  says: 0x53adb556's body checks owner or operator, not paused, no reentry, then runs the signature routine at 0x298d
  for:
  - what
- id: unpause
  bytecode: '0x20abec2783d090c7b1c1f64048b79898e26f34f7'
  has: '0x5b5f546001600160a01b031633146111a1576040516330cd747160e01b815260040160405180910390fd5b60018054821515600160a01b0260ff60a01b19909116179055'
  says: in setPaused(bool) at 0x1177 only the owner passes, then the paused flag (slot 1, byte 20) takes the argument
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20abec27, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A contract whose signed owner and operator calls need an ECDSA approval from one stored safety
    signer, which the owner replaces with setSafetyPolicy. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration
    notice. At the block it is paused, the signer has no code, and the owner acted on chain earlier, so the path
    is dormant and can reopen. Candidate at bytecode level. The refuter agreed after two reads; no correction by
    the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer check (recover, precompile) and owner-only setSafetyPolicy (setter) hold; paused at the block, as the card says (paused, unpause)"
  claims: "7e1ed5dc522ed5b5cee50e1a850b01f4cf44a6664bf4a54cd01d45568c0efa2a"
related: []
---

## What happens

This contract makes calls for its owner and operators; its safety rule is on, so each needs an ECDSA approval from one stored signer. If that signer's account takes real code, they revert until the owner sets a new signer or lifts the rule. It is paused at the block; the owner can unpause it.

## Evidence

- The [bytecode](https://etherscan.io/address/0x20abec2783d090c7b1c1f64048b79898e26f34f7#code) recovers the approval with ecrecover and reverts unless the result is the stored safety signer.
- `setSafetyPolicy` lets the [owner](https://etherscan.io/address/0x1fb80c820a1e988b56f1bfbc05441e6937458c75) store a new signer; it refuses an account that has any code.
- At the block the safety signer is [0x00c4…014a](https://etherscan.io/address/0x00c4199d1b25060e6907e4190d6046e89b53014a), an account without code; the rule is on and the contract paused.

## Reviewer notes

### Mechanism

From bytecode; names match full signatures. Six entry points (0x53adb556, 0xd5ca44f9, 0x2d224ea5, 0x7a2e463b, 0xfc159e48, 0xfd52f7c1) take a 15-word authorization and a signature; each needs the owner (slot 0) or an operator (mapping 4), not paused (slot 1, byte 20), then 0x298d: the authorization names the caller, the calls' hash, safetyEpoch (slot 11, not zero), the caller's nonce, a deadline and a block window; its EIP-712 digest is recovered at 0x3731 (65 bytes, low s, all gas) and must equal slot 7, else InvalidSignature; an empty answer reverts too. Policy limits (slots 9, 10), operator budget, maxValuePerCall and allowedTargets follow. setSafetyPolicy (0x59dc842d, body 0x1733) is owner-only, refuses a zero signer or one with code, writes slot 7, safetyRequired (slot 8, byte 20) and limits, and adds one to safetyEpoch. acceptOwnership makes the new owner signer and guardian, sets safetyRequired, pauses. execute and the batch 0xb44e11af take no signature and revert while safetyRequired is on (0x3299); four signed entry points have no unsigned form. At the block: owner 0x1fb80c82…8c75; signer 0x00c4199d…014a, not the owner, no code; safetyRequired on; epoch 1; paused, so dormant until the owner calls setPaused(false) (owner-only).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: 0x3731 takes only 65-byte signatures; neither 1626ba7e nor 0b135d3f is in the code; other static calls are balanceOf, token0, token1, getReserves.
- Ruled out: setOperators (old note): it writes slots 4 and 5; slot 7 is written only at 0x1809 (setSafetyPolicy) and 0x1ab8 (acceptOwnership).
- Ruled out: a direct call instead of a signature: the recovered address is never compared with the caller.
- Ruled out: fixed gas: the call to address 1 at 0x3801 forwards all gas.
- Ruled out: later reliance: a signature is checked in the call it authorises.
- Ruled out: proxies: the dossier lists no proxy, copy or dependent; no delegatecall.
- Ruled out: locked funds: withdrawNative (0x0c30) and withdrawToken (0x0b05) check only owner and reentrancy.

### Questions

- Which operators and targets are set? Mappings without a list (slots 4, 6); only logs or calldata of setOperators and setTargets show them. The latest call here (0x1ef8fb53) is a setTargets; with no target allowed, the owner must add one.
- Has a signed call ever run? Each logs topic 0xa1f62cb5d10bd2574dd8c05f747a97e135a9f672091a47a47794476d3e4e8e98; a count to the block would say. The three traced calls show no recovery.
- Unpriced tokens were not read; the card says nothing of holdings.
- Who holds the safety signer's key (0x00c4199d…014a)? Nothing read shows it; the card names no holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
