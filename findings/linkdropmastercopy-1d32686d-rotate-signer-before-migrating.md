---
id: linkdropmastercopy-1d32686d-rotate-signer-before-migrating
format: 2
title: Linkdrop NFT campaign refuses claim links once its signer has real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and the master can add a new key by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39#code
  proxy_of: '0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39'
  copies: 14
  family: b1829c2bc1fe3a6fb5f6927683b2dc50
  admin: '0xadea4080b6b3ca8cab081ce839b3693dbba8d480'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a fresh signing key with addSigner, and remove the old one, before a signing key's account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39'
  file: LinkdropMastercopy.sol
  line: 1346
  has: address signer = ECDSA.recover(prefixedHash, _signature);
  says: the NFT claim's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: list
  source: '0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39'
  file: LinkdropMastercopy.sol
  line: 1347
  has: return isLinkdropSigner[signer];
  says: the recovered address must be on the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39'
  file: LinkdropMastercopy.sol
  lines:
  - 884
  - 886
  has: isLinkdropSigner[_linkdropSigner] = true;
  says: addSigner, callable by the master or the factory, adds a signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39'
  file: LinkdropMastercopy.sol
  lines:
  - 895
  - 897
  has: isLinkdropSigner[_linkdropSigner] = false;
  says: removeSigner, callable by the master, removes a signing key
  for:
  - action
  - evidence-2
- id: transfer
  source: '0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39'
  file: LinkdropMastercopy.sol
  line: 1527
  has: IERC721(_nftAddress).transferFrom(linkdropMaster, _receiver, _tokenId);
  says: a claimed NFT is pulled from the master's wallet
  for:
  - evidence-3
  - what
  - whose
- id: no1271
  selector: '0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: master
  call: '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  fn: linkdropMaster()(address)
  is: '0xBABEEbC4f9dEbc9DA0ABf1Bbe5680554F8c97438'
  says: the campaign's master at the block
  for:
  - action
- id: master-eoa
  code: '0xbabeebc4f9debc9da0abf1bbe5680554f8c97438'
  is: empty
  says: the master is an account without code at the block, so it can call addSigner today
  for:
  - justification
- id: signer-master
  call: '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0xbabeebc4f9debc9da0abf1bbe5680554f8c97438'
  is: 'true'
  says: the master's key is a signer
  for:
  - evidence-2
- id: signer-2
  call: '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x9dc3a35df77d9dff800860c2a557258aafdd4ad2'
  is: 'true'
  says: the key added at deployment is a signer
  for:
  - evidence-2
- id: paused
  call: '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  fn: paused()(bool)
  is: 'false'
  says: the clone is not paused at the block
  for:
  - what
- id: approval
  call: '0x1aa3be1ff6493d4eca5c27dba83c0f6ee95154be'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xbabeebc4f9debc9da0abf1bbe5680554f8c97438'
  - '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  is: 'true'
  says: the master still lets this clone move its Ring of Trust NFTs
  for:
  - what
- id: nft-master
  call: '0x1aa3be1ff6493d4eca5c27dba83c0f6ee95154be'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbabeebc4f9debc9da0abf1bbe5680554f8c97438'
  is: '362'
  says: the master holds 362 Ring of Trust NFTs
  for:
  - notes
- id: nft-clone
  call: '0x1aa3be1ff6493d4eca5c27dba83c0f6ee95154be'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  is: '0'
  says: the clone itself holds no Ring of Trust NFT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d32686d241a54a40030c3833071fdbfbc1b04a3'
  is: '1000000000'
  says: the clone holds 1 gwei, sent by the factory at deployment
  for:
  - whose
- id: claim-tx
  tx: '0xf5ec3563a2d1df6ef44ac2bea96e18c409b10e9e372fcff8e1e72c0ea43f94d0'
  to: '0xadea4080b6b3ca8cab081ce839b3693dbba8d480'
  ok: true
  says: a claim through the factory succeeded in 2021
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d32686d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refiled after #2071: the card is unchanged since its refuter agreed and its corrected card check
    accepted it (pulled from #2059 only for a Blockscout outage).'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA signer checked against isLinkdropSigner (lines 1346-1347), master-callable addSigner/removeSigner (884-897), no 1271; clone unpaused, master approved and holds NFTs: live"
  claims: "19b88f1fe7a7d5f4fe1aaa008c0ff113b8978075a450ba943c7462654a0f7177"
related: []
---

## What happens

This Linkdrop campaign gives Ring of Trust NFTs from its master's wallet for links signed by a listed key; it is not paused and the master still approves it. A signer whose account takes real code stops counting until the master adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [verifyLinkdropSignerSignatureERC721](https://etherscan.io/address/0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39#code) recovers the signer with ECDSA and accepts it only if it is on the signer list.
- [addSigner and removeSigner](https://etherscan.io/address/0xe139d7f3abaaa663f9ca9368c5c4b27184cfef39#code) let the campaign's master change the signing keys; the master and one other key are signers.
- [A claim in 2021](https://etherscan.io/tx/0xf5ec3563a2d1df6ef44ac2bea96e18c409b10e9e372fcff8e1e72c0ea43f94d0) went through the campaign factory; a claim pulls the Ring of Trust NFT from the master's wallet.

## Reviewer notes

### Mechanism

The address is a minimal clone of LinkdropMastercopy, initialized by the Linkdrop factory 0xadea4080 (owner) for master 0xbabeebc4 (campaign 5, deployProxyWithSigner, which also added signer 0x9dc3a35d). claimERC721 (line 1455) is onlyFactory and whenNotPaused; the factory's claimERC721 forwards any caller's claim. checkClaimParamsERC721 requires the link not claimed or canceled, its signed expiration not passed, enough ETH for the wei amount, and that the master owns the token; it then recovers the signer with ECDSA (line 1346) and requires isLinkdropSigner (line 1347), and recovers the receiver signature, which must equal the link key (line 1369). _transferFundsERC721 pulls the NFT from the master with transferFrom (line 1527). The ERC-20 and ERC-1155 claims use the same signer check. Guards at the block: not paused (pause and unpause are master-only); the master holds 362 Ring of Trust NFTs and has approved this clone; each link's expiration is in its signature and unknown. initialize sets the master as signer (line 784); addSigner (master or factory) and removeSigner (master) change the list, and the master calls them directly, so it keeps that power with real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation's code has no isValidSignature selector 0x1626ba7e, and the signer check is ECDSA only.
- Ruled out: an unused implementation: this address is an initialized clone with its own master and signers, used for claims in 2021.
- Ruled out: a rated signature-rechecked finding: a link holder relies on the signer's signature, but the master can already cancel links, pause the clone or move its NFTs without migrating.
- Ruled out: the link key: it is a one-time key named in the claim and compared with the receiver signature; a fresh key does not take code.
- Ruled out: other signers: addSigner emits no event, so keys added after deployment cannot be listed; the action covers any signing key.
- Ruled out: holdings: the clone holds 1 gwei and no Ring of Trust NFT; the master can withdraw ETH or destroy the clone, so the card does not claim the signed path is the only exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
