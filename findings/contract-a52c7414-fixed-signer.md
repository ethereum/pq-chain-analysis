---
id: contract-a52c7414-fixed-signer
format: 2
title: "Payouts stop once the one signing key's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "If the key takes real code, payers can't send a payout and can't make it vouch; nothing replaces it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0xa52c7414840efc3c530d06813685856a9f578c7b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa52c7414840efc3c530d06813685856a9f578c7b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code, or deploy a replacement with a new signer first."
evidence_level: bytecode
checks:
- id: "key"
  bytecode: "0xa52c7414840efc3c530d06813685856a9f578c7b"
  has: "7f000000000000000000000000f22e2ed6481b93cdfc295cf50d70d72af2393939"
  says: "the signer's address stands in the code"
  for: [what, evidence-1, justification, action]
- id: "key-plain"
  code: "0xf22e2ed6481b93cdfc295cf50d70d72af2393939"
  is: empty
  says: "it is an account with no code today"
  for: [what, action, notes]
- id: "no-setter"
  selector: "0xa52c7414840efc3c530d06813685856a9f578c7b"
  fn: "setSigner(address)"
  absent: true
  says: "the code has no setSigner"
  for: [what, evidence-2, justification, notes]
- id: "no-owner"
  selector: "0xa52c7414840efc3c530d06813685856a9f578c7b"
  fn: "owner()"
  absent: true
  says: "the code has no owner"
  for: [what, evidence-2, justification, notes]
- id: "no-1271"
  selector: "0xa52c7414840efc3c530d06813685856a9f578c7b"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code has no question to a signer with code"
  for: [what, evidence-2, justification, notes]
- id: "name"
  bytecode: "0xa52c7414840efc3c530d06813685856a9f578c7b"
  has: "4c4149544d41205061796f757473"
  says: "the signed messages carry the name LAITMA Payouts"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL with unfixed: third-party holds: the key is constant in the code, only the payout stops (nothing locked), and the payer can't make the signer vouch; same as ~1,000 sibling cards."
  claims: "2c761e5c029e33d29f2fe77e5f257f7e5fa05a9b8c533c903c90fcd7d3331f93"
related: []
---

## What happens

This contract splits a payment among recipients once one key, fixed in its code, has signed the payout with ECDSA. If that account takes real code its signatures are refused. The payer can't make it vouch, and nothing in the code replaces the key. Nothing is held here: only the payout is lost.

## Evidence

- [The code](https://etherscan.io/address/0xa52c7414840efc3c530d06813685856a9f578c7b#code) compares the recovered signer with one constant address.
- [It has no owner](https://etherscan.io/address/0xa52c7414840efc3c530d06813685856a9f578c7b#code), no setter and no ERC-1271 question; its one storage write marks a payout as paid.

## Reviewer notes

### Mechanism

Unverified code, 5,161 bytes, read as bytecode. Two functions (0xc355c3df in ETH, 0x06551ebc in a token) mark an id as paid, recover an EIP-712 signature under the name LAITMA Payouts and require it to equal 0xf22e2ed6481b93cdfc295cf50d70d72af2393939, then pay the recipients from what the caller sends. The key stands in the code twice. The one SSTORE is the paid mark, so no call replaces the signer: unfixed third-party (patterns.md, PQ-17). A payer can still pay the recipients directly.

INFORMATIONAL: it breaks only if the key's holder gives its account real code, and nothing is locked.

### Checks

- eth_getCode at block 26,726,400: 5,161 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,726,400: no answer
- Sourcify and Etherscan for 0xa52c7414840efc3c530d06813685856a9f578c7b: not verified
- value at block 26,726,400: 0.00 ETH + 0 priced tokens = $0
- What the signature covers was read only as far as the compare; the entry claims no more.
- It had no transaction and held nothing at the block.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: filed for #5973.
