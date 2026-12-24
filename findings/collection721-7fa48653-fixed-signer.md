---
id: collection721-7fa48653-fixed-signer
format: 2
title: NFT mints stop for good if the fixed mint signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  name: Collection721
  label: 'DragonFishTokyoSpaceWar: DFTSW Token'
  code: verified
  code_url: https://etherscan.io/address/0x7fa48653e19b91b6e4027fc275011c31820a1964#code
  copies: 3
  family: 9866ef2d89351d30adaf62e203e55479
  upgradeable: 'no'
  admin: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code, or deploy a new collection with a new signer before it
  moves.
evidence_level: source
checks:
- id: recover
  source: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  lines:
  - 347
  - 351
  has: .recover(signature) == state.msgSigner
  says: each mint signature is recovered with ECDSA and must equal the stored msgSigner
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  line: 112
  has: state.msgSigner = args._msgSigner;
  says: the constructor sets the signer; it is the only write of msgSigner in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintonly
  source: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  lines:
  - 356
  - 368
  has: onlyPlatformSigned(args.numberOfMint, args.signature, args.message)
  says: mint, the only function that mints, runs the signer check
  for:
  - what
- id: signer
  storage: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  slot: 13
  is: '0x000000000000000000000000daa503bb46582a30cbbb8fa9ac2288744781cf1d'
  says: the stored mint signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: mintcount
  call: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  fn: mintCount()(uint256)
  is: 0
  says: no token has been minted here
  for:
  - evidence-2
  - what
- id: tokenid
  call: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  fn: tokenId()(uint256)
  is: 1
  says: the next token id is still the first
  for:
  - what
- id: root
  storage: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  slot: 12
  is: '0x6a2ee8fefbbbf8dba38425c2ef76cc183497e0a89751feadb0edc7ee0207828c'
  says: a sale config root is set
  for:
  - evidence-2
- id: owner
  call: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  fn: owner()(address)
  is: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  says: the collection's owner
  for:
  - whose
- id: feedest
  storage: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  slot: 10
  is: '0x000000000000000000000000b431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  says: mint payments go to the owner
  for:
  - whose
- id: fees
  source: '0x7fa48653e19b91b6e4027fc275011c31820a1964'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  lines:
  - 379
  - 387
  has: payable(state.feeDestination).transfer(
  says: each mint pays the fee destination, less a platform charge; the contract keeps nothing
  for:
  - whose
- id: owner-code
  code: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  is: 422
  says: the owner has sent 422 transactions
  for:
  - notes
- id: signer-nonce
  nonce: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: 0
  says: the signer has never sent a transaction; it is presumed live
  for:
  - notes
- id: "who-sends"
  source: "0x7fa48653e19b91b6e4027fc275011c31820a1964"
  file: "contracts/hydro/hydro-dftsw/Collection721.sol"
  line: 375
  has: "mintCountByWallet[msg.sender] += 1;"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fa48653, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A Collection721 mint whose signer only the constructor sets (line 112) and nothing replaces: moved
    to fixed-signer, INFORMATIONAL under PQ-17 (was LOW). Dormant (0 minted) but the owner can set a new sale root.
    Correction by the author: the old note''s updateSaleConfigRoot replaces the sale root, not the signer. Refuter
    agreed.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Collection721.sol:356-392) requires ECDSA recover == state.msgSigner, written only in the constructor (line 112); slot 13 holds the codeless signer; no other mint path"
  claims: "bfe46de01f980d4be442fdf2e796754643fa353ff90aac176400a99661b33429"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "e589b32f008ff0d7ea9bb465dcc4636ba87801d32824869b68f8ae65ab68191f"
related: []
---

## What happens

This NFT collection mints only with an ECDSA signature from one signer key set at deployment; no function replaces it. If that account takes real code, minting stops for good. Minters cannot make it vouch; an EIP-7702 delegation keeps working. No token has been minted here yet.

## Evidence

- [mint](https://etherscan.io/address/0x7fa48653e19b91b6e4027fc275011c31820a1964#code) requires the recovered address to equal the stored msgSigner, which only the constructor sets.
- [Read the contract](https://etherscan.io/address/0x7fa48653e19b91b6e4027fc275011c31820a1964#readContract): mintCount is 0, and a sale config root is set.

## Reviewer notes

### Mechanism

mint (lines 356-392) runs onlyValidMint, then onlyPlatformSigned (lines 341-354): the hash of sender, message and count is recovered with ECDSA and must equal state.msgSigner. state.msgSigner is written only in the constructor (line 112); no other function writes it, and the contract is not a proxy. _mint is called only from mint (line 389). The signer 0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d has no code and nonce 0 at the block, so it is presumed live. The owner (0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba, an account with 422 transactions) can set a new sale config root (updateSaleConfigRoot, line 188), so the sale can be reopened, but cannot change the signer. mintCount and tokenId show that no token has been minted here. Mint payments go to feeDestination (the owner) less a 3% platform charge. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path or a code-size branch for the signer: onlyPlatformSigned compares the ECDSA result only (lines 346-351).
- Ruled out: a setter for the signer: updateSaleConfigRoot replaces the sale config root, not the signer; msgSigner is assigned only at line 112, in the constructor.
- Ruled out: a direct mint without a signature: _mint is called only from mint, which always runs onlyPlatformSigned.
- Ruled out: a path closed for good: the owner is an account without code that has sent 422 transactions, and it can publish a new sale root, so minting can be reopened.
- Ruled out: the signer key unset or already a contract: slot 13 holds 0xdaa503bb…, which has no code at the block.
- Ruled out: a failure with nobody migrating: the recovery goes through the library with all gas forwarded; the dossier lists no replays and no recoveries for this code.
- Ruled out: other copies: two more addresses run this code (the study's data); each is its own row, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
