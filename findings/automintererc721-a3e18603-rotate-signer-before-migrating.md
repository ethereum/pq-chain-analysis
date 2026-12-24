---
id: automintererc721-a3e18603-rotate-signer-before-migrating
format: 2
title: NFT sale passes stop if its fixed pass signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer's account takes real code; nothing replaces that key, and minters cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xa3e18603c312e37d56e7d75132f80795aa4b787d"
  name: "AutoMinterERC721"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa3e18603c312e37d56e7d75132f80795aa4b787d#code
  proxy_of: "0xec863202b54cc8d5937b2071e9f3a0d509d335a2"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xeb976ed722104c65bff55fb8d45f42ad8dc04993"
value:
  usd: 152
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Sign passes with the owner key, and rotate it with transferOwnership, before the stored pass signer's account takes
  real code.
evidence_level: source
checks:
- id: clonetarget
  bytecode: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  has: 363d3d373d3d3d363d73ec863202b54cc8d5937b2071e9f3a0d509d335a2
  says: the address is an EIP-1167 clone of 0xec863202b54cc8d5937b2071e9f3a0d509d335a2, fixed in its code
  for:
  - evidence-2
  - notes
- id: recover1
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: contracts/AutoMinterERC721.sol
  lines:
  - 138
  - 147
  has: require(signer == owner() || signer == whiteListSignerAddress
  says: mintWithSignature takes the pass as calldata and requires its signer to be the owner or the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: contracts/AutoMinterERC721.sol
  lines:
  - 177
  - 189
  has: require(signer == owner() || signer == whiteListSignerAddress
  says: mintWithSignature takes the pass as calldata and requires its signer to be the owner or the stored signer
  for:
  - notes
- id: init
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: contracts/AutoMinterERC721.sol
  line: 78
  has: whiteListSignerAddress = whiteListSignerAddress_;
  says: initialize, the creation entry, writes the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 68
  - 70
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership to another key
  for:
  - action
  - justification
- id: owner
  call: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  fn: owner()(address)
  is: '0xeb976ed722104c65bff55fb8d45f42ad8dc04993'
  says: the owner at the read
  for:
  - action
  - notes
- id: ownercode
  code: '0xeb976ed722104c65bff55fb8d45f42ad8dc04993'
  is: empty
  says: the owner's account at the read
  for:
  - notes
- id: passsigner
  storage: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  slot: 208
  is: '0x0000000000000000000000003abc05ec409c74236cd7519e1edb327f3c0a5a55'
  says: the stored pass signer, in the slot the parent card's layout gives it
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x3abc05ec409c74236cd7519e1edb327f3c0a5a55'
  is: empty
  says: the stored signer's account has no code
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x3abc05ec409c74236cd7519e1edb327f3c0a5a55'
  is: 0
  says: the stored signer has sent 0 transactions
  for:
  - notes
- id: remaining
  call: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  fn: remaining()(uint256)
  is: 5554
  says: 5554 mints remain, so the signed path is open
  for:
  - what
  - notes
- id: sweep
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: contracts/AutoMinterERC721.sol
  line: 344
  has: function transferBalance(address payable to, uint256 ammount) onlyOwner() public
  says: the only ETH exit is the owner-only transferBalance, so the ETH held is sale proceeds
  for:
  - whose
- id: open
  call: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  data: '0x79b905830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ba502392b4361448c4c0ce85542c111cf0cf8a5ee428c606de97012aa91041cb4fdbbbd2df632bd02b9de8d462f4ef2658158f4dc760b924386b23a50108e3c41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa3e18603c312e37d56e7d75132f80795aa4b787d':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000d0': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0x'
  says: "with a test key as the stored signer, a pass it signed mints"
  for: [what, evidence-1, justification]
- id: wrong-signer
  call: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  data: '0x79b905830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ba502392b4361448c4c0ce85542c111cf0cf8a5ee428c606de97012aa91041cb4fdbbbd2df632bd02b9de8d462f4ef2658158f4dc760b924386b23a50108e3c41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'The signature provided does not match'
  says: "the same pass is refused with the real signer stored"
  for: [evidence-1, justification]
- id: public
  call: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  fn: isPublicMintingEnabled()(bool)
  is: true
  says: "public minting is open"
  for: [what, notes]
- id: fee
  call: '0xa3e18603c312e37d56e7d75132f80795aa4b787d'
  fn: mintFee()(uint256)
  is: '100000000000000000'
  says: "a public mint costs 0.1 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: No setter for the stored signer. With a test signer stored a pass mints; with the real one it reverts. 5554 mints remain. Public mint open, owner can close it. Minter sends and loses."
  claims: "d827f26221a253f24b48d9e6de592f6a6cf514f183d7d8a8d511fe2d7d1628a5"
related:
- automintererc721-4ec4f9ab-rotate-signer-before-migrating
---

## What happens

This NFT sale clones AutoMinter code. A mint with a pass needs a signature of the owner or of a signer fixed at setup. If that signer's account takes real code, its passes revert: the minter sends the call and cannot make the key vouch. Public minting is open at 0.1 ETH; the owner can close it.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xec863202b54cc8d5937b2071e9f3a0d509d335a2#code) requires the pass signer to be the owner or a signer that initialize writes once.
- [This clone](https://etherscan.io/address/0xa3e18603c312e37d56e7d75132f80795aa4b787d) runs that code; its stored pass signer, [0x3abc...5a55](https://etherscan.io/address/0x3abc05ec409c74236cd7519e1edb327f3c0a5a55), has no code, and 5,554 mints remain.

## Reviewer notes

### Mechanism

EIP-1167 clone of AutoMinterERC721 0xec863202b54cc8d5937b2071e9f3a0d509d335a2 (verified), the code of the card automintererc721-4ec4f9ab-rotate-signer-before-migrating. mintWithSignature recovers the pass signer with OpenZeppelin ECDSA.recover and requires owner() or whiteListSignerAddress; the latter is private, written only in initialize, with no setter, and the clone has no upgrade path. At the block the stored signer (slot 208) is 0x3abc05ec409c74236cd7519e1edb327f3c0a5a55 (no code, nonce 0), the owner is 0xeb976ed722104c65bff55fb8d45f42ad8dc04993 (no code, nonce 2), and remaining() is 5554, so passes still mint. The minter sends the call and loses the mint when the check fails; only the signer's own code could vouch and it does not run there, and no direct call replaces that key: unfixed third-party. The owner key rotates with transferOwnership.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xec863202b54cc8d5937b2071e9f3a0d509d335a2 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xeb976ed722104c65bff55fb8d45f42ad8dc04993
- Sourcify and Routescan for 0xa3e18603c312e37d56e7d75132f80795aa4b787d: not verified
- Sourcify for 0xec863202b54cc8d5937b2071e9f3a0d509d335a2: verified, name AutoMinterERC721
- value at block 26,690,000: 0.10 ETH + 0 priced tokens = $152
- Ruled out: an ERC-1271 path: the check compares the recovered address only.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the precompile with all remaining gas.
- Path: open. With a test key in slot 208, a pass it signed mints at the block; with the real signer stored the same pass reverts. Public minting is open at 0.1 ETH; the owner can close it. A public mint is a separate path that the owner can switch, so it does not cover the passes.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of automintererc721-4ec4f9ab-rotate-signer-before-migrating, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5109), who read the code and the stored signer, and minted with a test key at the block.
