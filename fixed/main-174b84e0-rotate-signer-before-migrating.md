---
id: main-174b84e0-rotate-signer-before-migrating
format: 2
title: Merge Machines presale signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the presale signer account takes real code; the owner can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  name: Main
  code: verified
  code_url: https://etherscan.io/address/0x174b84e0fd18bb9ae946e8448892ca38c35fab04#code
  copies: 2
  family: 3a6bf3a209869fae52a39928875f9ec3
  admin: '0x936b6542193326d78f39e6b7f7c2a45e4a1e280d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a fresh presale signer key with setSigner when the sale is configured, and replace that key before its
  account takes real code.
evidence_level: source
checks:
- id: presale-signature
  source: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  file: contracts/Main.sol
  lines:
  - 111
  - 118
  has: checkHash(_hash, _signature, _SIGNER)
  says: presale purchases require a signature checked against the stored signer key
  for:
  - evidence-1
  - what
- id: recover-compare
  source: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  file: contracts/Main.sol
  line: 191
  has: return _hash.recover(signature) == _account;
  says: the signature is recovered with ECDSA and compared with the stored signer address
  for:
  - justification
  - what
- id: set-signer
  source: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  file: contracts/Main.sol
  lines:
  - 198
  - 199
  has: function setSigner(address _address) external onlyOwner
  says: only the owner can replace the stored signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-paused
  source: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  file: contracts/Main.sol
  lines:
  - 217
  - 218
  has: function setPaused(bool _state) external onlyOwner
  says: an owner function can lift the pause
  for:
  - what
- id: mint-to-caller
  source: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  file: contracts/Main.sol
  lines:
  - 130
  - 137
  has: _safeMint(msg.sender, _quantity)
  says: a presale purchase mints to the buyer's own address
  for:
  - whose
- id: collection-name
  source: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  file: contracts/Main.sol
  line: 83
  has: ERC721A("Merge Machines", "MERGE")
  says: the collection's name in the verified source
  for:
  - notes
- id: paused-state
  call: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - evidence-2
  - what
- id: zero-minted
  call: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - evidence-2
  - what
- id: owner-key
  call: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  fn: owner()(address)
  is: '0x936b6542193326d78f39e6b7f7c2a45e4a1e280d'
  says: the owner, who can unpause and set the signer key
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x936b6542193326d78f39e6b7f7c2a45e4a1e280d'
  is: empty
  says: the owner is an externally owned account
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x936b6542193326d78f39e6b7f7c2a45e4a1e280d'
  min: 1
  says: the owner key has sent transactions before
  for:
  - notes
- id: signer-unset
  storage: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  slot: '0x19'
  is: 0
  says: the presale signer variable holds the zero address
  for:
  - action
  - evidence-2
  - what
- id: owner-slot
  storage: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  slot: '0x0b'
  is: '0x000000000000000000000001936b6542193326d78f39e6b7f7c2a45e4a1e280d'
  says: the owner slot reads as the owner getter does, anchoring the state layout
  for:
  - notes
- id: supply-mint-slot
  storage: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  slot: '0x12'
  is: '0x0000000000000000000000000000000900000000000000000000000000000d05'
  says: one slot holds the packed supply 3333 and mint limit 9, as the getters read
  for:
  - notes
- id: phase-slot
  storage: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  slot: '0x13'
  is: 0
  says: the phase slot reads 0, as the phase getter does
  for:
  - notes
- id: base-uri-slot
  storage: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  slot: '0x17'
  is: '0x68747470733a2f2f000000000000000000000000000000000000000000000010'
  says: the base URI slot holds the short string https://, fixing the slot count before the signer
  for:
  - notes
- id: presale-in-code
  bytecode: '0x174b84e0fd18bb9ae946e8448892ca38c35fab04'
  has: '0x41646472657373206973206e6f74206f6e2050726573616c65204c697374'
  says: the deployed code carries the presale check's revert string
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-174b84e0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Merge Machines presale drop (verified source Main, 15,380 bytes): presale mints gate on a signature
    recovering the stored presale signer key, which only the owner replaces with setSigner, so the key must be rotated
    before its account takes real code; an EIP-7702 delegation still verifies. Dormant at the block and the card
    says so: minting paused from the constructor, totalSupply 0, phase 0, the signer slot zero - the notice applies
    to whatever key the owner sets when restarting. PQ-17, INFORMATIONAL (the row was LOW): the migration-notice
    shape; nothing breaks until a signer account takes code, and the live owner (codeless, nonce 420) can both unpause
    and set a key. Corrections: the row''s untrusted 13-txs figure disagrees with the dossier''s own 90-day read
    of 0 calls; the card follows the dossier read and no sentence rests on the count (the refuter''s caveat, kept
    as a question of record). The author''s second finding - the NativeMetaTransaction relay on this same address,
    the PQ-19 signed-shortcut shape - is added as its own row (signed-shortcut-lost|0x174b84e0fd18bb9ae946e8448892ca38c35fab04)
    and covered by no sentence here. The study''s scan gives this code family one more address (family 3a6bf3a209869fae52a39928875f9ec3,
    2 addresses, the sibling''s code hash 0xc72644bf468f73077c04b852c8c8416f6b8e0660cc2623210578fab4d3f5de73); the
    sibling is not named in any table this clone holds and is listed on the task for the lead''s copy hunt. Refuter
    agreed with no objections (19 attempts, 7 tried-holds with its own state re-reads); reader settled from the
    sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presalePurchase requires recover(sig)==_SIGNER (Main.sol:117,191), _SIGNER written only by setSigner; node reads paused, 0 minted, signer slot 0x19=0, owner a live EOA; PQ-17 fits and the card states the dormant state."
  claims: "f2da7cbe7e3ea5c12a0be4b0b15d969e568e754cb47b80fdc19b8d06f080698d"
related: []
---

## What happens

Presale mints need a signature from a stored signer key; only the owner can set it. The sale has not started: minting is paused, nothing is minted and the presale signer is unset. The owner can restart the sale; if the signer's account takes real code, its signatures stop until a new key is set.

## Evidence

- [presalePurchase](https://etherscan.io/address/0x174b84e0fd18bb9ae946e8448892ca38c35fab04#code) requires a signature recovering the stored signer key; only the owner can set it.
- [At the block](https://etherscan.io/address/0x174b84e0fd18bb9ae946e8448892ca38c35fab04#code) minting is paused, nothing is minted and the signer key is unset; the owner is an account with no code.

## Reviewer notes

### Mechanism

Main is an NFT drop contract. Its constructor mints nothing and pauses the sale. presalePurchase (payable, whenNotPaused) requires checkHash(_hash, _signature, _SIGNER): the claimed hash must equal the per-user presale message over (this contract, the buyer, the phase), and the signature must recover to _SIGNER, the stored presale signer; mint then mints to the buyer, capped at SUPPLY. setSigner, onlyOwner, is the only writer of _SIGNER; setPaused, onlyOwner, lifts the pause. At block 26,438,999 the sale has not started: paused is true, totalSupply is 0, the phase is 0 and the signer variable holds zero. The signer slot's position follows the contract's declared state, and the slots for the owner, the packed supply and mint limit, the phase and the base URI read exactly as their getters and constructor defaults do. The owner is an account with no code that has sent transactions, so it can unpause, set a signer key and run the presale. Under EIP-8151 a recovery finds no signer when the recovered account holds real code (an EIP-7702 delegation still recovers), so a signer key whose account has taken real code fails the presale check for every buyer until the owner sets a different key. Nothing is locked: a failing presale purchase reverts and the buyer's payment never moves.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No other path asks a signer with code: the only two recovery sites are the presale check and the meta-transaction verifier, both plain ECDSA with no gas cap, and there is no ERC-1271 branch in the verified source.
- Ruled out: The meta-transaction relay is a separate notice: there the recovered address must equal the user named in the call, and the relayed functions are also open to direct calls; the reader can file that as its own row on this contract.
- Ruled out: The study's family for this code holds one more address; every state read in this card is this address's own, and the reader files that copy separately.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
