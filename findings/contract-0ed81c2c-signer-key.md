---
id: contract-0ed81c2c-signer-key
format: 2
title: "Cross-chain router checks fills with one ECDSA signer key"
status: confirmed
severity: LOW
justification: "A forged signer key passes one of two checks; only the relayer's own account can send fills."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on fills in the next router."
evidence_level: bytecode
checks:
- id: "arg-signer"
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "6004541699"
  says: "the expected signer passed to the library is slot 4, masked to an address"
  for:
  - evidence-1
  - what
- id: "lib-recover"
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  has: "7f19457468657265756d205369676e6564204d6573736167653a0a3332000000008752601c52603c862061022592909161021f913691610511565b9061057a56"
  says: "the library recovers an Ethereum signed message with OpenZeppelin tryRecover"
  for:
  - evidence-1
- id: "lib-cmp"
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  has: "5b161415"
  says: "it compares the recovered address (EQ) with the expected signer and reverts 0x5d3746d2 otherwise"
  for:
  - evidence-1
  - what
- id: "owner-gate"
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "6000546001600160a01b0316330361444057"
  says: "0xdbf53ba7 requires CALLER to be slot 0, the owner"
  for:
  - evidence-2
- id: "set-signer"
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "6001600160a01b0319168217600455"
  says: "0xdbf53ba7 writes the new signer into slot 4"
  for:
  - evidence-2
  - justification
  - action
- id: "slot-0"
  storage: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  slot: "0x0"
  is: "0x000000000000000000000000bccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
  says: "slot 0, the owner, is 0xbccb...7b8f, the same account as the relayer"
  for:
  - evidence-2
  - justification
  - action
- id: "relayer-gate"
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "01600160a01b031633036139e757565b6001600160"
  says: "the signed entries first require CALLER to be the relayer in slot 3"
  for:
  - what
- id: "slot-4"
  storage: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  slot: "0x4"
  is: "0x000000000000000000000000917edb3fc915409498662c324260b3fe552dc798"
  says: "slot 4 holds the signer 0x917e...c798"
  for:
  - what
- id: "owner-now"
  call: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  fn: "owner()(address)"
  is: "0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "own-dispatch"
  selector: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  fn: "setRelayer(address)"
  says: "the address runs its own dispatcher (setRelayer), so it is no proxy; it only delegatecalls helpers"
  for:
  - notes
  - justification
- id: "lib-call"
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "732ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b5af4"
  says: "the signed entries delegatecall the verifier library 0x2ebd7651"
  for:
  - notes
  - justification
- id: "slot-3"
  storage: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  slot: "0x3"
  is: "0x000000000000000000000000bccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
  says: "slot 3, the relayer, is 0xbccb...7b8f"
  for:
  - notes
  - justification
- id: "signer-code"
  code: "0x917edb3fc915409498662c324260b3fe552dc798"
  is: "empty"
  says: "the signer key has no code"
  for:
  - notes
  - justification
- id: "owner-code"
  code: "0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
  is: "delegation"
  says: "the owner is an account with an EIP-7702 delegation"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed entries require the relayer as caller and the slot-4 signer through tryRecover; codeless signer, delegated owner-relayer"
  claims: "c0c46c80429f95c68baf7c370ae9ced8e5423e53af7b561433b2aa4117c06a09"
related:
- contract-0ed81c2c-signed-shortcut-lost
---

## What happens

This router accepts fills only from its relayer, and only with one stored signer's ECDSA signature. A quantum attacker who derives the signer's key passes that second check, but still needs the relayer's account to send a fill.

## Evidence

- [The router](https://etherscan.io/address/0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da#code) passes slot 4 as the expected signer to its verifier [0x2ebd7651](https://etherscan.io/address/0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b#code), which recovers the signature and compares the two.
- 0xdbf53ba7, open only to the owner [0xbccb...7b8f](https://etherscan.io/address/0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f) in slot 0, writes a new signer into slot 4.

## Reviewer notes

### Mechanism

The library hashes an Ethereum signed message, recovers it with OpenZeppelin tryRecover (ecrecover at pc 0x5fe) and requires the result to equal that argument (pc 0x258), else 0x5d3746d2. 0xdbf53ba7 requires CALLER == SLOAD(0) and writes slot 4; 0x74de32d4 reads it back. Rated LOW (exposure rubric): the signature is a second check on fills that only the relayer can send. The path is live at the block: the signer key has no code, and the relayer, the same account as the owner, holds an EIP-7702 delegation and keeps its key; only it sends fills.

### Checks

- eth_getCode at block 26,700,000: 23,312 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f
- Sourcify and Etherscan for 0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer, the relayer and the owner read at the block; LOW kept (exposure rubric, step 3: the signature is a second check on fills only the relayer sends).