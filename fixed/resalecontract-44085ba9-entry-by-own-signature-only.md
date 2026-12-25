---
id: resalecontract-44085ba9-entry-by-own-signature-only
format: 2
title: ResaleContract sellers lose sales if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the item, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  name: ResaleContract
  code: verified
  code_url: https://etherscan.io/address/0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish their sales before their account takes real code; the buyer sends buyFixPrice.
evidence_level: source
checks:
- id: code
  code: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  is: contract
  bytes: 12820
  says: the address runs its verified code directly, 12,820 bytes
  for:
  - notes
- id: buyfix
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  line: 31
  has: function buyFixPrice(address tokenContract, uint tokenId, string calldata nonce, uint maxBlock, bytes calldata
    sellerSignature, bytes calldata creatokiaSignature) external payable {
  says: buyFixPrice is the external sale entry point, payable
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: seller
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  line: 36
  has: address seller = ITokenContract(tokenContract).ownerOf(tokenId);
  says: the seller is the current owner of the token
  for:
  - evidence-1
  - what
- id: hash
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  line: 38
  has: bytes32 generatedHash = ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(tokenContract, tokenId, nonce,
    msg.value)));
  says: the signed hash binds the token, token id, nonce and the payment
  for:
  - what
- id: recover
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  line: 39
  has: require(ECDSA.recover(generatedHash, sellerSignature) == seller, "Signature invalid (seller)");
  says: the seller's signature must recover to the token's owner
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: zero
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 174
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: throw
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts with an invalid signature error
  for:
  - evidence-3
  - justification
  - what
- id: creatokia
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  lines:
  - 41
  - 43
  has: address recoveredAddress = ECDSA.recover(generatedHash, creatokiaSignature);
  says: a second ECDSA signature is checked through the config contract
  for:
  - notes
- id: nonce
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  line: 45
  has: _usedNonces[nonce] = true;
  says: the nonce is marked used after the checks
  for:
  - notes
- id: sender
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  line: 47
  has: ITokenContract(tokenContract).safeTransferFrom(seller, msg.sender, tokenId);
  says: the caller receives the NFT from the seller, so a buyer sends the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  file: contracts/ResaleContract.sol
  line: 48
  has: transferETH(tokenContract, seller, msg.value);
  says: the payment is split to the seller and the token's payees
  for:
  - notes
- id: reaches
  call: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  fn: buyFixPrice(address,uint256,string,uint256,bytes,bytes)
  args:
  - '0xBC4CA0EdA7647A8aB7C2061c2E118A18a936f13D'
  - 1
  - fresh-nonce-44085ba9
  - 26438999
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Signature invalid (seller)
  says: a caller other than the owner passes the guards and reaches the seller signature check
  for:
  - what
- id: config
  storage: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  slot: '0x1'
  is: '0x0000000000000000000000006ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  says: the config contract slot holds 0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d
  for:
  - notes
- id: no-1271
  bytecode: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: no-pause
  selector: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  fn: paused()
  absent: true
  says: the runtime code has no pause function
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31'
  fn: owner()(address)
  args: []
  is: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  says: the owner at the block is 0xED9A2c6272C05e4a9ecEA1c21d93B1d960d0D1DF
  for:
  - notes
- id: owner-eoa
  code: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: empty
  says: the owner is an account without code at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/44471f02c2b094aeb33eb47b0ecb6b58dd343e49/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 4 recoveries on this code, the last at block 16,648,632
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44085ba9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ResaleContract: buyFixPrice (ResaleContract.sol:39-47) recovers the seller''s ECDSA signature and
    requires it to equal ownerOf(tokenId), then transfers the NFT from the seller to msg.sender (line 47); the buyer
    sends, so a seller whose account takes real code cannot vouch; no ERC-1271 path; the contract holds 0 ETH; a
    second creatokiaSignature check reads a config contract. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with
    unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party (the
    buyer) sends the checking call, which the card''s check names; until the owner rules, such rows do not move
    to fixed/. The refuter agreed with no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ResaleContract.sol 31-49: buyFixPrice is external payable, reads seller = ownerOf(tokenId) (line 36), requires ECDSA.recover(generatedHash, sellerSignature) == seller (line 39) and transfers the NFT from seller to msg.sender (line 47); no ERC-1271 selector, no pause, contract holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (buyer sends, seller cannot vouch)."
  claims: "22d0d563c2c67c2ffe13bf74ce5961d76b2a41118aa615a377220bd2cde4fb1a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the item when the seller's signature fails, so it calls the seller's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends the call and loses the item if the seller's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "cc6c4ca7371fb51f7c5c6fe194fa4ec66e8ed4f27572a0de14a2ed67fba5bd22"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sender shows the caller receives the NFT from the seller, so a buyer sends and loses the item when the seller's signature fails: covered"
  claims: "cc6c4ca7371fb51f7c5c6fe194fa4ec66e8ed4f27572a0de14a2ed67fba5bd22"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sender shows the caller receives the NFT from the seller, so a buyer sends and loses the item when the seller's signature fails: covered"
  claims: "5b0e0796cfbc202922b915251a1cef90971bbb2fa11e1cc6881d4115c6431074"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sender shows the caller receives the NFT from the seller, so a buyer sends and loses the item when the seller's signature fails: covered"
  claims: "9014b1ae1f10440d25354a8250e8b7b11205615fc3ef6053895fc0b15868ba6d"
related: []
---

## What happens

Sellers sign offers that a buyer fills through buyFixPrice, which requires the recovered address to equal the token's owner. The buyer sends and loses the item if that fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [buyFixPrice](https://etherscan.io/address/0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31#code) recovers the seller with ECDSA and requires the recovered address to equal the token's owner.
- [buyFixPrice](https://etherscan.io/address/0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31#code) is payable and moves the NFT from the seller to the caller, so a buyer sends it.
- [ECDSA](https://etherscan.io/address/0x44085ba9cda6f9e6ef0b1e2ba9158f4f34953c31#code) treats an empty ecrecover result as invalid and reverts, so a seller whose account takes real code cannot sell.

## Reviewer notes

### Mechanism

buyFixPrice (ResaleContract.sol, lines 31-49) is external and payable. It reads seller = ITokenContract(tokenContract).ownerOf(tokenId) (line 36), hashes tokenContract, tokenId, nonce and msg.value (line 38) and requires ECDSA.recover(generatedHash, sellerSignature) == seller (line 39). ECDSA.recover (ECDSA.sol, lines 104-108) calls ecrecover (line 171); an empty answer becomes address(0) with InvalidSignature (lines 172-174) and _throwError reverts "ECDSA: invalid signature" (line 27). After the seller check a second ECDSA signature, creatokiaSignature, is checked through the config contract in slot 1 (lines 41-43). The nonce is marked used (line 45), the NFT is transferred from seller to msg.sender (line 47) and msg.value is split to the seller and payees (line 48). The buyer sends the call and loses the item when the seller's signature fails, so it can call the seller's wallet first, whose code vouches. The owner has no code; its setters change the config contract and payees, not the seller check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source calls ECDSA.recover only (line 39), and neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: a direct call that sells the seller's NFT without a signature: buyFixPrice is the only function that transfers a token (line 47), and it needs the seller's ECDSA signature (line 39).
- Ruled out: the seller as sender: buyFixPrice is external and payable; a call from an arbitrary account reaches the seller check (reaches), and the caller is the buyer who receives the NFT (line 47); the seller is not called before line 39.
- Ruled out: an EIP-7702 delegation: it still recovers; the card says accounts that take real code.
- Ruled out: a stored key a setter can replace: the recovered address is compared with ownerOf(tokenId), the token's current owner (seller, recover).
- Ruled out: a signature another party relied on: the seller's signature is checked in the same call that uses it (line 39).
- Ruled out: funds at stake: the contract holds 0 ETH at the block (eth) and the token moves directly from seller to buyer (line 47).
- Ruled out: a closed path: the owner is 0xED9A2c6272C05e4a9ecEA1c21d93B1d960d0D1DF, an account without code (owner, owner-eoa), the config contract is set (config), and the code has no pause function (no-pause).
- Ruled out: an implementation or a copy: this address runs its own verified code directly (code), not a proxy.
- Ruled out: the census records 4 recoveries on this code, the last at block 16,648,632 (2023-02-17) (census).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
