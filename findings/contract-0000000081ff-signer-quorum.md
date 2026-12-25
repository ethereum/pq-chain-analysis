---
id: contract-0000000081ff-signer-quorum
format: 2
title: "BridgeCore accepts messages on five guardians' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys fake any message; the owner can install new guardians, not a new scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  name: "BridgeCore"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x0000000081ff515989f2bed4c88ebc0aeba8d535#code"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the contracts that trust it to one that checks post-quantum guardian signatures."
evidence_level: source
checks:
- id: "ecrec"
  bytecode: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  has: "6020604051602081039080840390855afa"
  says: "the code calls the ECDSA precompile with a staticcall forwarding all gas"
  for:
  - evidence-1
  - what
- id: "update"
  selector: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  fn: "updateGuardianSet(address[])"
  says: "the code has updateGuardianSet to install a new guardian set"
  for:
  - evidence-1
  - justification
  - action
- id: "owner"
  call: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  fn: "owner()(address)"
  is: "0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279"
  says: "the owner is set to a live address"
  for:
  - evidence-1
  - justification
  - action
- id: "set0"
  call: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  data: "0xfb3ac7a10000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000785e717a23e3aef423490d52e0593c433e6113a6000000000000000000000000f0a3fb5712638876a797071af79686b92b62758e000000000000000000000000443ff4f453c3bdcfe7eb136fc6a1b7958380348c000000000000000000000000941b1278cedb40fca8fa487ff2b8328a651dd26c000000000000000000000000f644409d1e29ab897482e06c0071165df53e4904"
  says: "guardian set 0 holds five addresses"
  for:
  - what
- id: "src-recover"
  source: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  file: "src/BridgeCore.sol"
  lines: [125, 127]
  has: "if (signer == address(0) || signer != set.keys[sig.guardianIndex]) {"
  says: "each signature must recover to the guardian at its index"
  for:
  - evidence-1
  - what
  - name
- id: "src-quorum"
  source: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  file: "src/BridgeCore.sol"
  lines: [143, 145]
  has: "return (numGuardians * 2) / 3 + 1;"
  says: "a message needs more than two thirds of the guardians"
  for:
  - evidence-1
  - what
- id: "src-rotate"
  source: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  file: "src/BridgeCore.sol"
  line: 156
  has: "function updateGuardianSet(address[] calldata newGuardians) external onlyOwner {"
  says: "only the owner installs a new guardian set"
  for:
  - evidence-1
  - justification
  - action
- id: "set-index"
  call: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  fn: "currentGuardianSetIndex()(uint32)"
  is: "0"
  says: "the first guardian set is still the current one"
  for:
  - notes
- id: "owner-live"
  nonce: "0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279"
  min: 25
  says: "the owner key has sent 25 transactions"
  for:
  - notes
  - justification
- id: "no-messages"
  logs: "0x0000000081ff515989f2bed4c88ebc0aeba8d535"
  topic: "0x0a99704d1a25d2df2d73fd17c45637883fd591f4b9d51d109ae0d98ddbf3ec7d"
  from: 25640898
  count: 0
  says: "no message was published through it from its deployment to the block"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: parseAndVerifyVAA (src/BridgeCore.sol 125-127) needs two thirds of the five stored guardians; owner alone rotates; no message published since deployment"
  claims: "241cc4d05e817dc14a3101e370950e7b40a97d0f67237d4ccc956de43d85594a"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: parseAndVerifyVAA (src/BridgeCore.sol 125-127) needs two thirds of the five stored guardians; owner alone rotates; no message published since deployment"
  claims: "156d158c2393ef463868af89e7abacd5b8929e0d5265f0abb3e83874a8833d27"
related:
- bridgecore-00000000-rotate-signer-before-migrating
---

## What happens

This contract publishes messages and accepts those that enough of its five guardians have signed with ECDSA. A quantum attacker who derives those keys can fake a message to every contract that trusts it.

## Evidence

- The [verified source](https://etherscan.io/address/0x0000000081ff515989f2bed4c88ebc0aeba8d535#code) needs two thirds of the guardians' ECDSA signatures; its owner alone replaces the guardian set.

## Reviewer notes

### Mechanism

A Wormhole-style core: publishMessage (0xce29e0af) emits LogMessagePublished for its caller; a VM-parsing view (0x600b9aa6) hashes the body and recovers each signature with a staticcall to the precompile (all gas forwarded), comparing it with the set the message names, which must not be past its expiry. updateGuardianSet (0x66800950) is owner-only (Ownable, error 0x118cdaa7) and installs a new set, giving the old one a one-day grace period. owner() is an EOA. Rated MEDIUM (exposure rubric, step 3): the contracts that trust it have to switch to a new one. At the block the first set of five guardians is in force with no expiry, so the check is live; the owner is a key account that has sent transactions. No message has been published through it since deployment.

### Checks

- eth_getCode at block 26,700,000: 8,254 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279
- Routescan for 0x0000000081ff515989f2bed4c88ebc0aeba8d535: verified, name BridgeCore
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: its source is now verified, so the name and code fields follow it; the guardian set, the owner and its use read at the block; MEDIUM kept (exposure rubric, step 3: the contracts that trust it move to a new one).