---
id: contract-3e70b069-dvn-signer-key
format: 2
title: "LayerZero message verifier rests on one key an attacker could forge"
status: confirmed
severity: MEDIUM
justification: "One forged key approves any message; its users can drop it, but no post-quantum verifier exists to switch to."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb19f00e095b1387061d73751c772bba848d196b1"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 21
  last:
impact: funds-loss
action: "Replace this verifier by one that checks a post-quantum signature, and have the applications that list it switch."
evidence_level: onchain
checks:
- id: "recover"
  bytecode: "0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18"
  has: "60015afa15610eb45782516001600160a01b03168015611121578354"
  says: "the code calls ecrecover and loads the stored signer"
  for: [what, evidence-1, justification, notes]
- id: "compare"
  bytecode: "0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18"
  has: "83546001600160a01b03160361110f57"
  says: "a recovered address that differs from the stored signer is refused"
  for: [what, evidence-1, notes]
- id: "signer"
  call: "0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18"
  fn: "signer()(address)"
  is: "0x592bcc953f683c4b0a42b0950af1da18aaff55e3"
  says: "the stored signer"
  for: [what, notes]
- id: "config-dd3e"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000dd3e6cc04168bcfc1acae5e70748618c5b38092b0000000000000000000000000000000000000000000000000000000000007674"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003e70b0695ecd987c7c2a52ca1edc0979355a0d180000000000000000000000000000000000000000000000000000000000000000"
  says: "the ERC-1155 collection, endpoint 30324: 1 verifiers required, 0 of 0 optional ones; this one is required"
  for: [what, justification, notes, whose, evidence-2]
- id: "lib-dd3e"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xdd3e6cc04168bcfc1acae5e70748618c5b38092b", 30324]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "messages from that endpoint come through the library that holds this configuration"
  for: [notes, evidence-2]
- id: "delegate-dd3e"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xdd3e6cc04168bcfc1acae5e70748618c5b38092b"]
  is: "0xb19f00e095b1387061d73751c772bba848d196b1"
  says: "the account that can change the settings of the ERC-1155 collection"
  for: [justification, action, notes, evidence-3]
- id: "drop-dd3e"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000dd3e6cc04168bcfc1acae5e70748618c5b38092b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb19f00e095b1387061d73751c772bba848d196b1"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes, evidence-3]
- id: "drop-other-dd3e"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000dd3e6cc04168bcfc1acae5e70748618c5b38092b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes, evidence-3]
- id: "no-peer"
  call: "0xdd3e6cc04168bcfc1acae5e70748618c5b38092b"
  fn: "peers(uint32)(bytes32)"
  args: [30324]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no sender is set for that endpoint, so no message from it is accepted today"
  for: [what, evidence-2, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ac94-7bcf-754a-9072-ea4a5ab734dd, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has ecrecover and the compare with the slot-0 signer; the one collection requiring it names no sender (peers 0); its delegate's setConfig without it passes"
  claims: "e36dacc4b22dbe2be9f2a5bb4dc06908c32efa3b08a151641098ccdd805ed559"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one ECDSA signer approves packets (0x6c64cbfc, 0x3bf8d626 recover slot 0); a verifier is rated by design, as any app can require it (#5863): MEDIUM"
  claims: "04d8fdc246d305a4443793556eef6f1d484f0373f821d4a0f044e4bd3dc45a80"
related: [contract-3e70b069-rotate-signer-before-migrating]
---

## What happens

This LayerZero verifier approves cross-chain messages on one ECDSA signature. A quantum attacker who derives the key can approve fake ones. One token collection trusts it alone, but accepts no messages today: it names no sender on the other chain. Nothing can be taken until its owner sets one.

## Evidence

- The [code](https://etherscan.io/address/0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18#code) recovers the signer with ecrecover and compares it with the stored one.
- [The collection](https://etherscan.io/address/0xdd3e6cc04168bcfc1acae5e70748618c5b38092b) requires only this verifier for messages from Abstract, and has no sender set there.
- [The owner](https://etherscan.io/address/0xb19f00e095b1387061d73751c772bba848d196b1) of both contracts can drop this verifier by a setter call.

## Reviewer notes

### Mechanism

Unverified code. The packet functions 0x6c64cbfc and 0x3bf8d626 accept a signature by the signer in slot 0, or a call from LayerZero's executor 0x17327273 or its administrators, then call ReceiveUln302.verify and commitVerification. setSigner is owner-only and takes an address, so a new signer is an ECDSA key too.

Rated MEDIUM (exposure rubric, step 3; the census ruling on #5863, 2026-12-27): a verifier is rated by design, since any application can require it with one setting. The collection's owner can drop it by a setter call, but there is no post-quantum verifier to switch to yet.

### Checks

- eth_getCode at block 26,700,000: 4,916 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb19f00e095b1387061d73751c772bba848d196b1
- Sourcify and Etherscan for 0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Applications: the latest UlnConfigSet event per application and chain in LayerZero's two receive libraries that names this verifier, then the settings re-read at the block.
- setConfig was simulated without this verifier, from the controller and from another account.
- value.usd is 0: the collection holds no priced token.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for issue #5279.
- 2026-12-25: confirmed for issue #5302.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on its one collection accepting no messages today, and use never changes a rating.
