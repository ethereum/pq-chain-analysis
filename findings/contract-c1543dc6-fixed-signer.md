---
id: contract-c1543dc6-fixed-signer
format: 2
title: This relayer refuses users' orders if its fixed order signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, callers lose the order and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc1543dc6eaae3d49197dc651947f8c4804751a0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep signer 0x24dd...1e4a free of real code while this relayer is in use; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: getter
  call: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  fn: "signer()(address)"
  is: "0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a"
  says: "signer() returns 0x24dd...1e4a"
  for: [what, evidence-1]
- id: handler
  call: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  fn: "handler()(address)"
  is: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  says: "handler() returns 0x0ed8...f0da"
  for: [notes]
- id: entry
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "6304639662"
  says: "the dispatcher routes the payable entry point 0x04639662"
  for: [what, notes]
- id: entry2
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "633401a350"
  says: "and the payable entry point 0x3401a350"
  for: [what, notes]
- id: prec
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "60015afa"
  says: "it calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1]
- id: cmp
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "7f00000000000000000000000024ddc509b501570267bfe8b81b15d0a50ebb1e4a6001600160a01b039081169116141590503861062656"
  says: "the recovered address is compared with the constant 0x24dd...1e4a and the result goes to the branch at 0x626"
  for: [what, evidence-1, justification, action, notes]
- id: branch
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "5b5061072057"
  says: "which jumps to 0x720 when they differ"
  for: [evidence-1, notes]
- id: rev
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "5b8751638baa579f60e01b81528690fd"
  says: "0x720 reverts with InvalidSignature() (0x8baa579f)"
  for: [evidence-1, notes]
- id: pull
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "6323b872dd"
  says: "the code calls transferFrom, which the entry points use to take the caller's tokens"
  for: [evidence-2, whose, notes]
- id: signer-code
  code: "0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a"
  is: empty
  says: "the signer has no code at the block, so its ECDSA key signs"
  for: [action, notes]
- id: signer-nonce
  nonce: "0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a"
  is: 0
  says: "the signer has sent 0 transactions"
  for: [notes]
- id: "who-sends"
  call: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  data: "0x046396620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x0819bdcd"
  says: "an account with no role gets as far as the order's own checks (SignatureExpired): any account can bring an order"
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: both payable entry points revert InvalidSignature() unless the recovered address is the fixed signer; no twin; the signer has no code, so the path is live."
  claims: "2a03711400e21a3f774e8736c2f52a0fe3383134fe03df7095419ca8b3b54cb7"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer; the entry points pull tokens and call the handler in one call, so a refused order reverts whole. Bytecode reading is backed by a node run reaching the order checks."
  claims: "12abc748b65cf3ced3eca4f7beff037e88870d5b5faaad09a5bf7a86a71009e6"
related: []
---

## What happens

A relayer. Its two payable entry points take the caller's tokens and pass an order to a handler only when the address ecrecover returns equals the fixed signer 0x24dd...1e4a. If that account takes real code, every order is refused until a new deployment. Callers cannot make it vouch.

## Evidence

- The [runtime](https://etherscan.io/address/0xc1543dc6eaae3d49197dc651947f8c4804751a0a#code) compares the address ecrecover returns with the constant 0x24dd...1e4a and reverts with InvalidSignature() when they differ.
- The [entry points](https://etherscan.io/address/0xc1543dc6eaae3d49197dc651947f8c4804751a0a#code) take the caller's tokens with transferFrom in the same call, so the contract holds nothing between orders.

## Reviewer notes

### Mechanism

The payable entry points 0x04639662 and 0x3401a350 decode an order tuple, set a reentrancy flag, build an EIP-712 digest and recover a signer with ecrecover (0xc08). The address is compared with the constant 0x24dd...1e4a (0x731-0x767); a difference reaches the branch at 0x626, which jumps to 0x720 and reverts with InvalidSignature(). With a valid signature the call takes the caller's tokens with transferFrom and calls the handler 0x0ed8...f0da. The signer is an immutable that no function sets. The flow was followed by executing the code on a local EVM with ecrecover answering the signer and then another address. Amended text: callers need the key's signature and lose the order when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- eth_getCode at block 26,590,000: 4,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xc1543dc6eaae3d49197dc651947f8c4804751a0a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Direct twin looked for and not found: the only non-view functions are the two signed entry points.
- Path state: only a reentrancy flag guards the entry points; no pause flag or stored switch.
- Path state at the block: the signer 0x24dd...1e4a has no code (a key that has never sent a transaction is presumed live), so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading for #1528; comparison and its revert read in the bytecode, no direct twin, rated INFORMATIONAL as a migration notice.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
