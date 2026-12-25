---
id: bridge-fc7f6bee-signer-quorum
format: 2
title: "HASHI bridge pays out on three of four peers' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Forged peer keys pay out all deposits; the peers can sign a migration to a new bridge contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the peers sign a migration to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "hashi"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 10
  has: "Provides functionality of the HASHI bridge"
  says: "the verified source calls itself the HASHI bridge"
  for: [what]
- id: "ecrecover"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 329
  has: "address res = ecrecover(simple_hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "peer"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 301
  has: "if (isPeer[recoveredAddress] != true || _uniqueAddresses[recoveredAddress] == true) {"
  says: "a recovered address counts only if it is a stored peer and not repeated"
  for: [evidence-1, what, justification, action]
- id: "need"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 292
  has: "uint256 needSigs = peersCount - (peersCount - 1) / 3;"
  says: "the quorum is peersCount minus a third of (peersCount - 1)"
  for: [evidence-1, what]
- id: "ret"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 316
  has: "return count >= needSigs;"
  says: "the check passes only when the distinct peers reach the quorum"
  for: [evidence-1, what]
- id: "count"
  call: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  fn: "peersCount()(uint256)"
  is: 4
  says: "4 peers at the block, so 3 signatures are needed"
  for: [what]
- id: "payout"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  lines: [257, 270]
  has: "coin.safeTransfer(to, amount);"
  says: "receiveByEthereumAssetAddress pays out tokens after checkSignatures"
  for: [what]
- id: "add"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  lines: [185, 197]
  has: "addPeer(newPeerAddress);"
  says: "addPeerByPeer adds a peer after checkSignatures passes"
  for: [evidence-2]
- id: "remove"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  lines: [218, 230]
  has: "removePeer(peerAddress);"
  says: "removePeerByPeer removes a peer after checkSignatures passes"
  for: [evidence-2]
- id: "addpeer"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 340
  has: "isPeer[newAddress] = true;"
  says: "addPeer stores the new peer"
  for: [evidence-2]
- id: "rmpeer"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 347
  has: "isPeer[peerAddress] = false;"
  says: "removePeer clears the old peer"
  for: [evidence-2]
- id: "noowner"
  call: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner() function"
  for: [notes]
- id: "open-submit"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  lines: [246, 255]
  has: ") external shouldBeInitialized {"
  says: "receiveByEthereumAssetAddress has no caller check"
  for: [what]
- id: "migrate"
  source: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  file: "Bridge/Bridge.sol"
  line: 141
  has: "token.safeTransfer(newContractAddress, token.balanceOf(address(this)));"
  says: "shutDownAndMigrate sends everything to a new bridge contract that three peers sign for"
  for: [justification, action, notes]
- id: "migrate-open"
  storage: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  slot: "0x0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the bridge is initialized and no migration has started, so that path is open"
  for: [justification, notes]
- id: "peer-1"
  call: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  fn: "isPeer(address)(bool)"
  args: ["0xac77b5d37b9652aae31ed1c0349673834196ac80"]
  is: true
  says: "0xac77b5… is one of the four peers"
  for: [what, notes]
- id: "peer-2"
  call: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  fn: "isPeer(address)(bool)"
  args: ["0x09ad1ea95d73f357889a01ff2fc8541c593ca9e9"]
  is: true
  says: "0x09ad1e… is one of the four peers"
  for: [what, notes]
- id: "peer-3"
  call: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  fn: "isPeer(address)(bool)"
  args: ["0x079f635b7fb989d5b7883720747a46d5f591f56d"]
  is: true
  says: "0x079f63… is one of the four peers"
  for: [what, notes]
- id: "peer-4"
  call: "0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6"
  fn: "isPeer(address)(bool)"
  args: ["0xc1f8bf6c46f16075220d6ad238d5435ec97d337f"]
  is: true
  says: "0xc1f8bf… is one of the four peers"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridge-fc7f6bee-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens it holds when three of its four peers sign with ECDSA. Anyone sends the call. A quantum attacker who derives three peer keys can sign payouts of everything deposited to any address.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6#code) recovers each signature with ecrecover, counts distinct peers and needs all but a third of them.
- [addPeerByPeer and removePeerByPeer](https://etherscan.io/address/0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6#code) change the peer set when that same quorum signs.

## Reviewer notes

### Mechanism

receiveByEthereumAssetAddress (246-272) and the mint path call checkSignatures (282-317): peersCount - (peersCount - 1) / 3 signatures, three here, each recovered with ecrecover and required to be a peer, none twice. addPeerByPeer, removePeerByPeer, prepareForMigration and shutDownAndMigrate take the same signatures. The contract has no owner and no proxy. It is initialized; no call to it was found up to block 26.7 million. Three peers can sign prepareForMigration and shutDownAndMigrate, which move all tokens to a new contract. The four peer accounts have sent no transaction, which a signing-only key never needs to; nothing shows them gone. Rated MEDIUM (exposure rubric): forging the signers takes what the contract holds or can release, and the signers can bring a new check.

### Checks

- eth_getCode at block 26,700,000: 7,709 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an owner path: owner() doesn't answer.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): three of four peers, whose keys are presumed live, can sign a migration to a new contract.
