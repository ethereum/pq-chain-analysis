---
id: worlds-69525dac-platform-signer
format: 2
title: Foundation Worlds admits any seller to a curated World on one ECDSA key
status: confirmed
severity: LOW
justification: A forged key only lists a seller's own NFTs in a World at a rate it picks; nothing is taken.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  name: "Worlds"
  project: foundation
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69525dac489e4718964b5615c3d794a25d62beb7#code
  proxy_of: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x72de36c8ebeacb6100c36249552e35feff0ee099"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade Worlds to check listing approvals with a post-quantum scheme, or remove listing by signature.
evidence_level: source
checks:
- id: signed-branch
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/WorldsAllowlist.sol
  lines: [38, 46]
  has: "_authorizeBySeller(worldId, takeRateInBasisPoints, seller); } else {"
  says: with approval data the curator's seller allowlist is skipped and the signature is checked instead
  for: [what, evidence-1]
- id: require-signer
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/WorldsAllowlistBySignature.sol
  line: 114
  has: "_requireEIP712Signer(trustedSigner, structHash, signatureR, signatureVs);"
  says: the listing approval must be signed by the trusted signer
  for: [what, evidence-1]
- id: recover
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/EIP712.sol
  lines: [122, 124]
  has: "address recovered = ECDSA.recover(_hashTypedDataV4(structHash), signatureR, signatureVs); if (recovered != signer) { revert EIP712_Invalid_Signer();"
  says: the approval is recovered with ECDSA and compared with the trusted signer
  for: [what, evidence-1, justification]
- id: signer-immutable
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/WorldsAllowlistBySignature.sol
  line: 45
  has: "address private immutable trustedSigner;"
  says: the trusted signer is fixed in the implementation code, so only an upgrade changes it
  for: [justification, action, notes]
- id: signer
  call: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  fn: getTrustedSignerAddress()(address)
  is: "0x919e186dee8d9432ba0323fe7ff6ec29924600cb"
  says: the trusted signer read through the proxy
  for: [what, evidence-1, notes]
- id: signer-code
  code: "0x919e186dee8d9432ba0323fe7ff6ec29924600cb"
  is: empty
  says: the trusted signer is a key with no code
  for: [what, evidence-1]
- id: signer-nonce
  nonce: "0x919e186dee8d9432ba0323fe7ff6ec29924600cb"
  is: 0
  says: the trusted signer has sent no transaction; its signatures are passed in by others
  for: [notes]
- id: wrong-signer
  call: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  data: "0x39fa3f4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000003b3ee1931dc30c1957379fac9aba94d1c48a54050000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000006b220a5b7d5c11dbec128ffc461b449d0afe8f5c10816a53f4cd007c09525bc8fb01b979c72893fb58564e562ce87704bdc04e6351cf06b849ed32bf111afd24197b967600000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x3d20eda8"
  says: an unexpired listing approval for World 1 signed by another key reaches the signature check and reverts as an invalid signer
  for: [evidence-2, what, notes]
- id: no-approval
  call: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  data: "0x39fa3f4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000003b3ee1931dc30c1957379fac9aba94d1c48a54050000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x090daa91"
  says: the same listing with no approval is refused because the seller is not on World 1's allowlist
  for: [evidence-2, what]
- id: default-rate
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/WorldsAllowlistBySeller.sol
  line: 149
  has: "if (takeRateInBasisPoints < getDefaultTakeRate(worldId)) {"
  says: the World's default take rate is enforced on the allowlist path, not on the signed path
  for: [what, notes]
- id: max-rate
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/shared/Constants.sol
  line: 21
  has: "uint256 constant MAX_WORLD_TAKE_RATE = 5_000;"
  says: a take rate is capped at 50 percent on both paths
  for: [notes]
- id: rate-meaning
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/WorldsInventoryByNft.sol
  line: 114
  has: "The take rate the seller agrees to pay if the NFT is sold."
  says: the take rate is what the seller pays the World on a sale
  for: [what, justification]
- id: own-nft
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/WorldsInventoryByNft.sol
  lines: [125, 126]
  has: "address seller = _msgSender(); _addToWorldByNft(seller, seller,"
  says: addToWorldByNftV2 lists for the caller as seller
  for: [what, justification]
- id: window
  source: "0x7881bd6bae828d653ad87a809c96b386f8991315"
  file: contracts/mixins/worlds/WorldsAllowlistBySignature.sol
  line: 93
  has: "if (expiration > block.timestamp + 1 days) {"
  says: an approval may expire at most one day ahead
  for: [notes]
- id: signed-listing
  logs: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  topic: "0xcc129567ae9a8e3c55e1ad3156090375e3c062bbbfdb78098a15bdf158a73b2b"
  from: 24000001
  to: 24010000
  count: 1
  has: "6d6f6d656e743a32303130"
  says: one NFT listing in blocks 24,000,001 to 24,010,000, carrying a listing identifier that only the signed path sets
  for: [notes]
- id: signed-listing-tx
  tx: "0x9d2e4ee5735f8e9c9826e7e8d92d7d60ab29b2b940a0e51640148d0896566303"
  to: "0x762340b8a40cdd5bfc3edd94265899fda345d0e3"
  ok: true
  says: the transaction that made that listing succeeded
  for: [notes]
- id: proxy-admin-owner
  call: "0x72de36c8ebeacb6100c36249552e35feff0ee099"
  fn: owner()(address)
  is: "0x63badeb1eec77db1d1257d5581c22ff598d84b1f"
  says: the proxy admin that can upgrade Worlds is owned by one Safe
  for: [justification, action, notes]
- id: deployed-at
  code: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  is: contract
  at: 18271478
  says: the proxy has code at block 18,271,478
  for: [notes]
- id: deployed-after
  code: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  is: empty
  at: 18271477
  says: the proxy has no code at block 18,271,477, so it was deployed at block 18,271,478
  for: [notes]
- id: safe-threshold
  call: "0x63badeb1eec77db1d1257d5581c22ff598d84b1f"
  fn: getThreshold()(uint256)
  is: 1
  says: that Safe acts with one signature
  for: [justification, notes]
- id: middleware-worlds
  call: "0xc0032194d7b298465d558ab1b91ab2ca6991959c"
  fn: worlds()(address)
  is: "0x69525dac489e4718964b5615c3d794a25d62beb7"
  says: Foundation's middleware names this address as its Worlds contract
  for: [project]
- id: foundation-addresses
  ref: "https://github.com/f8n/fnd-protocol/blob/1087a8b64d990b4ea25e570001d8a0fcc344e381/addresses.js"
  says: Foundation's protocol repository lists that middleware and this proxy admin for mainnet
  for: [project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: listing approval recovered with ECDSA to an immutable trusted signer; 3,955 signed listings on 1,586 collections of 5,982 listed; nothing held; proxy admin Safe threshold 1 upgrades."
  claims: "772e5b4824391f22a91c46001b9723da6a10571b8e8decc14ce2823c6899c327"
related: []
---

## What happens

Foundation's Worlds contract lists a seller's NFT or collection in a curated World without the curator's allowlist when one platform key has signed it, checked with ECDSA. A quantum attacker with that key lists its own NFTs in any World at a take rate it picks, down to zero. Nothing held is taken.

## Evidence

- [_authorizeBySignature](https://etherscan.io/address/0x7881bd6bae828d653ad87a809c96b386f8991315#code) recovers the approval with ECDSA and reverts unless it is the trusted signer, a key with no code, fixed in the code.
- At block 26,640,000 a [Worlds](https://etherscan.io/address/0x69525dac489e4718964b5615c3d794a25d62beb7) listing signed by another key reverts as an invalid signer; with no approval, the seller is refused.

## Reviewer notes

### Mechanism

addToWorldByNftV2, addToWorldByNftForPrimarySale, addToWorldByCollectionV2 and addToWorldBySplitV2 call _authorizeInventoryAddition (WorldsAllowlist lines 31-47): the World must exist and the take rate be at most 50 percent. Empty approval data takes the curator's seller allowlist, which also enforces the World's default take rate (line 149); any approval data goes to _authorizeBySignature, which bounds the expiry to one day ahead (line 93), hashes the World, seller, NFT, take rate, listing type and identifier with EIP-712, and requires the recovered address to equal trustedSigner (EIP712 lines 122-124). The take rate is what the seller pays the World on a sale; the call only writes the listing's settings. The NFT V2 path lists for the caller. The signer is an immutable in the implementation, so only an upgrade changes it or the scheme. The path is live at the block: World 1 exists and a test approval reaches the signature check. The proxy admin's owner is a Safe that acts with one signature (LOW: nothing can be taken through the check, and one known operator upgrades).

### Checks

- eth_getCode at block 26,640,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,640,000: 0x7881bd6bae828d653ad87a809c96b386f8991315
- EIP-1967 admin slot at block 26,640,000: 0x72de36c8ebeacb6100c36249552e35feff0ee099
- Sourcify/Blockscout/Routescan for 0x69525dac489e4718964b5615c3d794a25d62beb7: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x7881bd6bae828d653ad87a809c96b386f8991315: verified, name Worlds
- value at block 26,640,000: 0.00 ETH + 0 priced tokens = $0
- Signer: getTrustedSignerAddress through the proxy; no code, nonce 0. Its signatures reach the chain in others' calldata: a listing with identifier moment:2010 at block 24,004,490.
- Test calls from 0x…dead for World 1: an approval signed by an unrelated key reverts with EIP712_Invalid_Signer; empty approval data reverts with WorldsAllowlistBySeller_Seller_Not_Allowed.
- Team: Foundation's middleware returns this address from worlds(); its repository lists that middleware and the proxy admin.
- Use: logs of the contract read at the block from its deployment at block 18,271,478 (deployed-at, deployed-after): 11,927 AddToWorld listings on 5,982 NFT contracts in 693 Worlds; 3,955 listings carry a non-empty listing identifier on 1,586 NFT contracts in 184 Worlds. The signed path sets the identifier from the approval data; the seller allowlist leaves it empty, and a signed approval with an empty identifier would not be told apart in the event.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.
- 2026-12-17: confirmed for #3273 (DeepSeek): 3,955 listings with a listing identifier on 1,586 collections of 5,982 listed; no change to the rating.
