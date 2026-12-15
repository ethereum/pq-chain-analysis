---
id: artbyjarthurdrawings-extension-eb3a865b-rotate-signer-before-migrating
format: 2
title: Art sale extension must rotate its reveal key before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the reveal key's account takes real code, and the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  name: ARTBYJARTHURDRAWINGS_EXTENSION
  code: verified
  code_url: https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the randomizer key with configure_contract before that key's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: executed
checks:
- id: ecdsa
  source: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  file: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol
  lines:
  - 119
  - 133
  has: ) != _randomizer_address
  says: _rollDice recovers the signature with ECDSA and reverts unless it equals the stored randomizer address
  for:
  - evidence-1
  - justification
  - what
- id: mint-src
  source: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  file: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol
  lines:
  - 166
  - 177
  has: revert NotRevealed();
  says: mint requires the token to have been revealed
  for:
  - what
- id: rotate-src
  source: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  file: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol
  lines:
  - 71
  - 92
  has: _randomizer_address = randomizer_address;
  says: configure_contract, guarded by adminRequired, rewrites the randomizer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-src
  source: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  file: '@manifoldxyz/libraries-solidity/contracts/access/AdminControl.sol'
  line: 30
  has: require(owner() == msg.sender || _admins.contains(msg.sender)
  says: adminRequired admits the owner or an approved admin
  for:
  - evidence-2
- id: giveaway-src
  source: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  file: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol
  lines:
  - 159
  - 164
  has: _mintToken(receiver, tokenId);
  says: giveaway lets the owner or an admin mint a token without a signature
  for:
  - evidence-2
- id: signer-slot
  storage: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  slot: '0x6'
  is: '0x0000000000000000000000002d07c0820f8702f49b59ffc559af97fd9c616058'
  says: the stored randomizer address at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x2d07c0820f8702f49b59ffc559af97fd9c616058'
  is: empty
  says: the randomizer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x2d07c0820f8702f49b59ffc559af97fd9c616058'
  is: 0
  says: the randomizer key signs off chain and has sent no transaction
  for:
  - notes
- id: owner
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  fn: owner()(address)
  is: '0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5'
  min: 1
  says: the owner is a key that has sent transactions
  for:
  - what
- id: admins
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  fn: getAdmins()(address[])
  is:
  - '0xb8045a2563348a78e74beb66ca2c88a06b821ea2'
  says: one approved admin besides the owner
  for:
  - notes
- id: rotate-ok
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  from: '0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5'
  reverts: false
  says: the owner's configure_contract call, rewriting the same settings, passes at the block with no return data
  data: '0x246c7072000000000000000000000000cf9cdd5c669b10afe459cab3d75eb9ebe5d227bb00000000000000000000000033c9903c72752a85e2ff4b4fffaee33d4be6a3b5000000000000000000000000b8045a2563348a78e74beb66ca2c88a06b821ea200000000000000000000000000000000000000000000000000000000000000320000000000000000000000002d07c0820f8702f49b59ffc559af97fd9c616058'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-guard
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  fn: configure_contract(address,address,address,uint256,address)()
  args:
  - '0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb'
  - '0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5'
  - '0xb8045a2563348a78e74beb66ca2c88a06b821ea2'
  - 50
  - '0x2d07c0820f8702f49b59ffc559af97fd9c616058'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'AdminControl: Must be owner or admin'
  says: other callers cannot replace the key
  for:
  - action
  - evidence-2
  - what
- id: mismatch
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  data: '0x575616f7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002700000000000000000000000000000000000000000000000000000000000000413554c8f98f2419e398cbfa1236647c0d8f5f9dbfa72a723ac44100cd3ebf60ce5b678a0f40e55ea9fabd619f8a3086cc8ba7e147b23afbc0052a4b32cf8ac4591b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5'
  reverts_with: '0x8baa579f'
  says: rollDiceAdmin from the owner with another key's signature reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: positive
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  data: '0x575616f7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000270000000000000000000000000000000000000000000000000000000000000041430da25c4f3cb1863cbfac715d85a71bcabac95a396e28a92d48f185d978d85577b2a80ab26ca100df8b99c25f6c3484ece25227847cddc949ac9a62021378621b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5'
  override:
    '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: false
  says: with the randomizer slot pointed at a test key, that key's signature reveals a token
  for:
  - what
- id: erc1271
  bytecode: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  has: '0x1626ba7e'
  absent: true
  says: the code has no ERC-1271 isValidSignature selector to ask a signer with code
  for:
  - notes
- id: wired
  call: '0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb'
  fn: getExtensions()(address[])
  is:
  - '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  says: the ArtbyJArthurDrawings collection registers this extension
  for:
  - evidence-3
  - what
- id: collection-name
  call: '0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb'
  fn: name()(string)
  is: ArtbyJArthurDrawings
  says: the collection's on-chain name
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  is: 0
  says: the extension holds no ETH
  for:
  - evidence-3
- id: price
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  fn: nftPriceWei()(uint256)
  is: '100000000000000000'
  says: a mint costs 0.1 ETH
  for:
  - evidence-3
- id: index
  call: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  fn: currentRevealedIndex()(uint256)
  is: 39
  says: the stored reveal index is 39
  for:
  - notes
- id: last-reveal
  storage: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  slot: '0x80'
  is: '0x0000000000000000000000000000000000000000000000000000000063fe5faf'
  says: token 38's reveal deadline is 2023-02-28
  for:
  - what
- id: next-unrevealed
  storage: '0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e'
  slot: '0x83'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: token 39 was never revealed
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block is in 2026, years after the last reveal window
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eb3a865b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the card presents a live sale but it is dormant: the last reveal window ended 2023-02-28,
    none since, 0 txs in 90 days; the notice must state the dormancy and that the owner could restart it (the card
    was edited after this answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArtbyJArthurDrawings extension: reveals pass only with a signature recovered to the stored randomizer
    key, no ERC-1271 path; the owner or an admin can replace the key with configure_contract. PQ-17 migration notice,
    re-rated LOW to INFORMATIONAL: it breaks only if that key''s account takes real code. Correction from the refuter:
    What happens now says the extension has been idle since its last reveal window closed in February 2023 (token
    39 never revealed) and that the live owner could restart it.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _rollDice (lines 119-133) compares ECDSA.recover to _randomizer_address (slot 6, codeless), which configure_contract (adminRequired, probed at the block) rewrites; no ERC-1271 path"
  claims: "5ff94344c6c1c315e60a66cf0dc35651007d2c4dafbf162fe0179be6a765c1f2"
related: []
---

## What happens

This extension reveals tokens for minting only with a signature from its stored randomizer key. Idle since its last reveal window closed in February 2023; the owner could restart it. If that key's account takes real code, reveals fail until the key is replaced; an EIP-7702 delegation works.

## Evidence

- [rollDice](https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code) recovers the signature with ECDSA and reverts unless it matches the stored randomizer address.
- [configure_contract](https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code) replaces that key for the owner or an admin; giveaway lets them mint without a signature.
- The [collection](https://etherscan.io/address/0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb#code) lists this extension; it holds no ETH and a mint costs 0.1 ETH.

## Reviewer notes

### Mechanism

rollDicePublic (paid, open to anyone) and rollDiceAdmin (owner or admin) both call _rollDice, which recovers an EIP-191 signature over (token ids, currentRevealedIndex) with OpenZeppelin ECDSA and reverts InvalidSignature unless it equals _randomizer_address (storage slot 6, 0x2d07...6058, an account with no code and nonce 0, so it signs only off chain). On success it sets the listed tokens' reveal deadline; mint requires a revealed, unminted token and mints through the creator contract. configure_contract (adminRequired: owner() or an approved admin) rewrites the randomizer address with no signature from the old key. The owner is an account without code with nonce 32; the admin set holds one account without code. Probes at the block: a foreign signature to rollDiceAdmin from the owner reverts InvalidSignature; with slot 6 overridden to a test key, that key's signature passes; configure_contract from the owner passes and from another caller reverts with the AdminControl message. Under the change, once the randomizer account holds real code no recovery returns it and every reveal reverts until it is replaced. The stored reveal index is 39 and the latest reveal deadline in the token list (token 38) is 28 February 2023, so the sale has been idle since then but stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: _rollDice has one ECDSA recovery and one compare (lines 119-133), and the runtime code holds no isValidSignature selector 0x1626ba7e.
- Ruled out: A fixed-gas recovery: the library calls the precompile through ecrecover with all gas; nothing fails under the change with nobody migrating.
- Ruled out: A signature re-checked after another party relied on it: the randomizer's signature is checked once, in the call that uses it.
- Ruled out: A direct path for the same act: rollDiceAdmin also requires the randomizer's signature; only giveaway (admin) mints without one, and it bypasses the reveal.
- Ruled out: Unused code: the address is not a proxy implementation; the collection's getExtensions lists it and its own storage holds the configuration. The dossier lists no copies.
- Ruled out: Holdings: the address holds 0 ETH; withdraw sends ETH with 2,300-gas transfers to the owner and artist wallets, which is not a signature path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
