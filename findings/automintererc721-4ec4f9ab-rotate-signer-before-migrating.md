---
id: automintererc721-4ec4f9ab-rotate-signer-before-migrating
format: 2
title: FRESH POTATO voucher mints stop if a signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A voucher key has no setter; mints then need the owner's key, which ownership transfer can replace.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  name: AutoMinterERC721
  code: verified
  code_url: https://etherscan.io/address/0xec863202b54cc8d5937b2071e9f3a0d509d335a2#code
  proxy_of: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  copies: 1
  upgradeable: 'no'
  admin: '0xf703cf79250ac338d0ad35efbc8da4be13bd7119'
value:
  usd: 345
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Sign vouchers with the owner key, and rotate it with transferOwnership, before either signer's account takes
  real code.
evidence_level: source
checks:
- id: clonetarget
  bytecode: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  has: 363d3d373d3d3d363d73ec863202b54cc8d5937b2071e9f3a0d509d335a2
  says: the clone's runtime bytecode is the standard stub and hard-codes the implementation as its delegate target
  for:
  - notes
- id: recover1
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: contracts/AutoMinterERC721.sol
  lines:
  - 138
  - 147
  has: require(signer == owner() || signer == whiteListSignerAddress
  says: mintWithSignature takes the voucher as calldata and requires its signer to be the owner or the stored signer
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
  says: the second mintWithSignature overload checks the voucher the same way
  for:
  - notes
- id: init
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: contracts/AutoMinterERC721.sol
  line: 78
  has: whiteListSignerAddress = whiteListSignerAddress_;
  says: initialize, the creation entry, writes the stored signer
  for:
  - evidence-2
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
  - evidence-3
  - justification
- id: sweep
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: contracts/AutoMinterERC721.sol
  line: 344
  has: function transferBalance(address payable to, uint256 ammount) onlyOwner() public
  says: the only ETH exit is the owner-only transferBalance, which sends a tenth to a fixed share address
  for:
  - whose
- id: precompile
  source: '0xec863202b54cc8d5937b2071e9f3a0d509d335a2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile directly, with no fixed gas amount
  for:
  - notes
- id: owner
  call: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  fn: owner()(address)
  is: '0xf703cf79250ac338d0ad35efbc8da4be13bd7119'
  says: the owner at the read
  for:
  - action
  - justification
- id: ownercode
  code: '0xf703cf79250ac338d0ad35efbc8da4be13bd7119'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: ownernonce
  nonce: '0xf703cf79250ac338d0ad35efbc8da4be13bd7119'
  is: 21
  says: the owner has sent transactions and is live
  for:
  - notes
- id: passsigner
  storage: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  slot: 208
  is: '0x000000000000000000000000de5eaeaedbcccd305230d934f018877ef800b65e'
  says: the stored signer, read from the slot the confirmed layout gives it
  for:
  - evidence-2
  - what
- id: signercode
  code: '0xde5eaeaedbcccd305230d934f018877ef800b65e'
  is: empty
  says: the stored signer's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xde5eaeaedbcccd305230d934f018877ef800b65e'
  is: 0
  says: the stored signer's key has never sent a transaction
  for:
  - notes
- id: namecheck
  call: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  fn: name()(string)
  is: FRESH POTATO
  says: the collection's name
  for:
  - notes
- id: pubopen
  call: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  fn: isPublicMintingEnabled()(bool)
  is: true
  says: public random minting is on
  for:
  - evidence-3
  - what
- id: remaining
  call: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  fn: remaining()(uint256)
  is: 517
  says: 517 mints remain of the sale
  for:
  - evidence-3
- id: minted
  call: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  fn: ownerOf(uint256)(address)
  args:
  - '2'
  is: '0x972521d0e4d3e1d3509c8449ffe119f8038d82ea'
  says: 'token 2 is minted: the sale has run'
  for:
  - notes
- id: fee
  call: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  fn: mintFee()(uint256)
  is: 10000000000000000
  says: the mint fee is 0.01 ether
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  is: 191000000000000000
  says: the contract holds 0.191 ether
  for:
  - whose
- id: withdrawn
  call: '0x4ec4f9abdefe62cbbed65a6ade33635ede477d8b'
  fn: ammountWithdrawn()(uint256)
  is: 0
  says: nothing has been withdrawn
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ec4f9ab, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A FRESH POTATO NFT sale clone (AutoMinterERC721 implementation verified; 0.34 ETH held, the operator''s
    own fees) mints with vouchers signed by its owner or by a second whitelist signer written once at initialize;
    buyers submit the vouchers, and the sale is open with 517 mints left. PQ-17, INFORMATIONAL, with unfixed: third-party
    on the stored signer — its slot-208 key (layout pinned by six public getters; this clone''s layout sits 50 slots
    below a plain OpenZeppelin v4 reading, so the sibling''s slot number must not be reused) has no setter and no
    upgrade path, and the buyer''s call cannot run the signer''s code, so its vouchers stop; the card states public
    random minting needs none. The author''s draft was accepted (with the correction that this implementation has
    no totalSupply, so minting is evidenced by ownerOf); the refuter agreed after confirming the layout and the
    coverage split. The model check accepted.'
- who: "reader-177"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: mintWithSignature recovers and requires the voucher signer to be the owner or the init-set stored signer (slot 208, layout confirmed by six public getters), the initializer is spent with no setter and no ERC-1271 fallback, both keys are code-less EOAs, and the covered split (owner replaceable, stored signer not) supports the third-party reason"
  claims: "4f2993620eed93a6720b16e546b75bd84feefdf27aa277f3b3fe7763b8ed647c"
related: []
---

## What happens

This NFT sale mints with vouchers signed by its owner or a signer fixed at creation; buyers submit them. If a signer's account takes real code, its vouchers stop: the signer's code cannot vouch in the buyer's call. Public random minting needs no signature; an EIP-7702 delegation still works.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xec863202b54cc8d5937b2071e9f3a0d509d335a2#code) recovers the voucher signer with ECDSA and requires the owner or the stored signer.
- [initialize](https://etherscan.io/address/0xec863202b54cc8d5937b2071e9f3a0d509d335a2#code) sets the stored signer once, when the collection was created; it has no setter.
- [transferOwnership](https://etherscan.io/address/0xec863202b54cc8d5937b2071e9f3a0d509d335a2#code) hands ownership to a new key; public random minting is open with 517 mints left.

## Reviewer notes

### Mechanism

An EIP-1167 clone of the AutoMinterERC721 implementation 0xec863202b54cc8d5937b2071e9f3a0d509d335a2, its target fixed in the bytecode; the implementation is not a proxy, so nothing upgrades it. mintWithSignature (lines 138-173 and 177-218) recovers the voucher's eth-signed hash with ECDSA and requires the signer to equal owner() or whiteListSignerAddress (lines 147, 189), then applies the fee rule and mints. The comparison is plain, with no ERC-1271 branch; the ECDSA library calls the precompile with no gas cap. whiteListSignerAddress is private, written only in initialize (line 78), with no setter and no upgrade path: that key is never replaceable. transferOwnership (lines 68-70) hands ownership to a new key. The storage layout was confirmed against public getters, so the stored signer was read from slot 208. At the read the owner has no code and 21 transactions, the stored signer has no code and no transactions (presumed live), public random minting is on with 517 mints left, tokens 2 and 3 are minted, and nothing of the 0.191 ETH held is withdrawn; its only ETH exit is the owner-only transferBalance, so the balance is the operator's. Under the amended text the buyer sends the call; only the signer's own code could vouch and it never runs there. The stored signer's key has no replacement path (unfixed: third-party). The owner key is replaceable on a direct call; its holder can rotate before or after migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check compares the recovered address only (lines 147, 189); the bundled ECDSA library has no ERC-1271 branch.
- Ruled out: a setter for the stored signer: whiteListSignerAddress is written only in initialize (line 78) in the verified bundle, and the clone's fixed target is not a proxy, so no upgrade replaces it either.
- Ruled out: the stored signer missing from storage: slot 208 holds it, not zero (passsigner), and the owner is not zero (owner), so a failed recovery matches neither key.
- Ruled out: the signed path being closed: public random minting is on and 517 of the mints remain (pubopen, remaining), and minted tokens 2 and 3 show the sale ran (minted).
- Ruled out: the owner key being dead: it is an account without code that has sent 21 transactions (ownercode, ownernonce).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA over the precompile, which forwards all remaining gas (precompile).
- Ruled out: this being a signature another party acted on before the check: the voucher is checked and the mint happens in the same call, so nothing is released before the check.
- Ruled out: a sender-gas-limits row folded into this notice: the dossier's tables record no replay or failing transaction for this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
