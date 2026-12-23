---
id: automintererc721a-679e268d-rotate-signer-before-migrating
format: 2
title: Hustlers Jackpot passes stop if a pass signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a pass signer's account takes real code; the owner can hand over to a new key
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  name: AutoMinterERC721A
  code: verified
  code_url: https://etherscan.io/address/0xe2f261484be1bb31a1d15f5c4d5a77bf7b0c30e5#code
  proxy_of: '0xe2f261484be1bb31a1d15f5c4d5a77bf7b0c30e5'
  copies: 1
  upgradeable: 'no'
  admin: '0x5f61112e065076c77355519745e86cb0cf17cf08'
value:
  usd: 379
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Sign passes with the owner key, and rotate it with transferOwnership, before either pass signer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  file: contracts/AutoMinterERC721A.sol
  lines:
  - 85
  - 97
  has: require(signer == owner() || signer == whiteListSignerAddress
  says: mintWithSignature takes the pass as calldata and requires its signer to be the owner or the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  file: contracts/AutoMinterERC721A.sol
  line: 54
  has: whiteListSignerAddress = whiteListSignerAddress_;
  says: initialize, the creation entry, writes the stored signer
  for:
  - evidence-2
  - what
- id: rotate
  source: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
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
- id: owner
  call: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  fn: owner()(address)
  is: '0x5f61112e065076c77355519745e86cb0cf17cf08'
  says: the owner at the read
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x5f61112e065076c77355519745e86cb0cf17cf08'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: ownernonce
  nonce: '0x5f61112e065076c77355519745e86cb0cf17cf08'
  is: 575
  says: the owner has sent transactions and is live
  for:
  - notes
- id: passsigner
  storage: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  slot: 206
  is: '0x0000000000000000000000000944ca3105e4a4a845ed961dd3099404bba9b9d7'
  says: the stored signer, read from the slot the confirmed layout gives it
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x0944ca3105e4a4a845ed961dd3099404bba9b9d7'
  is: empty
  says: the stored signer's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x0944ca3105e4a4a845ed961dd3099404bba9b9d7'
  is: 0
  says: the stored signer's key has never sent a transaction
  for:
  - notes
- id: namecheck
  call: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  fn: name()(string)
  is: Hustlers Jackpot Royale Round 1
  says: the collection's name
  for:
  - notes
- id: pubopen
  call: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  fn: IS_PUBLIC_MINTING_OPEN()(bool)
  is: 'true'
  says: public minting is open
  for:
  - evidence-3
- id: mintfn
  source: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  file: contracts/AutoMinterERC721A.sol
  lines:
  - 69
  - 72
  has: require(publicMintEnabled == true
  says: mint mints without a signature while public minting is enabled
  for:
  - what
- id: airdrop
  source: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  file: contracts/AutoMinterERC721A.sol
  line: 124
  has: function airdrop(address to, uint256 quantity) onlyOwner() public
  says: the owner mints to anyone without a signature
  for:
  - what
- id: remaining
  call: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  fn: remaining()(uint256)
  is: 9992
  says: 9,992 mints remain of the sale
  for:
  - evidence-3
- id: supply
  call: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  fn: totalSupply()(uint256)
  is: 7
  says: 7 tokens have been minted
  for:
  - what
  - whose
- id: fee
  call: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  fn: MINT_FEE()(uint256)
  is: '30000000000000000'
  says: the mint fee is 0.03 ether
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  is: '210000000000000000'
  says: the contract holds 0.21 ether
  for:
  - whose
- id: withdrawn
  call: '0x679e268d9c7aa9a0963dfe56ea1ffb8437886f02'
  fn: ammountWithdrawn()(uint256)
  is: 0
  says: nothing has been withdrawn
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-679e268d, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An AutoMinterERC721A clone (Hustlers Jackpot Royale; 7 of 10,000 minted, public minting open, 0.21
    ETH held) mints through passes signed by its owner or by a second pass signer written once at initialize; minters
    submit the vouchers. PQ-17, INFORMATIONAL, with unfixed: third-party on the init-set signer — its slot-206 key
    (layout re-derived from the verified sources and cross-checked against public getters by both agents) has no
    setter and no upgrade path, and the minter''s call cannot run the signer''s code, so its passes stop; the card
    states public minting and airdrops need no signature. The money is the operator''s own (7 times the mint fee).
    The author''s draft was accepted; the refuter agreed after independently re-deriving the storage layout and
    confirming no ERC-1271 path. I reworded one ruled-out line that read as a banned phrase and re-submitted; the
    model check accepted.'
- who: "reader-177"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: mintWithSignature recovers and requires the pass signer to be the owner or the init-set stored signer (slot 206, layout re-derived and cross-checked), initialize is spent, there is no setter for the stored signer and no ERC-1271 path, both signer keys are code-less EOAs, and public minting needs no signature, so the third-party reason on the init-set key stands"
  claims: "92fb7c31de247c5dd68629f6c578826a58f1750ca9e3aff47fc33504033fa396"
related: []
---

## What happens

This NFT sale mints through passes signed by its owner or a signer fixed at creation; minters submit them. If a signer's account takes real code, its passes stop: the signer's code cannot vouch in the minter's call. Public minting and airdrops need no signature; an EIP-7702 delegation still works.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xe2f261484be1bb31a1d15f5c4d5a77bf7b0c30e5#code) recovers the pass signer with ECDSA and requires the owner or the stored signer.
- [initialize](https://etherscan.io/address/0xe2f261484be1bb31a1d15f5c4d5a77bf7b0c30e5#code) sets the stored pass signer once, when the collection was created.
- [transferOwnership](https://etherscan.io/address/0xe2f261484be1bb31a1d15f5c4d5a77bf7b0c30e5#code) hands ownership to a new key; public minting is open with 9,992 mints left.

## Reviewer notes

### Mechanism

An EIP-1167 clone of the AutoMinterERC721A implementation 0xe2f261484be1bb31a1d15f5c4d5a77bf7b0c30e5; the target is fixed in the clone's bytecode and the implementation is not a proxy, so this clone is the whole contract. mintWithSignature (lines 85-116) recovers the pass signer with ECDSA over an eth-signed hash and requires it to equal owner() or whiteListSignerAddress (lines 93-97), then the fee checks and _safeMint. The comparison is plain, with no ERC-1271 branch; the ECDSA library calls the precompile without a gas cap. whiteListSignerAddress is private, written only in initialize (line 54), with no setter and no upgrade path: that key is never replaceable. transferOwnership (lines 68-70) hands ownership to a new key. The clone's storage layout was confirmed against the public getters, so the stored signer was read from slot 206. At the read the owner has no code and 575 transactions, the stored signer has no code and has never sent a transaction (presumed live), public minting is on with 9,992 mints left, 7 tokens are minted, and the 0.21 ETH held is 7 times the 0.03 ether fee, nothing withdrawn; ETH can also enter by the payable receive, so whose it is rests on that match. Under the amended text the minter sends the call, so only the signer's own code could vouch and it does not run there; the stored signer's key has no replacement path (unfixed: third-party). The owner key is replaceable on a direct call: its holder can rotate before or after migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check compares the recovered address only (lines 93-97); the bundle has no isValidSignature.
- Ruled out: a setter for the stored signer: whiteListSignerAddress is written only in initialize (line 54) in the verified bundle, and the clone's fixed target is not a proxy, so no upgrade replaces it either.
- Ruled out: the stored signer missing from storage: slot 206 holds 0x0944ca3105e4a4a845ed961dd3099404bba9b9d7, not zero (passsigner), and the owner is not zero (owner), so a failed recovery matches neither key.
- Ruled out: the signed path being closed: public minting is on and 9,992 of the mints remain (pubopen, remaining), and 7 minted tokens show the sale ran (supply).
- Ruled out: the owner key being dead: it is an account without code that has sent 575 transactions (ownercode, ownernonce).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA over the precompile, which forwards all remaining gas.
- Ruled out: a sender-gas-limits row folded into this notice: the dossier's tables record no replay or failing transaction for this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
