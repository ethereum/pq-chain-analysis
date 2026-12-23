---
id: glaxius-9d7fea28-fixed-signer
format: 2
title: Glaxius voucher mints stop if its admin account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fixed admin key; if its account takes real code, voucher holders lose the mint and only a new contract
  restores it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  name: Glaxius
  code: verified
  code_url: https://etherscan.io/address/0x9d7fea28bafc480b42f92ef855ef227334ae805d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe374c74a6869a39c4ac496102c6960bebec524eb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the admin account free of real code, or deploy a new contract with a new signer, before the admin migrates.
evidence_level: source
checks:
- id: ctor
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1680
  has: admin = msg.sender;
  says: the constructor sets admin to the deployer once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin-decl
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1670
  has: address private admin;
  says: admin is a private stored address with no getter
  for:
  - what
- id: no-admin-store
  bytecode: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  has: 600d55
  absent: true
  says: the runtime code has no SSTORE to slot 13, where admin is kept
  for:
  - action
  - justification
  - what
- id: recover
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1862
  has: return messageHash.recover(signature);
  says: the whitelist voucher is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: recover-free
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1868
  has: return messageHash.recover(signature);
  says: the free-mint voucher is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: hash
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1855
  has: 'return isFree ? keccak256(abi.encodePacked(buyer,"FREE")) : keccak256(abi.encodePacked(buyer));'
  says: the voucher message is the buyer string, with FREE appended for free mints
  for:
  - evidence-1
  - what
- id: compare
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1736
  has: require(admin == _verifyWhiteList(buyer,signature), "Signature not verified");
  says: whitelist mint requires the recovered address to equal admin
  for:
  - evidence-1
  - justification
  - what
- id: compare-free
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1722
  has: require(admin == _verifyFreeMint(buyer,signature), "Signature not verified");
  says: free claim requires the recovered address to equal admin
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 352
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover with all remaining gas
  for:
  - what
- id: wl-public
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  lines:
  - 1822
  - 1831
  has: external
  says: whiteListMint is external and payable, so the minter sends the call
  for:
  - justification
  - what
- id: mint-to-caller
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1837
  has: _safeMint(msg.sender, tokenId);
  says: whiteListMint mints to its caller
  for:
  - justification
  - what
- id: claim-to-caller
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  line: 1801
  has: _safeMint(msg.sender, tokenId);
  says: claimNFT mints to its caller
  for:
  - what
- id: team-mint
  source: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  file: Glaxius.sol
  lines:
  - 1842
  - 1846
  has: onlyOwner
  says: teamMint is owner-only and needs no voucher
  for:
  - notes
- id: whitelist-open
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: whiteListMint(uint256,bytes,string)
  args:
  - 1
  - 0x
  - alice
  reverts_with: 'ECDSA: invalid signature length'
  from: '0x00000000000000000000000000000000000000aa'
  says: the whitelist sale is open and the call reaches signature recovery
  for:
  - evidence-2
  - what
- id: free-open
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: claimNFT(uint256,bytes,string)
  args:
  - 1
  - 0x
  - alice
  reverts_with: 'ECDSA: invalid signature length'
  from: '0x00000000000000000000000000000000000000aa'
  says: the free claim is open and reaches signature recovery
  for:
  - what
- id: public-closed
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: mint(uint256)
  args:
  - 1
  reverts_with: WhiteList sale has not started
  from: '0x00000000000000000000000000000000000000aa'
  says: the public sale is not started at the block
  for:
  - evidence-2
  - what
- id: total-supply
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: totalSupply()(uint256)
  is: 111
  says: 111 tokens are minted at the block
  for:
  - evidence-2
- id: max-supply
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: maxSupply()(uint256)
  is: 1753
  says: the supply cap is 1,753
  for:
  - evidence-2
- id: admin-slot
  storage: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000d'
  is: '0x000000000000000000000000e374c74a6869a39c4ac496102c6960bebec524eb'
  says: slot 13 holds the admin address 0xe374...24eb
  for:
  - evidence-3
- id: admin-code
  code: '0xe374c74a6869a39c4ac496102c6960bebec524eb'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: admin-nonce
  nonce: '0xe374c74a6869a39c4ac496102c6960bebec524eb'
  is: 130
  says: the admin account has sent 130 transactions
  for:
  - evidence-3
- id: no-1271
  selector: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  selector: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
  - what
- id: no-set-admin
  selector: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: setAdmin(address)
  absent: true
  says: the code has no setAdmin function
  for:
  - action
  - justification
- id: no-set-signer
  selector: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
- id: verify-live
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: _verifyWhiteList(string,bytes)(address)
  args:
  - alice
  - '0x88f1fb5bd6e2c9ef465072c23cf2a0c36be7321e86c2174e4307157800e0fd6b57b3c3160b6ff5346b294bc9c0a828d45f954b6ed475b9e6fbe6c8a00f6b446c1b'
  is: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  says: the public verify function recovers the voucher signer 0xf39F...2266
  for:
  - what
- id: whitelist-refused
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: whiteListMint(uint256,bytes,string)
  args:
  - 1
  - '0x88f1fb5bd6e2c9ef465072c23cf2a0c36be7321e86c2174e4307157800e0fd6b57b3c3160b6ff5346b294bc9c0a828d45f954b6ed475b9e6fbe6c8a00f6b446c1b'
  - alice
  reverts_with: Signature not verified
  from: '0x00000000000000000000000000000000000000aa'
  says: a voucher signed by another key is refused, so the recovery must equal admin
  for:
  - what
- id: free-refused
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: claimNFT(uint256,bytes,string)
  args:
  - 1
  - '0x3ef7c3ee204c9be8e0aa4832da687f68f8baf91104137e0106f8547b225218863c9b7f9e318367d5287a11d8fc0f767ec1a874304d8733b0ade2bd8f1162071c1b'
  - alice
  reverts_with: Signature not verified
  from: '0x00000000000000000000000000000000000000aa'
  says: a free-mint voucher signed by another key is refused
  for:
  - what
- id: owner
  call: '0x9d7fea28bafc480b42f92ef855ef227334ae805d'
  fn: owner()(address)
  is: '0xe374c74a6869a39c4ac496102c6960bebec524eb'
  says: owner() returns the same address as admin at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9d7fea28, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Glaxius''s whitelist and free mints recover a voucher signer with ECDSA and require it to equal the
    admin key set in the constructor (slot 13), with no setter and no ERC-1271 path. Kept as PQ-17 fixed-signer,
    INFORMATIONAL, impact liveness, unfixed third-party: minters submit the vouchers and lose the mint if the admin
    account takes real code; the signer loses nothing and cannot vouch in the minter''s call. At the block the whitelist
    sale is open, the public sale closed, 111 of 1,753 minted, and the admin account has no code. The refuter agreed;
    no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the constructor sets admin (slot 13) and both whitelist and free mints recover the voucher with ECDSA and require it to equal admin; no setter or ERC-1271 exists, so once the admin account takes real code voucher holders lose the mint while the admin loses nothing (unfixed third-party); the whitelist sale is open at the block."
  claims: "e80d60d2abab21267898c626eb68298e24b3c4cc7196f639c32b2a8bd4d8c280"
related: []
---

## What happens

Glaxius mints whitelist and free NFTs on vouchers signed by an admin key fixed at deployment. At the block the whitelist sale is open; the public sale is closed. If the admin takes real code, recovery fails: voucher holders lose the mint, the admin does not, and neither warming nor a vouch helps.

## Evidence

- [The verified source](https://etherscan.io/address/0x9d7fea28bafc480b42f92ef855ef227334ae805d#code) sets admin in its constructor, recovers each voucher with ECDSA and requires the recovered address to equal admin.
- [At the block](https://etherscan.io/address/0x9d7fea28bafc480b42f92ef855ef227334ae805d) the whitelist sale is open, the public sale is closed, 111 of 1,753 tokens are minted, and the code has no ERC-1271 function.
- [The admin account](https://etherscan.io/address/0xe374c74a6869a39c4ac496102c6960bebec524eb) has no code at the block, has sent 130 transactions, and its address is held in slot 13.

## Reviewer notes

### Mechanism

Glaxius is an ERC-721 collection. The constructor sets admin = msg.sender (line 1680); the verified source writes admin nowhere else, and the runtime has no SSTORE to slot 13. checkWhiteList (1729-1743) requires whiteListStarted and admin == _verifyWhiteList(buyer, signature); _verifyWhiteList (1858-1863) hashes buyer, applies the EIP-191 prefix and calls ECDSA.recover. checkFreeMinter (1716-1728) does the same with buyer + "FREE" (1864-1869). whiteListMint (1822-1840) and claimNFT (1793-1804) are public, mint to msg.sender and never call the admin account. Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts and vouchers fail. The users hold the vouchers and send the call; the admin does not lose, the minter's transaction does not run the admin's code to vouch, and warming the signer only changes gas. Ownership can move and the owner can teamMint, but neither changes admin nor restores user vouchers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the runtime code.
- Ruled out: a way to replace admin: the verified source assigns admin only in the constructor (lines 1670 and 1680); the runtime has no SSTORE to slot 13, no setAdmin or setSigner selector, and no DELEGATECALL or CALLCODE.
- Ruled out: a closed path: whiteListMint and claimNFT both reach ECDSA recovery at the block, and totalSupply 111 is below maxSupply 1,753.
- Ruled out: a public alternative: mint reverts "WhiteList sale has not started" because the public sale is off, and teamMint is onlyOwner.
- Ruled out: a fixed gas limit: the library calls ecrecover with all remaining gas, so warming the signer does not change the empty return.
- Ruled out: the signer sending the check for users: whiteListMint and claimNFT mint to msg.sender, so the admin calling them would mint to itself, not use a holder's voucher.
- Ruled out: a vouch by the admin: the minter's transaction calls this contract, which never calls the admin account, and no wallet vouches today.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
