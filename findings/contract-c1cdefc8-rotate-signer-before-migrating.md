---
id: contract-c1cdefc8-rotate-signer-before-migrating
format: 2
title: Bridge claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  code: bytecode
  code_url: https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code
  copies: 3
  family: acb7896bfbccd2a0ec2f451339187340
  upgradeable: 'no'
  admin: '0xe0b64251d79266840e8ba147c788f13f4891553e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new claim signer with the owner's setter before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: compare
  bytecode: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  has: 6003549091506001600160a01b03808316911614610
  says: the recovered address is compared with the address stored in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  has: 70496e76616c6964207369676e6174757265
  says: the code holds the revert reason Invalid signature
  for:
  - what
- id: signer
  storage: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  slot: '0x3'
  is: '0x0000000000000000000000000fbeae1baf3fa83b31659d4380ff9b3c7c73cb06'
  says: the stored signer at the block
  for:
  - evidence-1
- id: signer-eoa
  code: '0x0fbeae1baf3fa83b31659d4380ff9b3c7c73cb06'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: mint-caller
  bytecode: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  has: 63b3ec9c0f60e01b815233
  says: the claim calls mintForBrdg with the caller as the recipient
  for:
  - what
  - whose
- id: setter
  bytecode: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  has: 5f546001600160a01b03163314610b3a5760405162461bcd60e51b815260040161042590611543565b600380546001600160a01b0319166001600160a01b0392909216919091179055
  says: a function checks that the caller is the owner in slot 0 and writes a new address to slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  says: the dispatcher sends selector 0x9132a622 to the setter's entry
  bytecode: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  has: 639132a622146102e7
  for:
  - action
- id: owner
  storage: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  slot: '0x0'
  is: '0x000000000000000000000000e0b64251d79266840e8ba147c788f13f4891553e'
  says: the owner at the block is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xe0b64251d79266840e8ba147c788f13f4891553e'
  is: 95
  says: the owner account has sent 95 transactions
  for:
  - action
- id: no-1271
  selector: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 call
  for:
  - notes
- id: no-1271-legacy
  selector: '0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1cdefc8r, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge-claim contract: mints when an ECDSA signature from the signer in slot 3 matches,
    no ERC-1271 path, all gas; the owner (a live account with only a 7702 delegation) can replace the signer with
    0x9132a622. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed.
    Candidate on bytecode evidence; use and project are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "acd17baa6b834c4a7930b0e9984e1e584e21f51573666fc506d98172de249c74"
related: []
---

## What happens

This contract mints bridged tokens to the caller when an ECDSA signature from one stored signer key matches the claim. If that signer's account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code) compares the recovered address with the stored signer and reverts with "Invalid signature" otherwise.
- An owner-only function of the [code](https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code) replaces the stored signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler as a lead. Selector 0x14efeae0 (id, token, amount, signature) hashes the id, token, caller and amount, adds the Ethereum signed-message prefix, recovers the signer with OpenZeppelin tryRecover (the precompile gets all remaining gas), compares it with the address in slot 3 and reverts with "Invalid signature" when they differ. It then marks the hash used and calls token.mintForBrdg(caller, amount). Selector 0x9132a622 at 0xb11 checks that the caller is the owner in slot 0 and writes slot 3. At the block slot 3 holds 0x0fbeae1baf3fa83b31659d4380ff9b3c7c73cb06 (no code, nonce 0) and slot 0 holds 0xe0b64251d79266840e8ba147c788f13f4891553e, an account with an EIP-7702 delegation and nonce 95.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile is given all remaining gas (GAS before STATICCALL).
- Ruled out: the family's replay 0x67835ae59254e525a1ad94d572f4eb2e9657f6788dc09d4e0e7c83180cd3caf1 calls 0x2de561c1d89b737213f2b2152c8942ebc97d0ba3, whose code hash (0x0a1ba8c2…) differs from this address's; its failure under EIP-8151 alone (out of gas at the sender's limit of 216,750) concerns that address, not this one.
- Ruled out: an unset or already-migrated key: the stored signer has no code and the owner is live (nonce 95, an EIP-7702 delegation).

### Questions

- Is this address in use? It was deployed at block 24,505,320 and the dossier lists no call in the 90 days to the block; its token registry 0xa14519bdd011dd9621698e34c51180aa21d62a96 returns nothing for token 0xb47883a1f7d43006897ad071469ff62c752e0000. Which tokens does the registry list, and does any token let this address call mintForBrdg? (needs logs)
- Who holds the signer key 0x0fbeae1baf3fa83b31659d4380ff9b3c7c73cb06, and which project runs this bridge? The code is unverified and no check names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
