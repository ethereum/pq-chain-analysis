---
id: plantoid-4073e38f-fixed-signer
format: 2
title: Plantoid reveals stop if its plantoid key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Supporters send the plantoid key's signature and cannot make it vouch; no function replaces the key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x4073e38f71b2612580e9e381031b0c38b3b4c27e"
  name: "Plantoid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4073e38f71b2612580e9e381031b0c38b3b4c27e#code
  proxy_of: "0x580fdc17a820e3c0d17fbcd1137483c5332fceb6"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98"
value:
  usd: 514
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the plantoid key a plain account or EIP-7702 delegation; moving it to real code ends reveals for good.
evidence_level: source
checks:
- id: verify
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 523
  has: require(_verify(_digest, _signature, plantoidAddress), "Not signer");
  says: revealContent requires a signature recovered to plantoidAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 564
  has: return data.toEthSignedMessageHash().recover(signature) == account;
  says: the check is ECDSA recovery only
  for:
  - evidence-1
  - what
- id: init
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  lines:
  - 85
  - 94
  has: plantoidAddress = _plantoid;
  says: init, run once, sets plantoidAddress
  for:
  - action
  - justification
  - what
- id: decl
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 53
  has: address public plantoidAddress;
  says: plantoidAddress is a plain storage variable with no setter
  for:
  - justification
  - what
- id: who-sends
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  lines:
  - 510
  - 514
  has: ) external {
  says: revealContent is external; whoever holds the signature sends it
  for:
  - what
  - justification
  - notes
- id: clone
  bytecode: '0x4073e38f71b2612580e9e381031b0c38b3b4c27e'
  has: 363d3d373d3d3d363d73580fdc17a820e3c0d17fbcd1137483c5332fceb6
  says: the address is an EIP-1167 clone of 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6, fixed in its code
  for:
  - evidence-2
  - what
- id: signer
  call: '0x4073e38f71b2612580e9e381031b0c38b3b4c27e'
  fn: plantoidAddress()(address)
  is: '0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98'
  says: the plantoid key at the block
  for:
  - evidence-2
  - what
- id: eoa
  code: '0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98'
  is: empty
  says: the plantoid key's account at the block
  for:
  - evidence-2
  - action
- id: keynonce
  nonce: '0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98'
  is: 54
  says: the plantoid key has sent 54 transactions
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- plantoid-ffe18b42-fixed-signer
---

## What happens

This Plantoid reveals a supporter NFT's content only with an ECDSA signature from its plantoid key, set once at initialisation. If that key's account takes real code, supporters lose the reveal and cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [revealContent](https://repo.sourcify.dev/contracts/full_match/1/0x580fdc17a820e3c0d17fbcd1137483c5332fceb6/) requires a signature recovered to plantoidAddress.
- [This clone](https://etherscan.io/address/0x4073e38f71b2612580e9e381031b0c38b3b4c27e) runs that code; its plantoid key [0x7e6c...ab98](https://etherscan.io/address/0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98) has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of the Plantoid template 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6, the code of the card plantoid-ffe18b42-fixed-signer. revealContent (Plantoid.sol 510-528) needs the token minted and not yet revealed, hashes tokenId, URI and this address, and requires _verify to recover plantoidAddress (line 523) with OpenZeppelin ECDSA. plantoidAddress is written only in init (line 94), which runs once. At the block it is 0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98 (empty, nonce 54). Supporters send the key's signature and lose the reveal when it is refused; they cannot make it vouch, and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98
- Sourcify and Routescan for 0x4073e38f71b2612580e9e381031b0c38b3b4c27e: not verified
- Sourcify for 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6: verified, name Plantoid
- value at block 26,690,000: 0.34 ETH + 0 priced tokens = $514
- Not read: how many minted tokens are still unrevealed.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of plantoid-ffe18b42-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
