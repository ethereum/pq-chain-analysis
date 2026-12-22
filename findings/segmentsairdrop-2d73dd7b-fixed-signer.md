---
id: segmentsairdrop-2d73dd7b-fixed-signer
format: 2
title: Million Pieces airdrop claims stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key and claimants cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  name: SegmentsAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262#code
  copies: 1
  upgradeable: 'no'
  admin: '0x66697a685e4d78acf54f9ae9ebe1496656b74f59'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, give the minting roles to a new airdrop contract with another
  signer.
evidence_level: source
checks:
- id: ctor
  source: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  file: contracts/SegmentsAirdrop.sol
  lines:
  - 33
  - 42
  has: millionPiecesSigner = _millionPiecesSigner;
  says: the constructor sets the signer, the one write to it in the source
  for:
  - action
  - justification
  - what
- id: nosetter
  selector: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  fn: setMillionPiecesSigner(address)
  absent: true
  says: the code has no setter named after the signer
  for:
  - action
  - justification
- id: claim
  source: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  file: contracts/SegmentsAirdrop.sol
  lines:
  - 48
  - 59
  has: 'require(owner != address(0) && owner == msg.sender, ''claim: Not authorized!'');'
  says: the user named in the claim must send it
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: compare
  source: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  file: contracts/SegmentsAirdrop.sol
  line: 59
  has: signer == millionPiecesSigner
  says: the recovered signer must be the stored key; there is no other check
  for:
  - evidence-1
  - justification
  - what
- id: mints
  source: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  file: contracts/SegmentsAirdrop.sol
  lines:
  - 63
  - 64
  has: _mintPieces(msg.sender, pieceAmount);
  says: the NFTs and the tokens go to the caller
  for:
  - what
  - whose
- id: signer
  call: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  fn: millionPiecesSigner()(address)
  is: '0x12345963600e03f567d5e2d111c2ce67ee016e25'
  says: the signer at the block
  for:
  - notes
- id: signercode
  code: '0x12345963600e03f567d5e2d111c2ce67ee016e25'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: piece
  call: '0xb952730ca68e9affb50ff282e0e93ad887fe7ce0'
  fn: symbol()(string)
  is: PIECE
  says: the token is PIECE
  for:
  - what
- id: nft
  call: '0x32a984f84e056b6e553cd0c3729fddd2d897769c'
  fn: name()(string)
  is: Million Pieces
  says: the NFT collection is Million Pieces
  for:
  - what
- id: pieceok
  call: '0xb952730ca68e9affb50ff282e0e93ad887fe7ce0'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000a11c0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  is: 0x
  says: PIECE still lets this contract mint
  for:
  - action
  - what
- id: pieceno
  call: '0xb952730ca68e9affb50ff282e0e93ad887fe7ce0'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000a11c0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x000000000000000000000000000000000000a11c'
  reverts_with: must have minter role to mint
  says: PIECE refuses an account without the minter role
  for:
  - action
- id: used
  tx: '0x9aa29e75c9edec984e19f6a981514c17afc01c69d6661bd53ca21f2b9d2c4d08'
  to: '0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262'
  ok: true
  says: a claim of August 2021 went through
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d73dd7b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: SegmentsAirdrop: Million Pieces claims need a signature of one key set at deployment, and claimants
    submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Claims are open;
    both tokens still let this contract mint. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: SegmentsAirdrop: Million Pieces claims need a signature of one key set at deployment, and claimants submit it. PQ-17 INFORMATIONAL, liveness, unf"
  claims: "37110887245b01826f0fd3cf30260e413bab0a6ead27a13bfeb90d03f39d3ce3"
related: []
---

## What happens

Users claim Million Pieces NFTs and PIECE tokens here with a signature of one key set at deployment. Claims are open: the contract can still mint PIECE. One claim is from August 2021. If the key's account takes real code, claims revert: users send them and cannot make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x2d73dd7b991eb1cd33a8e26f222b4df1986a5262#code) accepts the named owner as sender and reverts unless the signature recovers to the stored signer.
- [This claim](https://etherscan.io/tx/0x9aa29e75c9edec984e19f6a981514c17afc01c69d6661bd53ca21f2b9d2c4d08) went through in August 2021.

## Reviewer notes

### Mechanism

claim (lines 48-67) requires the caller to be the owner named in the claim and the nonce to be unused for it. getSignerAddress (69-87) hashes the nonce, owner, token ids and amount and recovers the signer with OpenZeppelin ECDSA; line 59 requires it to equal millionPiecesSigner. An empty recovery reverts in the library. millionPiecesSigner is written in the constructor (41) and nowhere else; the contract's own functions are claim and the view getSignerAddress, and the address is not a proxy. The user must send the claim, so the signer cannot send it for the user, and the user cannot make the signer's account vouch: third-party.

State: open. The contract has no pause, cap or date and still holds the PIECE minting role. In the NFT contract its call passes the access check too: a probe mint is refused for its token id, while another account is refused as unauthorized. The signer has no code and nonce 0. The last claim found is of 23 August 2021 (a lead from XATU), so whether signed claims are still outstanding was not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared.
- Ruled out: a setter or upgrade for the key: one write, in the constructor.
- Ruled out: closed for good: both tokens still accept this contract as a minter.
- Ruled out: a signature relied on earlier and checked later: nothing here shows that a user gave something for a claim.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.
- Ruled out: tokens held by the contract were not read; the card claims nothing about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
