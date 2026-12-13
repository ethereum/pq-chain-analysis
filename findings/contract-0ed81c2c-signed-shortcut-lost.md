---
id: contract-0ed81c2c-signed-shortcut-lost
format: 2
title: This bridge router's relayed fills stop if its stored signer key takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer key takes real code; the owner can set another signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b#code
  proxy_of:
  copies: 1
  family: "0x34dcd1e55d4e301fed5e7ff45a9ecf01a09fb34cce6090d04a651fed35d10302"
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
action: Have the owner set another signer with 0xdbf53ba7 before the signer key 0x917e...c798 takes real code.
evidence_level: bytecode
checks:
- id: own-dispatch
  selector: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  fn: "setRelayer(address)"
  says: the address runs its own dispatcher (setRelayer), so it is no proxy; it only delegatecalls helpers
  for: [proxy_of, notes]
- id: lib-call
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "732ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b5af4"
  says: the signed entries delegatecall the verifier library 0x2ebd7651
  for: [what, evidence-1]
- id: arg-signer
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "6004541699"
  says: the expected signer passed to the library is slot 4, masked to an address
  for: [what, evidence-1]
- id: lib-recover
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  has: "7f19457468657265756d205369676e6564204d6573736167653a0a3332000000008752601c52603c862061022592909161021f913691610511565b9061057a56"
  says: the library recovers an Ethereum signed message with OpenZeppelin tryRecover
  for: [what, evidence-1]
- id: lib-cmp
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  has: "5b161415"
  says: it compares the recovered address (EQ) with the expected signer and reverts 0x5d3746d2 otherwise
  for: [what, evidence-1]
- id: relayer-gate
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "01600160a01b031633036139e757565b6001600160"
  says: the signed entries first require CALLER to be the relayer in slot 3
  for: [what, notes]
- id: slot-4
  storage: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  slot: "0x4"
  is: "0x000000000000000000000000917edb3fc915409498662c324260b3fe552dc798"
  says: slot 4 holds the signer 0x917e...c798
  for: [what, evidence-2]
- id: slot-3
  storage: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  slot: "0x3"
  is: "0x000000000000000000000000bccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
  says: slot 3, the relayer, is 0xbccb...7b8f
  for: [notes]
- id: signer-code
  code: "0x917edb3fc915409498662c324260b3fe552dc798"
  is: empty
  says: the signer key has no code
  for: [what, evidence-2]
- id: owner-gate
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "6000546001600160a01b0316330361444057"
  says: 0xdbf53ba7 requires CALLER to be slot 0, the owner
  for: [justification, action, evidence-3]
- id: set-signer
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "6001600160a01b0319168217600455"
  says: 0xdbf53ba7 writes the new signer into slot 4
  for: [justification, action, evidence-3]
- id: slot-0
  storage: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  slot: "0x0"
  is: "0x000000000000000000000000bccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
  says: slot 0, the owner, is 0xbccb...7b8f, the same account as the relayer
  for: [evidence-3, notes]
- id: owner-code
  code: "0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
  is: delegation
  says: the owner is an account with an EIP-7702 delegation
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot 4 signer 0x917e (no code) is passed to 0x2ebd7651, which compares it with tryRecover's result; 0xdbf53ba7 is owner-only and writes slot 4"
  claims: "bfdc79a00d34250b88a9f4ee9543ebee0947864d3467015fd9307b3b95462e1b"
related: []
---

## What happens

This cross-chain router accepts its relayer's fills (0xb4bf3d66, 0x36702d8b) only with a signature recovered with ecrecover to the signer stored in slot 4. If that key's account takes real code, fills stop until the owner sets another signer.

## Evidence

- [The router](https://etherscan.io/address/0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da#code) passes slot 4 as the expected signer to its verifier [0x2ebd7651](https://etherscan.io/address/0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b#code), which recovers the signature and compares the two.
- The signer is [0x917e...c798](https://etherscan.io/address/0x917edb3fc915409498662c324260b3fe552dc798), an account without code.
- 0xdbf53ba7, open only to the owner [0xbccb...7b8f](https://etherscan.io/address/0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f) in slot 0, writes a new signer into slot 4.

## Reviewer notes

### Mechanism

The address is no proxy: it runs its own dispatcher and delegatecalls helper libraries. The relayer-only entries 0xb4bf3d66 and 0x36702d8b (CALLER must equal slot 3, else InvalidRelayer) build the fill and delegatecall 0x2ebd7651.0xedb5ec2a with SLOAD(4) as the tenth argument. The library hashes an Ethereum signed message, recovers it with OpenZeppelin tryRecover (ecrecover at pc 0x5fe) and requires the result to equal that argument (pc 0x258), else 0x5d3746d2. 0xdbf53ba7 requires CALLER == SLOAD(0) and writes slot 4; 0x74de32d4 reads it back. Under EIP-8151 a signer with real code recovers nothing and every fill reverts until the owner sets another key.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- Second reading at block 26,590,000: runtime read from the node and matched byte for byte; slots 0, 3 and 4 read; paths checked with a symbolic run over the disassembly from each entry.
- Corrected: proxy_of was the library 0x2ebd7651, which the router only delegatecalls; the pattern was PQ-19, but the signer is a stored key, not the caller.
- Live: no pause guards the two entries; the relayer is the owner's own account.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-10: read the recovery helper and the entry at the block; the compare is against a caller-supplied address with no storage read between. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): compare target (slot 4) and guards read; moved to PQ-17; confirmed.
- 2026-12-11: rebased on #1563's reading; this reading keeps its own dispatcher and slot-4 signer reading over the embedded-implementation reading.
