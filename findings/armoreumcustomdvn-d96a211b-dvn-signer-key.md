---
id: armoreumcustomdvn-d96a211b-dvn-signer-key
format: 2
title: "LayerZero message verifier rests on one key an attacker could forge"
status: confirmed
severity: MEDIUM
justification: 'The key forges approvals for three applications; their owner can switch only once a post-quantum verifier exists.'
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd96a211b07e9d38d26ad4c3dbb8437182fa37946"
  name: "ArmoreumCustomDVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd96a211b07e9d38d26ad4c3dbb8437182fa37946#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x690090681bb5bdecd3fc06157dc4d9e1651efe31"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 46
  last:
impact: funds-loss
action: "Replace this verifier by one that checks a post-quantum signature, and have the applications that list it switch."
evidence_level: onchain
checks:
- id: "recover"
  source: "0xd96a211b07e9d38d26ad4c3dbb8437182fa37946"
  file: "contracts/bridge/ArmoreumCustomDVN.sol"
  lines: [226, 227]
  has: "if (recoveredSigner != attestationSigner) revert InvalidAttestationSigner(recoveredSigner);"
  says: "the recovered address must be the stored signer"
  for: [what, evidence-1, justification, notes]
- id: "signer"
  call: "0xd96a211b07e9d38d26ad4c3dbb8437182fa37946"
  fn: "attestationSigner()(address)"
  is: "0x690090681bb5bdecd3fc06157dc4d9e1651efe31"
  says: "the stored signer, which is the owner's account"
  for: [what, notes]
- id: "operator"
  call: "0xd96a211b07e9d38d26ad4c3dbb8437182fa37946"
  fn: "operator()(address)"
  is: "0x4beff2f7f49bb1cc34e8472c6d3ed66ec496af44"
  says: "only this contract may submit a signed approval"
  for: [what, notes]
- id: "config-0001"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000000185b9ff1bae2df2e9bd105785078e8cbe859100000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d96a211b07e9d38d26ad4c3dbb8437182fa379460000000000000000000000000000000000000000000000000000000000000000"
  says: "application 0x000185b9, endpoint 30416: 1 verifiers required, 0 of 0 optional ones; this one is required"
  for: [what, justification, notes, whose, evidence-2]
- id: "lib-0001"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x000185b9ff1bae2df2e9bd105785078e8cbe8591", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "messages from that endpoint come through the library that holds this configuration"
  for: [notes, evidence-2]
- id: "delegate-0001"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x000185b9ff1bae2df2e9bd105785078e8cbe8591"]
  is: "0x690090681bb5bdecd3fc06157dc4d9e1651efe31"
  says: "the account that can change the settings of application 0x000185b9"
  for: [justification, action, notes, evidence-3]
- id: "drop-0001"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000000185b9ff1bae2df2e9bd105785078e8cbe8591000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x690090681bb5bdecd3fc06157dc4d9e1651efe31"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes, evidence-3]
- id: "drop-other-0001"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000000185b9ff1bae2df2e9bd105785078e8cbe8591000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes, evidence-3]
- id: "delegate-12ed"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x12ed7508ec4c215276f0261d60ff5fa70e61aaba"]
  is: "0x690090681bb5bdecd3fc06157dc4d9e1651efe31"
  says: "the account that can change its settings"
  for: [evidence-3, notes, justification]
- id: "delegate-c4f3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc4f3fe37f36fe3a71a9aa1ac0107d672a8b22d7f"]
  is: "0x690090681bb5bdecd3fc06157dc4d9e1651efe31"
  says: "the account that can change its settings"
  for: [evidence-3, notes, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover at ArmoreumCustomDVN.sol 226-227; all three applications require it alone and answer to 0x69009068, whose setConfig without it passes"
  claims: "7fd995c945cfbf8f2a49187e17c86f9c67de3e9c90e5313f8d83111be8de0fc2"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Single ECDSA signer equals the owner/controller of 3 applications; the owner can drop this verifier by setConfig (checked, other refused), but only for another ECDSA verifier: MEDIUM follows."
  claims: "2ea5aa3ead216c0d9a9e3e7c7068963ea01098bf7161f73a0f8602a49e7142fc"
related: [contract-d96a211b-rotate-signer-before-migrating]
---

## What happens

This LayerZero verifier approves cross-chain messages on one ECDSA signature. Three applications of the same owner trust it alone. A quantum attacker who derives the key holds the owner account too, and could reopen the closed routes and approve fake messages.

## Evidence

- [verifyPacket](https://etherscan.io/address/0xd96a211b07e9d38d26ad4c3dbb8437182fa37946#code) recovers the attester with ECDSA and refuses any signature but the stored signer's.
- [Application 0x0001…8591](https://etherscan.io/address/0x000185b9ff1bae2df2e9bd105785078e8cbe8591) requires only this verifier for messages from Robinhood Chain.
- [The owner](https://etherscan.io/address/0x690090681bb5bdecd3fc06157dc4d9e1651efe31), who is also the signer, controls all three applications and can drop this verifier by a setter call.

## Reviewer notes

### Mechanism

verifyPacket (lines 190-234) is open only to the operator contract 0x4beff2f7 and needs a route the owner has switched on; all routes were off when the migration notice was written. The signer, the owner of the verifier and the controller of the applications 0x12ed7508, 0x000185b9 and 0xc4f3fe37 are one account, 0x69009068. So the key opens everything here, with or without the signature check.

Rated MEDIUM (exposure rubric, step 3): one account can drop this verifier from every application that needs it by a setter call. The other verifiers it can name today check ECDSA too, so one that checks a post-quantum signature has to be built first.

### Checks

- eth_getCode at block 26,700,000: 6,265 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x690090681bb5bdecd3fc06157dc4d9e1651efe31
- Sourcify for 0xd96a211b07e9d38d26ad4c3dbb8437182fa37946: verified, name ArmoreumCustomDVN
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Applications: the latest UlnConfigSet event per application and chain in LayerZero's two receive libraries that names this verifier, then the settings re-read at the block.
- setConfig was simulated without this verifier, from the controller and from another account.
- value.usd is 0: the applications hold no priced token.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for issue #5279.
- 2026-12-25: confirmed for issue #5302.
- 2026-12-26: LOW to MEDIUM: no post-quantum verifier exists yet to switch to (the owner on LayerZero, 2026-12-26, #209).
