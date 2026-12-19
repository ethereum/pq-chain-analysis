---
id: blockpartycontract-72b2c16b-rotate-signer-before-migrating
format: 2
title: Blockparty voucher signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers stop verifying if the owner's account takes real code unless it answers ERC-1271; the owner
  can rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  name: BlockpartyContract
  code: verified
  code_url: https://etherscan.io/address/0x72b2c16baa31413dfac4c10fe8d939cefe41e76a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership with a new key before the owner's account takes real code, or make its code answer
  ERC-1271 and accept the fee.
evidence_level: source
checks:
- id: contract
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: contracts/BlockpartyContract.sol
  line: 19
  has: contract BlockpartyContract is ERC165, ERC721URIStorage, EIP712, AccessControl, Ownable {
  says: the verified contract is BlockpartyContract, an ERC-721 with Ownable
  for:
  - what
- id: redeem
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: contracts/BlockpartyContract.sol
  line: 109
  has: require(_verify(voucher), "Signature is invalid");
  says: redeem rejects a voucher whose signature check fails
  for:
  - evidence-1
  - what
- id: mint
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: contracts/BlockpartyContract.sol
  lines:
  - 120
  - 125
  has: _safeMint(voucher.from, tokenId);
  says: redeem mints the token to the voucher creator and transfers it to the buyer
  for:
  - evidence-3
  - what
- id: verify
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: contracts/BlockpartyContract.sol
  line: 169
  has: return SignatureChecker.isValidSignatureNow(owner(), digest, voucher.signature);
  says: each voucher is checked against the current owner with SignatureChecker
  for:
  - evidence-1
  - justification
  - what
- id: checker-ecdsa
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 30
  has: ECDSA.tryRecover(hash, signature);
  says: SignatureChecker recovers the signature with ECDSA first
  for:
  - evidence-1
  - justification
  - what
- id: checker-1271
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 37
  has: signer.staticcall(
  says: when the recovery fails, the signer is asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: fee
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: contracts/BlockpartyContract.sol
  line: 130
  has: payable(owner()).transfer(cut);
  says: redeem pays the owner the platform fee with a 2,300-gas transfer
  for:
  - notes
- id: owner-getter
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 36
  has: return _owner;
  says: owner() returns the stored _owner
  for:
  - notes
- id: rotate
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 62
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner replaces the key with transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-owner
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 71
  - 75
  has: _owner = newOwner;
  says: transferOwnership stores the new owner that owner() returns
  for:
  - action
  - evidence-2
  - what
- id: onlyowner
  source: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the current owner passes the onlyOwner check
  for:
  - action
  - evidence-2
  - what
- id: owner-call
  call: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  fn: owner()(address)
  is: '0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75'
  says: the stored owner at the block is 0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75'
  is: 11
  says: the owner account has sent 11 transactions
  for:
  - justification
- id: can-rotate
  call: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75'
  is: null
  says: a call from the owner to transferOwnership succeeds at the block
  for:
  - action
  - justification
  - what
- id: not-owner
  call: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'a call from another account reverts with Ownable: caller is not the owner'
  for:
  - action
- id: counter
  storage: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  slot: 12
  is: 8
  says: the token counter in slot 12 is 8, so eight vouchers have been redeemed
  for:
  - evidence-3
  - what
- id: token-7
  call: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  fn: ownerOf(uint256)(address)
  args:
  - 7
  is: '0x0aEc34AFF2532315f9c8047A3B0Cee89014384Cb'
  says: token 7 exists and is owned by 0x0aEc34AFF2532315f9c8047A3B0Cee89014384Cb
  for:
  - evidence-3
  - what
- id: token-8
  call: '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  fn: ownerOf(uint256)(address)
  args:
  - 8
  reverts_with: 'ERC721: owner query for nonexistent token'
  says: token 8 does not exist, so eight tokens were minted
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72b2c16baa31413dfac4c10fe8d939cefe41e76a'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-72b2c16b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: BlockpartyContract 0x72b2c16baa31413dfac4c10fe8d939cefe41e76a checks each
    voucher with SignatureChecker against owner() (BlockpartyContract.sol 169: ECDSA, then ERC-1271 for an owner
    with code); the owner is 0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75 (no code, nonce 11) and can call transferOwnership
    to rotate first; redeem also pays owner() with a 2,300-gas transfer. 8 tokens are minted (ownerOf(7) exists,
    ownerOf(8) reverts); 0 calls in 90 days and no ETH held. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Voucher check compares owner() through SignatureChecker (BlockpartyContract.sol:169, ECDSA then ERC-1271); owner is a code-less EOA and transferOwnership (Ownable.sol:62) rotates it; 8 tokens minted."
  claims: "7b1987c356232955b31827ab5f1db72253c0d117a8c2099c9721297380bc4321"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Voucher check compares owner() through SignatureChecker (BlockpartyContract.sol:169, ECDSA then ERC-1271); owner is a code-less EOA and transferOwnership (Ownable.sol:62) rotates it; 8 tokens minted."
  claims: "7b1987c356232955b31827ab5f1db72253c0d117a8c2099c9721297380bc4321"
related: []
---

## What happens

Blockparty mints an NFT when someone redeems a voucher the owner signed. If the owner's account takes real code that does not answer ERC-1271, vouchers it signed stop verifying; an EIP-7702 delegation still works. Eight tokens were redeemed; the owner can call transferOwnership before migrating.

## Evidence

- The [verified source](https://etherscan.io/address/0x72b2c16baa31413dfac4c10fe8d939cefe41e76a#code) checks vouchers against owner() with SignatureChecker: ECDSA first, then ERC-1271 on the signer.
- [transferOwnership](https://etherscan.io/address/0x72b2c16baa31413dfac4c10fe8d939cefe41e76a#code) lets the owner replace that key; the owner is an account without code.
- The [contract](https://etherscan.io/address/0x72b2c16baa31413dfac4c10fe8d939cefe41e76a) has minted eight tokens through redeem, so the voucher path has been used.

## Reviewer notes

### Mechanism

redeem (contracts/BlockpartyContract.sol lines 99-149) requires _verify(voucher) at line 109, hashes the EIP-712 Voucher and calls OpenZeppelin 4.5.0 SignatureChecker.isValidSignatureNow(owner(), digest, voucher.signature) at line 169. SignatureChecker (lines 25-39) first runs ECDSA.tryRecover (line 30), which calls ecrecover (ECDSA.sol line 169) and compares the recovered address with owner(); if that fails it staticcalls isValidSignature(hash, signature) on the signer (lines 35-38) and accepts the ERC-1271 magic value. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so an owner with real code passes only if its new code answers ERC-1271; an EIP-7702 delegation still recovers. owner() is Ownable's stored _owner (Ownable.sol lines 35-37), set at deployment and replaceable by the owner through transferOwnership (lines 62-65, guarded by onlyOwner at lines 42-45). At the block owner() is 0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75, an account with no code and nonce 11. Storage slot 12, the token counter, is 8; ownerOf(7) exists and ownerOf(8) reverts. redeem also pays owner() with transfer(cut) at line 130, a 2,300-gas transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: SignatureChecker asks the signer through ERC-1271 after the ECDSA try (SignatureChecker.sol lines 35-38), so an owner whose new code answers it still passes; the notice covers code that does not. A code owner must also accept the 2,300-gas fee transfer at line 130.
- Ruled out: Key state: owner() is 0xd8a88dfa57d1fe3ca1ba854b7f3399e9221a3d75, an account with no code and nonce 11.
- Ruled out: Setter: transferOwnership stores the new owner in _owner (Ownable.sol line 73), guarded by onlyOwner (lines 42-45); an eth_call from the owner succeeds and from another account reverts with Ownable: caller is not the owner.
- Ruled out: Direct path: redeem always calls _verify (line 109); the only _safeMint is line 121, inside redeem.
- Ruled out: Roles: grantRole and revokeRole from AccessControl do not replace this signer; the voucher check compares with owner(), not with MINER_ROLE.
- Ruled out: Fixed gas: SignatureChecker calls ecrecover with all gas; no constant gas limit is set on the recovery.
- Ruled out: Signature checked later: the voucher is checked in the same call that redeems it, and the owner can void any voucher by transferring ownership to another key, so migrating adds nothing.
- Ruled out: Path closed: no; redeem is public with no pause, cap or end time (lines 99-149).
- Ruled out: Value: the contract holds 0 ETH at the block; the notice concerns liveness of redeem, not funds held here.
- Ruled out: Other copies: copies = 1; not a proxy (upgradeable no, no DELEGATECALL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
