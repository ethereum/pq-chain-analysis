---
id: gsbdao-edf513b7-fixed-signer
format: 2
title: Users' mints stop if the admin wallet takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: the admin key is fixed in the code, so its wallet must keep no real code, or minting stops.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  name: GSBDAO
  code: verified
  code_url: https://etherscan.io/address/0xedf513b726a08d8dfd5870f4d345194600b24bdc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63c03e64039a3cdf546b4ea27b6aad79923d535c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the admin wallet's account without real code; an EIP-7702 delegation still lets its signatures mint.
evidence_level: source
checks:
- id: create-public
  source: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  file: GSBDAO.sol
  line: 2991
  has: function create( string memory picname, address payable transferAddress, bytes32 messageHash, bytes memory
    signature) public payable {
  says: 'create is public and payable: its caller is not restricted'
  for:
  - what
- id: create-require
  source: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  file: GSBDAO.sol
  line: 2992
  has: require(verifySig(messageHash, signature)==true, "signatuer invalid");
  says: create mints only when verifySig passes
  for:
  - evidence-1
  - what
- id: mint
  source: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  file: GSBDAO.sol
  line: 2993
  has: _safeMint(transferAddress, tokenCounter);
  says: create mints a token to the transfer address
  for:
  - notes
- id: sig-recover
  source: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  file: GSBDAO.sol
  line: 3014
  has: address signingAddress = ECDSA.recover(messageHash, signature);
  says: verifySig recovers the signer with ECDSA
  for:
  - what
- id: sig-compare
  source: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  file: GSBDAO.sol
  line: 3018
  has: bool valid = signingAddress == adminWalletAddress;
  says: the recovered signer must equal the admin address
  for:
  - evidence-1
  - what
- id: signer-decl
  source: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  file: GSBDAO.sol
  line: 2978
  has: address private adminWalletAddress = payable(0x63c03e64039a3cdF546b4ea27b6AAD79923d535C);
  says: the admin address is set in the code at declaration
  for:
  - justification
  - what
- id: ec-builtin
  source: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  file: GSBDAO.sol
  line: 242
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile call with no fixed gas
  for:
  - what
- id: storage
  storage: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  slot: 11
  is: '0x63c03e64039a3cdF546b4ea27b6AAD79923d535C'
  says: the stored admin address at the block is the admin wallet
  for:
  - justification
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'amended EIP-8151: real code stops recovery unless the account vouches in the same transaction'
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x63c03e64039a3cdf546b4ea27b6aad79923d535c'
  is: empty
  says: the admin wallet has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0x63c03e64039a3cdf546b4ea27b6aad79923d535c'
  is: 22
  says: the admin wallet had sent 22 transactions by the block
  for:
  - evidence-2
- id: minted
  call: '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  fn: tokenCounter()(uint256)
  is: 65
  says: 65 tokens have been minted by the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xedf513b726a08d8dfd5870f4d345194600b24bdc'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-edf513b7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GSBDAO (verified, not a proxy): create() is public payable and calls verifySig, which recovers the
    signature with ECDSA and requires the recovered address to equal adminWalletAddress, a private variable set
    once at declaration to 0x63c03e64... (no setter, no upgrade, no ERC-1271). Passing mints an NFT to transferAddress.
    Users submit the admin''s mint voucher and cannot make that key vouch, so unfixed: third-party, whose users,
    impact liveness. Path live at block: tokenCounter 65, admin account no code nonce 22. Refuter agreed with no
    objection; reader reworded create-public check says to remove the public broad caller phrase.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: create() mints only on an ECDSA signature recovering to the fixed adminWalletAddress; users submit the voucher and cannot make the key vouch."
  claims: "f08f4be5461fb91f298ce9eb8ec40738ac158c0795987c0000610a4f7c33e75e"
related: []
---

## What happens

Minting needs a signature from one admin address, set in the code. If the admin wallet takes real code, its signatures stop recovering, and mints fail. Only the admin's own code can vouch for a signature, in the same transaction. Today the admin wallet has no code, and 65 tokens have been minted.

## Evidence

- [The mint check](https://etherscan.io/address/0xedf513b726a08d8dfd5870f4d345194600b24bdc#code) accepts a signature only when it recovers to the admin address.
- [The admin wallet](https://etherscan.io/address/0x63c03e64039a3cdf546b4ea27b6aad79923d535c) had no code and had sent 22 transactions by the block.
- [The contract](https://etherscan.io/address/0xedf513b726a08d8dfd5870f4d345194600b24bdc#readContract) reports 65 tokens minted at the block.

## Reviewer notes

### Mechanism

create (public, payable, anyone may call) requires verifySig (line 2992), which rejects a signature already used (3012), recovers the signer with ECDSA (3014; the ecrecover builtin at 242, with no fixed gas), requires it to equal adminWalletAddress (3018 and 3020), then marks the signature used (3022). create then mints with _safeMint (2993), the only mint in the contract. adminWalletAddress is set once, by its declaration (2978), to the address owner() returns; the constructor sets only tokenCounter (2988). transferOwnership changes the owner slot only (396-406), which verifySig does not read. Under the amended EIP-8151 text, ecrecover returns an account's address only when its raw code is empty or an EIP-7702 delegation indicator, or when the account vouches for that signature in the same transaction after its own code has run. So once the admin wallet takes real code, verifySig fails for users. At the block the admin wallet has no code (0 bytes), nonce 22; tokenCounter is 65; the contract's ETH balance is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Replacing the key: the file names adminWalletAddress at its declaration (2978), in the comparison (3018) and in withdrawToken's sender check (3044). No line assigns it again. The tool reads no proxy, no upgrade selector and no DELEGATECALL opcode in the code at the block, so the code is not upgradeable.
- Ruled out: Owner: moving ownership sets the owner slot only (406); the comparison reads adminWalletAddress, so the owner can move the owner but not the signer.
- Ruled out: Warm signer: the recovery is the ecrecover builtin with no fixed gas (242), so warming the admin wallet does not help. The failure comes from the code rule, not the price.
- Ruled out: Who sends: the users who hold the admin's voucher send create. The admin's own code is not in that transaction, so no vouch exists: this is third-party (unfixed).
- Ruled out: Live: the admin wallet is an account with no code at the block, and 65 tokens have been minted by create. The contract has no pause or close line on create; the path is open.
- Ruled out: Withdrawal: withdrawToken (3043-3046) pays the ETH balance to an address the admin names; the ETH balance is 0 at the block, so nothing is taken through it.
- Ruled out: Copies and dependents: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
