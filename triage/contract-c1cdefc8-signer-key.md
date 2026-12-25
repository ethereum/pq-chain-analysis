---
id: contract-c1cdefc8-signer-key
format: 2
title: "Bridge mints tokens on one stored key's forgeable ECDSA signature"
status: candidate
severity: MEDIUM
justification: "One forged key mints without limit; the owner can replace the signer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe0b64251d79266840e8ba147c788f13f4891553e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum signature on claims."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for: [what, justification, action]
- id: "compare"
  bytecode: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  has: "6003549091506001600160a01b03808316911614610"
  says: "the recovered address is compared with the address stored in slot 3"
  for: [evidence-1, what, justification, action]
- id: "invalid"
  bytecode: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  has: "70496e76616c6964207369676e6174757265"
  says: "the code holds the revert reason Invalid signature"
  for: [what]
- id: "signer"
  storage: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  slot: "0x3"
  is: "0x0000000000000000000000000fbeae1baf3fa83b31659d4380ff9b3c7c73cb06"
  says: "the stored signer at the block"
  for: [evidence-1]
- id: "mint-caller"
  bytecode: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  has: "63b3ec9c0f60e01b815233"
  says: "the claim calls mintForBrdg with the caller as the recipient"
  for: [what, whose]
- id: "setter"
  bytecode: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  has: "5f546001600160a01b03163314610b3a5760405162461bcd60e51b815260040161042590611543565b600380546001600160a01b0319166001600160a01b0392909216919091179055"
  says: "a function checks that the caller is the owner in slot 0 and writes a new address to slot 3"
  for: [evidence-2, what, justification]
- id: "setter-sel"
  says: "the dispatcher sends selector 0x9132a622 to the setter's entry"
  bytecode: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  has: "639132a622146102e7"
  for: [justification]
- id: "owner"
  storage: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  slot: "0x0"
  is: "0x000000000000000000000000e0b64251d79266840e8ba147c788f13f4891553e"
  says: "the owner at the block is set"
  for: [evidence-2, what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-c1cdefc8-rotate-signer-before-migrating
---

## What happens

This contract mints bridged tokens to a caller whose claim one stored key signed with ECDSA. A quantum attacker who derives that key can mint any amount to itself and dilute every holder.

## Evidence

- The [code](https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code) compares the recovered address with the stored signer and reverts with "Invalid signature" otherwise.
- An owner-only function of the [code](https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code) replaces the stored signer.

## Reviewer notes

### Mechanism

Unverified code. 0x14efeae0 (id, token, amount, signature) hashes the id, the token, the caller and the amount, recovers the signer with OpenZeppelin ECDSA, compares it with the address in slot 3, marks the hash used and mints. An owner-only function replaces the signer. No proxy. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can replace the key meanwhile.

### Checks

- eth_getCode at block 26,700,000: 5,918 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe0b64251d79266840e8ba147c788f13f4891553e
- Sourcify and Etherscan for 0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: replaying a claim: its hash is marked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read for #5237 (skylenet): left a candidate; no token is shown to let this contract mint.

### Questions

- Which token lets this contract mint? The claim calls mintForBrdg on the token the caller names, so the path is open only for a token that grants this address that right. An index of the chain's logs shows this address only in its deployment block, 24,505,320, with no claim since. Until such a token is named and checked, whether the signed mint is live, dormant or closed is not established.
