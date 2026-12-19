---
id: angryfrogs-0ce17874-fixed-signer
format: 2
title: Private mints fail for buyers if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and no function can replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  name: AngryFrogs
  code: verified
  code_url: https://etherscan.io/address/0x0ce17874722e31c6604b8b4b41ebc44a72502b83#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1642463fe605a54e2cac23601fda99815622a4be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Keep the mint signer's account free of real code while the private sale can still be reopened; only a new
  deployment could replace it.
evidence_level: source
checks:
- id: recovery
  source: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  file: AngryFrogs.sol
  line: 210
  has: address signatory = ecrecover(digest, v, r, s);
  says: the private mint recovers the signature with the precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare-admin
  source: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  file: AngryFrogs.sol
  line: 211
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must equal the stored admin or the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer-set-once
  source: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  file: AngryFrogs.sol
  lines:
  - 57
  - 65
  has: admin = _admin;
  says: the constructor sets the mint signer once from its argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-functions
  source: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  file: Ownable.sol
  lines:
  - 58
  - 73
  has: function transferOwnership
  says: the ownership functions change only Ownable's owner, not the mint signer
  for:
  - justification
  - what
- id: sale-toggle
  source: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  file: AngryFrogs.sol
  lines:
  - 89
  - 91
  has: function setPrivateSaleStatus(bool status) external onlyOwner
  says: the owner can turn the private sale back on
  for:
  - action
  - what
- id: admin-slot
  storage: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  slot: '0x0a'
  is: '0x0000000000000000000004b9aaca1ad41cb19f6c21aa512cec2765d87698000a'
  says: the stored mint signer is 0x04b9aaca1ad41cb19f6c21aa512cec2765d87698, the address the 2023 private mints
    recovered
  for:
  - notes
- id: signer-eoa
  code: '0x04b9aaca1ad41cb19f6c21aa512cec2765d87698'
  is: empty
  says: the signer account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x04b9aaca1ad41cb19f6c21aa512cec2765d87698'
  is: 0
  says: the signer has never sent a transaction; it only signs off chain
  for:
  - notes
- id: sale-state
  call: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  fn: privateSale()(bool)
  is: false
  says: the private sale is closed at the block
  for:
  - evidence-2
  - what
- id: owner-is
  call: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  fn: owner()(address)
  is: '0x1642463fe605a54e2cac23601fda99815622a4be'
  says: the owner that can reopen the private sale
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x1642463fe605a54e2cac23601fda99815622a4be'
  is: 221
  says: the owner account has sent 221 transactions
  for:
  - notes
- id: mint-2023
  tx: '0xaa2d4292f346107c274eabc978838dbb382046762759e8147262ab2235748024'
  to: '0x0ce17874722e31c6604b8b4b41ebc44a72502b83'
  ok: true
  says: a real private mint paid 0.069 ETH for one token in April 2023
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ce17874, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL and corrected the root: PQ-17 fixed-signer migration notice, not
    rotate-signer. The private-sale mint quotes ecrecover against a constructor-set signer at slot 0x0a that nothing
    can replace (Ownable''s transfer and renounce touch only slot 0), so if that signer''s account takes real code
    every private mint reverts. Dormant at the block (privateSale false, signer key nonce 0, presumed live) but
    reopenable: a live owner at 221 transactions can restart the sale. Signature-free fallbacks stay open (public
    sale and mintByOwner). Both readers agree.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim checks out: source shows the private mint's ecrecover must equal the constructor-set admin (lines 210-211, 64) with no setter, and the node reads the sale closed, the signer code-less and the owner live."
  claims: "2230535e7a04847bc0d9e17a55322339756b703a975f1c0180e3b723b3b6e659"
related: []
---

## What happens

The private sale mints only with a signature checked against an admin address set at deployment; no function can replace that signer. The sale is closed at the block; the owner can reopen it. If the signer's account takes real code, every private mint fails; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x0ce17874722e31c6604b8b4b41ebc44a72502b83#code) recovers the buyer's signature and requires it to equal the admin set at deployment.
- A [real private mint](https://etherscan.io/tx/0xaa2d4292f346107c274eabc978838dbb382046762759e8147262ab2235748024) paid 0.069 ETH for one token in April 2023; the sale is closed at the block.

## Reviewer notes

### Mechanism

mintByUserPrivate (AngryFrogs.sol lines 179-219) requires the private sale flag, an unused buyer address, tx.origin equal to msg.sender, room under the cap and at least the mint price. It hashes the EIP-712 domain (collection name, chainId, this address) with MINT_TYPEHASH over (msg.sender, _numberOfTokens), recovers the digest with ecrecover (line 210) and requires the result to equal the private admin (line 211). The admin is written once, in the constructor (line 64), from its argument; no other line writes it. The owner's functions (setMintPrice, setMaxByMint, setCount, the three sale-flag setters, setContractAddress, setRaccoonOwners, setDiamond, setBaseURI) and Ownable's transferOwnership and renounceOwnership write other slots; the mint signer sits at slot 10 packed with maxByMint and reads 0x04b9aaca1ad41cb19f6c21aa512cec2765d87698 at block 26,438,999, the address the study's recovery table shows in 228 private mints of April 2023. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the require fails and the mint reverts before any token or ETH moves; a signer holding only an EIP-7702 delegation still recovers. The other mint and claim paths check no signature, and mintByOwner lets the owner mint to anyone while the public sale is open, which it is.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the verified source has no isValidSignature check; its only ecrecover is in the private mint.
- Ruled out: A setter for the mint signer: the old row claimed transferring ownership hands the signer over; renounceOwnership and transferOwnership write only Ownable's owner (slot 0), and no line writes the signer after the constructor.
- Ruled out: Other signature paths: mintByUser, mintByOwner, mintByDiamond, claimByMeta and claimByRaccoon recover nothing, so the change reaches only the private mint.
- Ruled out: Closure of the path: the sale flag is off but its onlyOwner setter remains and the owner account is an active EOA (221 transactions), so the path is dormant, not closed.
- Ruled out: Copies and dependents: the dossier lists no other address running this code and none calling into it.
- Ruled out: Replays: the family has no replay records; the latest traced transactions (selectors 0xcef6d209, 0xa22cb465, 0xe9ae5c53) did not call the private mint (0xd347c09c), so there is no replay to cite.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
