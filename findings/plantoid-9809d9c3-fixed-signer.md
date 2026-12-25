---
id: plantoid-9809d9c3-fixed-signer
format: 2
title: Plantoid reveals stop if its plantoid key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Supporters send the plantoid key's signature and cannot make it vouch; no function replaces the key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x9809d9c367fa49297c4b1f8e57a13a310b00cdc1"
  name: "Plantoid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9809d9c367fa49297c4b1f8e57a13a310b00cdc1#code
  proxy_of: "0x580fdc17a820e3c0d17fbcd1137483c5332fceb6"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98"
value:
  usd: 2
  whose: mixed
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
  bytecode: '0x9809d9c367fa49297c4b1f8e57a13a310b00cdc1'
  has: 363d3d373d3d3d363d73580fdc17a820e3c0d17fbcd1137483c5332fceb6
  says: the address is an EIP-1167 clone of 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6, fixed in its code
  for:
  - evidence-2
  - what
- id: signer
  call: '0x9809d9c367fa49297c4b1f8e57a13a310b00cdc1'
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
- id: money
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  lines: [333, 340]
  has: "withdrawableBalances[artist] += _toParentOrArtist;"
  says: "deposits go to the artist, the parent and the proposer supporters vote for"
  for: [whose]
- id: mint
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 540
  has: "if (msg.value >= depositThreshold) {"
  says: "a new deposit mints a new unrevealed token"
  for: [what, notes]
- id: minted
  call: '0x9809d9c367fa49297c4b1f8e57a13a310b00cdc1'
  fn: totalSupply()(uint256)
  is: 0
  says: "no token is minted yet"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Key written once in init. No token is minted yet; new deposits mint more. Supporters send the reveal and lose it. ETH: supporters' deposits owed to artist, parent and proposer."
  claims: "1708878f10b876247f0497424361466c1fbee5190d6c08c26518584a8a5b7573"
related:
- plantoid-ffe18b42-fixed-signer
---

## What happens

This Plantoid reveals a supporter NFT's content only with an ECDSA signature from its plantoid key, set once at initialisation. If that key's account takes real code, supporters lose the reveal and cannot make it vouch. No token exists yet; each new deposit mints one that needs it.

## Evidence

- [revealContent](https://repo.sourcify.dev/contracts/full_match/1/0x580fdc17a820e3c0d17fbcd1137483c5332fceb6/) requires a signature recovered to plantoidAddress.
- [This clone](https://etherscan.io/address/0x9809d9c367fa49297c4b1f8e57a13a310b00cdc1) runs that code; its plantoid key [0x7e6c...ab98](https://etherscan.io/address/0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98) has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of the Plantoid template 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6, the code of the card plantoid-ffe18b42-fixed-signer. revealContent (Plantoid.sol 510-528) needs the token minted and not yet revealed, hashes tokenId, URI and this address, and requires _verify to recover plantoidAddress (line 523) with OpenZeppelin ECDSA. plantoidAddress is written only in init (line 94), which runs once. At the block it is 0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98 (empty, nonce 54). Supporters send the key's signature and lose the reveal when it is refused; they cannot make it vouch, and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98
- Sourcify and Routescan for 0x9809d9c367fa49297c4b1f8e57a13a310b00cdc1: not verified
- Sourcify for 0x580fdc17a820e3c0d17fbcd1137483c5332fceb6: verified, name Plantoid
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $2
- Path: open. No token is minted yet at the block; a deposit of 0.01 ETH or more mints another. With no token there is no reveal to run.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of plantoid-ffe18b42-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5109), who read the code and the plantoid key; no token is minted yet.
