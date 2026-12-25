---
id: claimable-08e856f5-entry-by-own-signature-only
format: 2
title: Collectors cannot claim a portrait if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the minter sends claim, so a collector whose account takes real code cannot vouch; it loses
  only the mint.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  name: Claimable
  code: verified
  code_url: https://etherscan.io/address/0x08e856f59ae6405769ee1ac097274a822872b10b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3d6652c2bbdfca12df695adc71daaa7a570f98d2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell collectors to claim before their account takes real code, or ask the owner to enable openMint.
evidence_level: source
checks:
- id: claim
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  line: 52
  has: function claim(address to, bytes calldata signature) external {
  says: claim is the signed mint entry point
  for:
  - evidence-1
  - what
- id: minter
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  line: 54
  has: require(_msgSender() == minterAddress, "only minter");
  says: only the minter address can call claim
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  line: 55
  has: require(totalSupply() < maxSupply, "max supply reached");
  says: claim mints only while supply is below maxSupply
  for:
  - evidence-2
- id: rec
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  line: 59
  has: address signer = data.toEthSignedMessageHash().recover(signature);
  says: claim recovers the signer from the signed recipient hash
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - what
- id: cmp
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  line: 60
  has: require(to == signer, "invalid signature");
  says: the recovered signer must equal the recipient
  for:
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  line: 63
  has: mint(to);
  says: claim mints one token to the recipient
  for:
  - evidence-2
- id: openmint
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  lines:
  - 66
  - 68
  has: require(openMintEnabled, "not enabled");
  says: openMint needs openMintEnabled
  for:
  - action
  - evidence-3
  - what
- id: setopen
  source: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  file: project:/contracts/Claimable.sol
  lines:
  - 48
  - 50
  has: function setOpenMint(bool enabled) external onlyOwner {
  says: the owner can enable openMint
  for:
  - evidence-3
- id: state
  storage: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  slot: '0xa'
  is: '0x0000000000000000000000007267102670de56a21a1c0cd545e037121e84b7e4'
  says: slot 10 holds minterAddress 0x7267102670de56a21a1c0cd545e037121e84b7e4 and openMintEnabled false
  for:
  - evidence-3
  - what
- id: total
  call: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  fn: totalSupply()(uint256)
  args: []
  is: '5359'
  says: 5,359 tokens are minted at the block
  for:
  - notes
- id: max
  call: '0x08e856f59ae6405769ee1ac097274a822872b10b'
  fn: maxSupply()(uint256)
  args: []
  is: '10000'
  says: maxSupply is 10,000
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08e856f5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claimable, verified source: claim is limited to minterAddress (msg.sender == minter), recovers the
    signer with ECDSA and requires it to equal the recipient; the collector only loses the chance to claim; openMint
    is disabled at the block (minter holds the minter role, maxSupply 10,000, totalSupply 5,359). PQ-21 INFORMATIONAL,
    impact liveness, unfixed no-vouch: only the minter sends claim, so a collector whose account takes real code
    cannot vouch. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is minter-only and requires ecrecover to equal the recipient; openMint is disabled; checks pass."
  claims: "734ebf5f6fe2e8b0600c8a4143473c471ddb8c2a3f24afea1c0cbbd55142b9f5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The minter sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "c61b46102358e05f03de00cc344c8c60f7fa2562928f6bd148d8a2a9f2271189"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minter shows only the minter calls claim and nothing on the mint path pays it: a set party, no-vouch holds"
  claims: "c61b46102358e05f03de00cc344c8c60f7fa2562928f6bd148d8a2a9f2271189"
related: []
---

## What happens

A collector signs a message that the minter uses to mint it one portrait. claim recovers the signer with ECDSA and requires it to equal the recipient; only the minter sends it. A collector whose account takes real code cannot vouch and loses the mint; openMint is disabled.

## Evidence

- [claim](https://etherscan.io/address/0x08e856f59ae6405769ee1ac097274a822872b10b#code) requires msg.sender to be minterAddress and recovers the recipient from the signature.
- [claim](https://etherscan.io/address/0x08e856f59ae6405769ee1ac097274a822872b10b#code) requires to == signer and mints one NFT to the recipient while supply is below maxSupply.
- [openMint](https://etherscan.io/address/0x08e856f59ae6405769ee1ac097274a822872b10b#code) is disabled at the block; setOpenMint can enable it.

## Reviewer notes

### Mechanism

claim requires _msgSender() == minterAddress and totalSupply() < maxSupply (5,359 of 10,000 at the block). It hashes keccak256(abi.encodePacked(to)), recovers signer = data.toEthSignedMessageHash().recover(signature), which reaches ecrecover, requires to == signer, and mints one token to `to`. Storage slot 10 holds minterAddress 0x7267102670de56a21a1c0cd545e037121e84b7e4 in its low 20 bytes and openMintEnabled = false in byte 20. openMint requires openMintEnabled, so it is off at the block while the owner can enable it with setOpenMint. Only the minter can send claim, which mints to the collector and pays the minter nothing, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct claim by the collector: openMint is disabled at the block and only the owner can enable it.
- Ruled out: No funds are held at the address; the loss is the mint.
- Ruled out: State at the block: totalSupply 5,359 is below maxSupply 10,000 and the minter address is set.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's sender ruling of 2026-12-23: the minter sends the call and earns nothing, so it stays no-vouch.
