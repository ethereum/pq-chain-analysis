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
  name: null
  project:
  label:
  code: "bytecode"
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
evidence_level: bytecode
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Guardian signatures are recovered by ecrecover against the current set, and only the owner updates the set with keys of the same kind; the fix is the trusting contracts switching, so MEDIUM holds."
  claims: "6f75814e8c385d620f3ff58ef79cb3f852bfd8455e697148ac9e2f9f0c728ca7"
related:
- bridgecore-00000000-rotate-signer-before-migrating
---

## What happens

This contract publishes messages and accepts those that enough of its five guardians have signed with ECDSA. A quantum attacker who derives those keys can fake a message to every contract that trusts it.

## Evidence

- [Code](https://etherscan.io/address/0x0000000081ff515989f2bed4c88ebc0aeba8d535#code) calls the ECDSA precompile and has updateGuardianSet, callable by its owner.

## Reviewer notes

### Mechanism

Verified source; the checks read its bytecode. A Wormhole-style core: publishMessage (0xce29e0af) emits LogMessagePublished for any sender; a VM-parsing view (0x600b9aa6) hashes the body and recovers each signature with a staticcall to the precompile (all gas forwarded), comparing it with guardianSet(currentGuardianSetIndex). updateGuardianSet (0x66800950) is owner-only (Ownable, error 0x118cdaa7) and installs a new set, giving the old one a one-day grace period. owner() is an EOA. Rated MEDIUM (exposure rubric, step 3): the contracts that trust it have to switch to a new one.

### Checks

- eth_getCode at block 26,700,000: 8,254 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279
- Sourcify and Etherscan (a Similar Match only) for 0x0000000081ff515989f2bed4c88ebc0aeba8d535: not verified; Etherscan shows only a Similar Match of 0x1234567878bfc637d796e1146e153f836178db11, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5272), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); the rating holds under R1/R2 (the owner, 2026-12-25).
