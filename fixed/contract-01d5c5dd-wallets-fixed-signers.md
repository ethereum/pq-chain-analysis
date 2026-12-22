---
id: contract-01d5c5dd-wallets-fixed-signers
format: 2
title: Four-signature wallet cannot replace a signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the wallet has no function to replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  code: bytecode
  code_url: https://etherscan.io/address/0x01d5c5dd546f10af4c3199578a52c7141f6ea017#code
  copies: 34
  family: bb948b52df81b62e0cc555ff2ce93ab9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: 'Signers: move anything sent to this wallet to one with replaceable signers before moving your accounts
  to real code.'
evidence_level: bytecode
checks:
- id: only-fn
  bytecode: '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  has: 60003560e01c8063187a3b2d1461002e57610029565b
  says: the dispatcher compares a single selector, 0x187a3b2d, and sends everything else to revert or stop
  for:
  - action
  - evidence-1
  - justification
  - what
- id: four
  bytecode: '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  has: 60005b600481101561
  says: the signature loop runs for i from 0 while i < 4
  for:
  - evidence-1
  - what
- id: lookup
  bytecode: '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  has: 6001600160a01b0381166000908152602081905260409020549091508061024957
  says: the recovered address is looked up in the mapping at slot 0 and a zero entry reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dup
  bytecode: '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  has: 223ab83634b1b0ba329039b4b3b732b9
  says: the code carries the 'Duplicate signer' revert, so the four signers must differ
  for:
  - what
- id: recover
  bytecode: '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'signatures are recovered with ECDSA and a zero result reverts ''ECDSA: invalid signature'''
  for:
  - action
  - justification
  - what
- id: nonce
  storage: '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the wallet''s nonce is 1: it has run one signed call'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01d5c5dd546f10af4c3199578a52c7141f6ea017'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-01d5c5dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty; the card should tell the team to move anything sent to this wallet to one
    with replaceable signers before any signer moves its account to code (the card was edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified four-signature wallet with one function: a call runs only when four different signers
    from a list stored at deployment sign it with ECDSA, and nothing can change the list, so a signer whose account
    takes real code stops counting for good. Moved from signed-shortcut-lost to wallets-fixed-signers (PQ-17, INFORMATIONAL);
    a candidate on bytecode evidence with its questions on the list and the key holders. Reader correction after
    the refuter: the empty action now tells the signers to move anything sent to the wallet before migrating.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing bytecode or storage check: the wallet runs a call only with ECDSA signatures from four distinct listed signers, and its only function cannot change the list, so a signer that moves to real code stops counting for good. It breaks only if a signer migrates: a migration notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "186e61237a6cb02d3149681b310e1fbdce30014bda25976c9d342292f54dabf9"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet runs a call only when four different signers from its stored list sign it with ECDSA. Its one function cannot change the list, so a signer whose account takes real code stops counting for good. It holds no ETH and has run one call.

## Evidence

- The [wallet's code](https://etherscan.io/address/0x01d5c5dd546f10af4c3199578a52c7141f6ea017#code) checks four ECDSA signatures against a stored signer list and has no function to change it.

## Reviewer notes

### Mechanism

Unverified code (3,780 bytes, solc 0.7.4). The dispatcher compares one selector, 0x187a3b2d; empty calldata stops (accepts ETH), anything else reverts. The function takes four (v, r, s) signatures, a target, a value and call data. It hashes the call, then for i < 4 recovers each signature with ECDSA (OpenZeppelin style: a zero result reverts 'ECDSA: invalid signature'), loads the recovered address's entry in the mapping at slot 0, reverts if it is zero, and reverts if its bit is already set ('Duplicate signer'). It then emits an event, increments the nonce in slot 1 and calls the target with the value, reverting 'Unsuccessful call' on failure. Nothing in the code writes slot 0's mapping after deployment: there is no other selector, no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT. Under EIP-8151 a signer whose account has real code recovers to zero and the call reverts; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: the row's earlier placement from a Nouns governance template: the code here is a four-signature wallet with one function, not that template.
- Ruled out: an ERC-1271 or direct-call path for a signer with code: the only selector is the signed one, and the code makes no call other than ecrecover and the final call to the target.
- Ruled out: a setter or upgrade: one selector, no DELEGATECALL, no SELFDESTRUCT; the mapping at slot 0 is written only at deployment.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL with GAS forwarded.

### Questions

- Which addresses does the signer mapping at slot 0 hold, how many are there, and does any already have real code? The one executed call's event (topic 0x52e6e3a7e260e449ea37377b28b18c91d2f9d9379dcfb1da3b2426c3674bda7e) lists the four signers that signed; reading it needs logs.
- Who holds the signer keys, so that an action can be addressed to them, and does the wallet hold unpriced tokens?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
