---
id: collection-3b58aa6f-fixed-signer
format: 2
title: NFT mints stop if the backend signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the backend key's account takes real code; the key is fixed in the code and buyers
  cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  name: Collection
  code: verified
  code_url: https://etherscan.io/address/0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fe464a479ba8aa828510241c60945aa7c286784'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signing key's account free of real code, or deploy a new collection with a new key before
  moving it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  file: src/Collection.sol
  line: 157
  has: if (permitDigest(msg.sender, mintNonce_, priceWei, deadline).recover(sig) != signer) revert BadSignature();
  says: mint recovers the authorization with ECDSA and reverts unless it equals signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  file: src/Collection.sol
  line: 90
  has: address public immutable signer;
  says: 'the signer is immutable: no function can change it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  file: src/Collection.sol
  line: 122
  has: signer = c.signer;
  says: the signer is written only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: backend
  source: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  file: src/Collection.sol
  line: 75
  has: address signer; // backend key that signs mint authorizations
  says: the signer is the team's backend key
  for:
  - action
  - what
- id: payment
  source: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  file: src/Collection.sol
  line: 156
  has: if (msg.value != priceWei) revert BadPrice(priceWei);
  says: the buyer pays exactly the signed price
  for:
  - what
  - whose
- id: mintto
  source: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  file: src/Collection.sol
  line: 168
  has: _mint(msg.sender, id);
  says: a passing mint gives the caller a new token
  for:
  - what
  - whose
- id: ozrevert
  source: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an error, which recover turns into a revert
  for:
  - what
- id: signerkey
  call: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  fn: signer()(address)
  is: '0x5d8c7b578fcbcf3c6754396f94e2b8cfd55e2996'
  says: the key mint checks
  for:
  - evidence-2
- id: signereoa
  code: '0x5d8c7b578fcbcf3c6754396f94e2b8cfd55e2996'
  is: empty
  says: the signer's account has no code, so its signatures recover today
  for:
  - evidence-2
- id: minted
  call: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  fn: localMinted()(uint256)
  is: '97'
  says: 97 ids have been minted here
  for:
  - evidence-2
- id: range
  call: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  fn: rangeSize()(uint256)
  is: '1000'
  says: the range holds 1,000 ids, so mints remain open
  for:
  - evidence-2
- id: launched
  call: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  fn: launched()(bool)
  is: 'true'
  says: the collection is launched
  for:
  - evidence-2
- id: no1271
  bytecode: '0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b58aa6f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Collection (verified, not a proxy): mint gives the paying caller an NFT only when ECDSA recovers
    the immutable backend signer set in the constructor; launched, 97 of 1,000 minted, signer without code. PQ-17
    fixed-signer, INFORMATIONAL, impact liveness, whose users. Kept with unfixed: third-party under the owners''
    PQ-17 ruling of 2026-12-19 (#3442, #3437): users submit the fixed key''s signatures and cannot make it vouch.
    The lead''s interim of 2026-12-21 (#4194, #209) concerns a signer who loses its own entry and does not change
    this. Author and refuter agreed; my only correction is whose users (checks payment, mintto).'
- who: "reader-192"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: mint recovers the backend authorization with ECDSA and reverts unless it equals the immutable signer set only in the constructor, a passing mint gives the paying caller a token, 97 of 1,000 ids are minted and the collection is launched, and the signer has no code. Buyers send every mint, which is the owners' PQ-17 ruling of 2026-12-19 (patterns.md, #3442/#3437): users who submit a fixed key's signatures cannot make that key vouch, so unfixed: third-party."
  claims: "d55b7a7ed01b6b95e2efce2d135458d47a803d9412556d38ca7b6a3449202479"
related: []
---

## What happens

This NFT collection mints a token to a buyer who pays the price and sends a mint authorization signed by the team's backend key, fixed at deployment. If that key's account takes real code, every mint fails; no function replaces the key and buyers cannot make it vouch.

## Evidence

- [mint](https://etherscan.io/address/0x3b58aa6fad2a0917bed498e3be403e5ee2dfc116#code) recovers the backend signature with ECDSA and reverts unless it is the immutable signer set at deployment.
- The [signer](https://etherscan.io/address/0x5d8c7b578fcbcf3c6754396f94e2b8cfd55e2996) has no code today; the collection is launched and 97 of its 1,000 ids are minted.

## Reviewer notes

### Mechanism

mint (lines 152-170) checks the deadline, the caller's mint nonce and that msg.value equals the signed price, then recovers the EIP-191 digest of (purpose, chain id, this contract, caller, nonce, price, deadline) with OpenZeppelin ECDSA and reverts with BadSignature unless the result equals the immutable signer, written only in the constructor (line 122). On success it consumes the nonce, books the price to treasuryAccrued and mints the next id of the range to the caller. OpenZeppelin's recover reverts when ecrecover returns zero, so under EIP-8151 a signer with real code makes every mint revert; the buyer keeps the payment, since the whole call reverts. The signer, an account without code at the block, is the backend key named in the Config comment. No function writes the signer, and the contract is not a proxy, so only a new deployment replaces the key. Buyers send the transactions with the backend's signature, so they cannot make the key's account vouch: the amended text does not cover them. At the block the collection is launched and 97 ids of 1,000 are minted, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature, and the selector 0x1626ba7e is not in the runtime code.
- Ruled out: a function that replaces the key: setToken, setLauncher, setTransferValidator, setBaseURI, setContractURI, freeze and withdrawTreasury never write signer, which is immutable.
- Ruled out: a second way to mint new ids: _credit mints only ids that arrive by the LayerZero bridge; the owner has no mint function.
- Ruled out: a signature others relied on before it is checked: the authorization is recovered in the same call that takes the payment and mints, and a failed check reverts the payment.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all remaining gas to the precompile.
- Ruled out: other mainnet copies: the dossier lists none; the source says the four collections sit on different chains.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
