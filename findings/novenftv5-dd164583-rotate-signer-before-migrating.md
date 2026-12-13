---
id: novenftv5-dd164583-rotate-signer-before-migrating
format: 2
title: NoveNFTv5 whitelist mints stop if its stored signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints need the stored key's signature; it stops recovering once its account has real code,
  so rotate it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  name: NoveNFTv5
  code: verified
  code_url: https://etherscan.io/address/0xdd1645830cf582e04612cd8b6f970b01ac6a24df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1efb5e6931d52d8c939d7ce54393a33ff7f6cfc7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Replace the stored whitelist signer with setSigner, which only the owner can call, before that signer's
  account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  line: 280
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: whitelistMint recovers the whitelist signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  line: 283
  has: require(signer == SIGNER, "Signature not valid");
  says: the recovered address must equal the signer key the contract stores
  for:
  - evidence-1
  - justification
  - what
- id: mints-to-caller
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  line: 63
  has: _safeMint(msg.sender, _quantity);
  says: whitelistMint mints to the caller who pays for it
  for:
  - what
- id: setter
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  lines:
  - 108
  - 113
  has: function setSigner(address _newSigner) external onlyOwner { SIGNER = _newSigner; }
  says: setSigner replaces the stored signer, and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: declared
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  line: 30
  has: address private SIGNER = 0x1EFB5e6931d52D8c939D7ce54393A33fF7f6CFC7;
  says: SIGNER is a private state variable, so its value sits in storage
  for:
  - evidence-3
- id: hash1
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  line: 48
  has: bytes32 constant HASH_1 = keccak256("BATCH_1");
  says: the whitelist hash carries keccak256 of BATCH_1
  for:
  - notes
- id: signer-slot
  storage: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  slot: '0xa'
  is: '0x000000000000000000000000ffd1876655ae8e856dd1650ac18c87873b40b40f'
  says: the stored signer is 0xffd1876655ae8e856dd1650ac18c87873b40b40f, with a zero mint batch
  for:
  - evidence-3
- id: slot-batch-one
  storage: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  slot: '0xa'
  at: 16391182
  is: '0x000000000000000000000001ffd1876655ae8e856dd1650ac18c87873b40b40f'
  says: at block 16,391,182 the same word held the same signer with the batch open
  for:
  - evidence-3
- id: slot-owner
  storage: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  slot: '0x9'
  is: '0x0000000000000000000000001efb5e6931d52d8c939d7ce54393a33ff7f6cfc7'
  says: the owner address is the word at slot 9, one slot before the signer
  for:
  - notes
- id: slot-max
  storage: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  slot: '0xb'
  is: '0x000000000000000000000000000000000000000000000000000000000000115c'
  says: the word at slot 11 is 4444, the value MAX_SUPPLY returns, one slot past the signer
  for:
  - notes
- id: owner
  call: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  fn: owner()(address)
  is: '0x1efb5e6931d52d8c939d7ce54393a33ff7f6cfc7'
  says: the owner at the block is 0x1efb5e6931d52d8c939d7ce54393a33ff7f6cfc7
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x1efb5e6931d52d8c939d7ce54393a33ff7f6cfc7'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0x1efb5e6931d52d8c939d7ce54393a33ff7f6cfc7'
  says: the owner's account has sent 24 transactions, so a live key controls it
  is: 24
  for:
  - action
  - evidence-2
  - what
- id: batch
  call: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  fn: currentMintBatch()(uint8)
  is: 0
  says: the mint batch is 0, so whitelistMint's first check fails
  for:
  - what
- id: supply
  call: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  fn: totalSupply()(uint256)
  is: 4444
  says: the minted count at the block is 4444
  for:
  - what
- id: max
  call: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  fn: MAX_SUPPLY()(uint256)
  is: 4444
  says: the supply cap at the block is 4444
  for:
  - what
- id: batch-gate
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  lines:
  - 268
  - 271
  has: require(currentMintBatch == _mintBatch,"Incorrect mint batch");
  says: whitelistMint needs currentMintBatch to be its batch
  for:
  - what
- id: supply-gate
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  lines:
  - 260
  - 263
  has: require(totalSupply() + _quantity <= MAX_SUPPLY, "Exceeded max supply");
  says: a mint needs totalSupply plus the quantity to stay within the cap
  for:
  - what
- id: reopen-batch
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  lines:
  - 99
  - 103
  has: function setCurrentMintBatch(uint8 _batch) external onlyOwner { currentMintBatch = _batch; }
  says: setCurrentMintBatch reopens a batch, and only the owner can call it
  for:
  - what
- id: reopen-max
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  has: function setMaxSupply(uint256 _supply) external onlyOwner { MAX_SUPPLY = _supply; }
  says: setMaxSupply raises the cap, and only the owner can call it
  lines:
  - 125
  - 127
  for:
  - what
- id: closed-now
  call: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  fn: whitelistMint(bytes,uint256)
  args:
  - '0xecee325f0266ad5fc06e8d86e485e490b33696010122c5daa643b03a45074baa5bb463dabe633863b0142f8b46ea33b68edc4010fc88133353b23174fda9dd031b'
  - 1
  from: '0xe7933c79402c207F5DA06A9D09F454327Bc367bC'
  reverts_with: Incorrect mint batch
  says: a whitelist mint at the block reverts on the batch check
  for:
  - notes
- id: gate
  call: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  fn: whitelistMint(bytes,uint256)
  args:
  - '0xecee325f0266ad5fc06e8d86e485e490b33696010122c5daa643b03a45074baa5bb463dabe633863b0142f8b46ea33b68edc4010fc88133353b23174fda9dd031b'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  at: 16391182
  reverts_with: Signature not valid
  says: with the batch open, a signature recovering to another address is refused
  for:
  - notes
- id: code-at-gate
  code: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  is: contract
  bytes: 19364
  at: 16391182
  says: the code at that block is the same size as at the pinned block
  for:
  - notes
- id: no-1271
  bytecode: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: signer-code
  code: '0xffd1876655ae8e856dd1650ac18c87873b40b40f'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: signer-nonce
  nonce: '0xffd1876655ae8e856dd1650ac18c87873b40b40f'
  is: 0
  says: the signer's account has sent no transaction, so it is a plain account
  for:
  - evidence-3
- id: public-path
  source: '0xdd1645830cf582e04612cd8b6f970b01ac6a24df'
  file: contracts/NoveNFTv5.sol
  lines:
  - 71
  - 79
  has: function publicMint(uint256 _quantity) external payable mintBatchCheck(2) withinSupply(_quantity) priceEthCheck(publicMintPrice,
    _quantity) { _safeMint(msg.sender, _quantity); }
  says: publicMint is a separate batch that needs no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd164583, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NoveNFTv5: a PQ-17 migration notice, kept. whitelistMint recovers with ECDSA and requires the result
    to equal the stored SIGNER (line 283); setSigner (onlyOwner) replaces it and the owner 0x1efb5e69 is a live
    account without code. The stored signer 0xffd18766 has no code and nonce 0. The whitelist path is dormant (batch
    0, all 4,444 minted) and the owner can reopen it with setCurrentMintBatch and setMaxSupply, which the card states.
    No ERC-1271 selector. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint recovers with ECDSA and requires the result to equal the stored SIGNER (line 283), setSigner is onlyOwner and the owner is a live account without code, and the stored signer has no code; no ERC-1271 selector is present."
  claims: "cb4fb7821fded7a68b06aa4bdfd0ff526dd8971a61f3d37120b1af7f783f86a2"
related: []
---

## What happens

NoveNFTv5's whitelist mint accepts an ECDSA signature only from the signer key it stores. If that account takes real code, buyers' whitelist mints are refused until the owner replaces the key with setSigner. The mint is closed now; the owner can reopen it, and an EIP-7702 delegation still counts.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xdd1645830cf582e04612cd8b6f970b01ac6a24df#code) recovers the signature with ECDSA and accepts only the stored signer; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xdd1645830cf582e04612cd8b6f970b01ac6a24df#code) replaces that key; only the owner can call it, and the owner is a live account.
- The stored signer is [0xffd1…b40f](https://etherscan.io/address/0xffd1876655ae8e856dd1650ac18c87873b40b40f), an account with no code.

## Reviewer notes

### Mechanism

whitelistMint (NoveNFTv5.sol, lines 54-64) is the only function that carries the signerIsValid modifier (lines 276-285): it hashes address(this), HASH_1 (keccak256 of BATCH_1, line 48) and msg.sender, recovers the signature with ECDSA.recover and requires the result to equal SIGNER (line 283). SIGNER is a private state variable (line 30), so it sits in storage: slot 10 holds 0xffd1876655ae8e856dd1650ac18c87873b40b40f in its low 20 bytes and a zero currentMintBatch in byte 20; at block 16,391,182 the same word held the same signer with batch 1, when whitelist mints ran. The owner address in slot 9 and the 4444 in slot 11 (MAX_SUPPLY) fix that layout, and owner() and MAX_SUPPLY() return the same two values. setSigner (lines 108-113, onlyOwner) writes it; the owner has no code and a nonce of 24. Neither ERC-1271 selector is in the runtime code, so a signer with real code is never asked. Under EIP-8151 ecrecover returns no address for an account with real code, so the comparison fails for every whitelist signature; a delegated account still recovers. whitelistMint also requires currentMintBatch == 1 (lines 268-271) and totalSupply + quantity <= MAX_SUPPLY (lines 260-263); at the block the batch is 0 and 4444 of 4444 tokens are minted, while setCurrentMintBatch (lines 99-103) and setMaxSupply (lines 125-127) are onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for a signer with code: neither isValidSignature selector is in the runtime code, and signerIsValid only calls ECDSA.recover.
- Ruled out: A signature another party already relied on: the whitelist signature is presented and checked in the same call that mints, so this is not a later re-check.
- Ruled out: A whitelist mint without a signature: whitelistMint always runs signerIsValid; publicMint (lines 71-79) is another batch with no signature, so buyers can still mint there once the owner opens batch 2.
- Ruled out: A signature check that never runs: a whitelist mint call at the block reverts on the batch check, and at block 16,391,182, where the mint was open and the code is the same size, a signature from another account is refused with 'Signature not valid'.
- Ruled out: A path closed for good: no. The mint is closed at the block (batch 0, 4444 of 4444 minted), but setCurrentMintBatch and setMaxSupply are onlyOwner and the owner is a live account (no code, nonce 24).
- Ruled out: A signer that already has real code: no, its account holds no code at the block and has sent no transaction.
- Ruled out: A replay or a fixed gas amount: the study's scan reads no gas constant on the recovery and lists no replay for this code, so nothing here is shown to fail under the change alone; evidence_level stays source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
