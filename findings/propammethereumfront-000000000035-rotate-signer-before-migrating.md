---
id: propammethereumfront-000000000035-rotate-signer-before-migrating
format: 2
title: "Market makers' signed quotes would stop if a maker key took real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a maker key's account takes real code; the pool's operator can bind another key by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x000000000035d750d1f69a9849e8a976f25c01ef"
  name: "PropAMMEthereumFront"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000000000035d750d1f69a9849e8a976f25c01ef#code
  proxy_of: "0xe8d3160d0254c9c7cb39780d8dae17aed4f49814"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7b97c2cfd814f03af3da7d793ad9aafd3dea1b47"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Bind a fresh maker key with bindListing before the current maker key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  file: "src/propamm/libraries/PropAMMKeys.sol"
  line: 79
  has: "k == uint160(recover2098(h, bytes32(sig[0:32]), bytes32(sig[32:64])))"
  says: "a maker's post counts only if ECDSA recovers the listing's maker key"
  for: [what, evidence-1, justification, notes]
- id: quote
  source: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  file: "src/propamm/PropAMMLandingRegistry.sol"
  line: 901
  has: "if (!PropAMMKeys.isMaker(id, e, signer)) {"
  says: "a firm quote counts only from that key too"
  for: [what, evidence-1, notes]
- id: none
  source: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  file: "src/propamm/libraries/PropAMMKeys.sol"
  line: 79
  has: "return k != 0 &&"
  says: "with no maker key bound, no post counts"
  for: [what, notes]
- id: no-1271
  bytecode: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, justification, notes]
- id: bind
  source: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  file: "src/propamm/PropAMMLandingRegistry.sol"
  line: 380
  has: "$.makerKeys[PropAMMKeys.keyId(listing, e)] = uint160(key);"
  says: "bindListing writes the maker key of the next epoch"
  for: [evidence-2, justification, action, notes]
- id: operator
  source: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  file: "src/propamm/PropAMMLandingRegistry.sol"
  line: 363
  has: "if ((!birth && msg.sender != operator) || operator != address(uint160(d.w0))) revert Unauthorized();"
  says: "only the pool's operator calls it, and must be the desk's cold key"
  for: [evidence-2, justification, notes]
- id: makerkeys
  logs: "0x000000000035d750d1f69a9849e8a976f25c01ef"
  topic: "0x71407d6ec750d3356aac9b347654fe603f2f2888e15adca034aa4a6c5a69bfd8"
  from: 26475536
  to: 26732540
  count: 0
  says: "no maker key has been bound here"
  for: [what, notes]
- id: desk
  call: "0x000000000035d750d1f69a9849e8a976f25c01ef"
  fn: "deskOf(uint32)(uint256,address,address)"
  args: [1]
  is: [1193954068772333874976386450732418156885243870403, "0x16cf03574781081b3a1e47919cf9fbedcd0cc1ee", "0x8c1fd9d392b9ac879795fa4f4a16a615075597dd"]
  says: "one desk is open; its cold key is 0xd122c089"
  for: [notes]
- id: landing
  bytecode: "0xe8d3160d0254c9c7cb39780d8dae17aed4f49814"
  has: "ebaa93deb22598882534ca2540aa9b136f48f100"
  says: "the proxy's code hands these functions to the code cited"
  for: [what, notes]
- id: logic
  storage: "0x000000000035d750d1f69a9849e8a976f25c01ef"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000e8d3160d0254c9c7cb39780d8dae17aed4f49814"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: upgrade
  call: "0x000000000035d750d1f69a9849e8a976f25c01ef"
  data: "0x48c0ac6c000000000000000000000000e8d3160d0254c9c7cb39780d8dae17aed4f49814982e5fe9a51bcc9007af34186821dbe25670a283a87292c3e6986949c9d96f7a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7b97c2cfd814f03af3da7d793ad9aafd3dea1b47"
  is: "0x"
  says: "the owner can replace the code"
  for: [upgradeable, notes]
- id: upgrade-other
  call: "0x000000000035d750d1f69a9849e8a976f25c01ef"
  data: "0x48c0ac6c000000000000000000000000e8d3160d0254c9c7cb39780d8dae17aed4f49814982e5fe9a51bcc9007af34186821dbe25670a283a87292c3e6986949c9d96f7a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: owner
  call: "0x000000000035d750d1f69a9849e8a976f25c01ef"
  fn: "owner()(address)"
  is: "0x7b97c2cfd814f03af3da7d793ad9aafd3dea1b47"
  says: "the owner"
  for: [admin, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyPost and firm quotes need ECDSA to recover the listing's maker key; the pool's operator can bind another by bindListing (direct call); slot names the cited code; INFORMATIONAL fits."
  claims: "78f85d9e73fdf11f0d7e13cf79ded6e33d4d53b1aed0e05a86fc68a7bbbd9c16"
related: []
---

## What happens

Makers on this exchange post depth and firm quotes that count only when ECDSA recovers their listing's maker key. If that key's account takes real code, its posts and quotes are refused until the pool's operator binds another; an EIP-7702 delegation keeps working. No maker key is bound yet.

## Evidence

- verifyPost in [the code](https://etherscan.io/address/0xebaa93deb22598882534ca2540aa9b136f48f100#code) accepts a post only when ECDSA recovers the maker key of the listing's epoch.
- bindListing in [the same code](https://etherscan.io/address/0xebaa93deb22598882534ca2540aa9b136f48f100#code) names the next key; only the pool's operator calls it, by a direct call.

## Reviewer notes

### Mechanism

The front is a proxy of 0xe8d3160d0254c9c7cb39780d8dae17aed4f49814, which hands these functions to 0xebaa93deb22598882534ca2540aa9b136f48f100. verifyPost (PropAMMKeys.sol, line 79) and the firm quotes (PropAMMLandingRegistry.sol, line 901) recover the signer and compare it with the maker key stored for the listing and its epoch. Under EIP-8151 a key with real code recovers to nothing. bindListing (line 334) writes the next epoch's key and asks only that the caller be the pool's operator, who must be the desk's cold key.

### Checks

- eth_getCode at block 26,732,540: 203 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xe8d3160d0254c9c7cb39780d8dae17aed4f49814
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x000000000035d750d1f69a9849e8a976f25c01ef: verified, name ERC1967Proxy
- Etherscan for 0xe8d3160d0254c9c7cb39780d8dae17aed4f49814: verified, name PropAMMEthereumFront
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The implementation has an entry of its own, `contract-e8d3160d-rotate-signer-before-migrating`; the desk and the listings exist only here.
- Dormant and not closed: four price sources and one desk are set up. No maker key was bound up to the block.
- Not read here: the desk's separate contract, which checks words signed by the desk's word key.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
