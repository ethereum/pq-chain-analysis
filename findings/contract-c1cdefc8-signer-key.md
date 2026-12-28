---
id: contract-c1cdefc8-signer-key
format: 2
title: "Bridge mints tokens on one stored key's forgeable ECDSA signature"
status: confirmed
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
- id: "mint-ss"
  call: "0x023c49c66cbe43f1e7d16ccfcb31d81aa3e6fe2c"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  is: "0x"
  says: "mintForBrdg on token ss succeeds from this bridge"
  for: [what, evidence-3, notes]
- id: "mint-ss-stranger"
  call: "0x023c49c66cbe43f1e7d16ccfcb31d81aa3e6fe2c"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Only connectfun pool"
  says: "mintForBrdg on token ss reverts from a stranger"
  for: [notes]
- id: "mint-cc"
  call: "0x02d2915a1ca5e7231ffbf1a475caf3b9aa714bcd"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  is: "0x"
  says: "mintForBrdg on token cc succeeds from this bridge"
  for: [what, evidence-3, notes]
- id: "mint-cc-stranger"
  call: "0x02d2915a1ca5e7231ffbf1a475caf3b9aa714bcd"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Only connectfun pool"
  says: "mintForBrdg on token cc reverts from a stranger"
  for: [notes]
- id: "mint-new"
  call: "0x7670feb2bfc7927f60bcd3ce59b4dc59cd26104b"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  is: "0x"
  says: "mintForBrdg on token new succeeds from this bridge"
  for: [what, evidence-3, notes]
- id: "mint-new-stranger"
  call: "0x7670feb2bfc7927f60bcd3ce59b4dc59cd26104b"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Only connectfun pool"
  says: "mintForBrdg on token new reverts from a stranger"
  for: [notes]
- id: "mint-ot"
  call: "0x9c5df4f88ee7db244f105a95a71980ec30745e14"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  is: "0x"
  says: "mintForBrdg on token ot succeeds from this bridge"
  for: [what, evidence-3, notes]
- id: "mint-ot-stranger"
  call: "0x9c5df4f88ee7db244f105a95a71980ec30745e14"
  data: "0xb3ec9c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Only connectfun pool"
  says: "mintForBrdg on token ot reverts from a stranger"
  for: [notes]
- id: "bridge-deploy-log"
  logs: "0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8"
  topic: "0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0"
  from: 24505320
  count: 1
  says: "the bridge only log is OwnershipTransferred in deployment block 24,505,320"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5284, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the claim path recovers one stored ECDSA signer, mintForBrdg on the four factory tokens succeeds from this bridge and reverts for a stranger, and the bridge's only log is from its deployment block 24,505,320, so the path is unused, not closed. The other card at this address is PQ-17, a different issue."
  claims: "39eb4201bb1b3e8242fa430bee54ff826324dea23ce84094f98492254c3a1f36"
related:
- contract-c1cdefc8-rotate-signer-before-migrating
---

## What happens

This contract mints bridged tokens to a caller whose claim one stored key signed with ECDSA. A quantum attacker who derives that key can mint any amount to itself and dilute every holder. Four tokens grant it the mint right, and it has no log after deployment, so the path is unused, not closed.

## Evidence

- The [code](https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code) compares the recovered address with the stored signer and reverts with "Invalid signature" otherwise.
- An owner-only function of the [code](https://etherscan.io/address/0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8#code) replaces the stored signer.
- Four tokens deployed by the [factory](https://etherscan.io/address/0xa14519bdd011dd9621698e34c51180aa21d62a96) ([ss](https://etherscan.io/address/0x023c49c66cbe43f1e7d16ccfcb31d81aa3e6fe2c), [cc](https://etherscan.io/address/0x02d2915a1ca5e7231ffbf1a475caf3b9aa714bcd), [new](https://etherscan.io/address/0x7670feb2bfc7927f60bcd3ce59b4dc59cd26104b), [ot](https://etherscan.io/address/0x9c5df4f88ee7db244f105a95a71980ec30745e14)) accept mintForBrdg from this bridge and refuse a stranger.

## Reviewer notes

### Mechanism

Unverified code. 0x14efeae0 (id, token, amount, signature) hashes the id, the token, the caller and the amount, recovers the signer with OpenZeppelin ECDSA, compares it with the address in slot 3, marks the hash used and mints. An owner-only function replaces the signer. No proxy. Factory 0xa14519bdd011dd9621698e34c51180aa21d62a96 deployed 0x023c49c6 (ss), 0x02d2915a (cc), 0x7670feb2 (new) and 0x9c5df4f8 (ot). mintForBrdg on each succeeds from this bridge and reverts "Only connectfun pool" from a stranger. Those four tokens grant this address the mint right. The bridge has no logs after deployment block 24,505,320, so the path is unused, not closed. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can replace the key meanwhile.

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
- 2026-12-25: confirmed for #5284 by siriusthemaster:reader-5284 (Grok). Four tokens grant this address mintForBrdg. The bridge has no logs after deployment block 24,505,320, so the signed mint is unused, not closed. MEDIUM kept.
