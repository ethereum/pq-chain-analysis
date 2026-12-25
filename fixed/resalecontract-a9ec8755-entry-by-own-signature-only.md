---
id: resalecontract-a9ec8755-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot sell NFTs here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  name: ResaleContract
  code: verified
  code_url: https://etherscan.io/address/0xa9ec8755a43384bef49c08e3f19294146de78c0b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish sales here before moving their accounts to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  line: 40
  has: require(ECDSA.recover(generatedHash, sellerSignature) == seller, "Signature invalid (seller)");
  says: buyFixPrice recovers the seller from the signed price and requires it to equal the token's owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-of
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  line: 37
  has: address seller = ITokenContract(tokenContract).ownerOf(tokenId);
  says: the signer compared is the token's current owner
  for:
  - evidence-1
  - what
- id: signed-price
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  line: 39
  has: bytes32 generatedHash = ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(tokenContract, tokenId, nonce,
    msg.value)));
  says: the seller signs the token contract, token id, nonce and price
  for:
  - evidence-1
  - what
- id: platform-recover
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  lines:
  - 42
  - 44
  has: require(IConfigContract(_configContract).validateRecoveredSignatureAddress(recoveredAddress), "Signature
    invalid");
  says: a second recovery validates a platform co-signer through the config contract
  for:
  - what
- id: transfer
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  line: 48
  has: ITokenContract(tokenContract).safeTransferFrom(seller, msg.sender, tokenId);
  says: a passing sale moves the NFT from the seller to the caller, the buyer
  for:
  - evidence-2
  - justification
  - what
- id: payment
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  lines:
  - 52
  - 57
  has: Address.sendValue(payable(seller), resellerValue);
  says: the caller's payment sends a reseller share to the seller and credits the rest to the token contract
  for:
  - evidence-2
  - what
- id: buy-selector
  selector: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  fn: buyFixPrice(address,uint256,string,uint256,bytes,bytes)
  says: the deployed runtime code contains the buyFixPrice selector
  for:
  - what
- id: ecrecover
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls ecrecover and treats an empty answer as invalid
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revert
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts with invalid signature when the recovery returns no address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: recover-call
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 104
  - 107
  has: _throwError(error);
  says: recover throws the error that tryRecover returns
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  selector: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  fn: owner()(address)
  is: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  says: the owner at the block is 0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df
  for:
  - notes
- id: owner-code
  code: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: 434
  says: the owner has sent 434 transactions at the block, so it is live
  for:
  - notes
- id: config
  storage: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  slot: '0x1'
  is: '0x0000000000000000000000006ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  says: the config contract the sale consults is 0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d
  for:
  - notes
- id: config-signer
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: validateRecoveredSignatureAddress(address)(bool)
  args:
  - '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: true
  says: the config contract accepts the owner's address as a platform signer at the block
  for:
  - notes
- id: setter
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  line: 28
  has: function setConfigContract(address configContract) external onlyOwner {
  says: setConfigContract is restricted to the owner
  for:
  - notes
- id: set-reseller
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  line: 99
  has: function setResellerShares(address tokenContract, uint16 shares_) external onlyOwner {
  says: setResellerShares is restricted to the owner
  for:
  - notes
- id: set-payees
  source: '0xa9ec8755a43384bef49c08e3f19294146de78c0b'
  file: contracts/ResaleContract.sol
  line: 106
  has: function setPayees(address tokenContract, address[] calldata payees, uint16[] calldata shares_) external
    onlyOwner {
  says: setPayees is restricted to the owner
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
- who: r-a9ec8755, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ResaleContract 0xa9ec8755: buyFixPrice (ResaleContract.sol 32-50) reads the token owner with ownerOf
    (37), requires ECDSA.recover of the signed price to equal that owner (39-40), recovers a platform co-signer
    checked against the config contract (42-44), moves the NFT from the seller to msg.sender (48) and pays the seller
    (49, 52-57). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a seller whose account
    takes real code cannot sell; the buyer sends the transaction, which calls only the token contract before the
    check and pays the seller afterwards (line 56), so the seller''s account code cannot run first; unfixed: no-vouch.
    No ERC-1271 selector; the NFT stays in the seller''s wallet and nothing is locked. Refuter r-a9ec8755 agreed
    with no objection. The platform co-signer path is separate.'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: buyFixPrice recovers the seller with ECDSA (line 40) against ownerOf (37), has no ERC-1271 selector, moves the NFT from the seller to the buyer (48) and pays the seller afterwards (56), so the buyer sends and the seller cannot vouch (unfixed: no-vouch fits #4197)."
  claims: "cdbb0dd4258afb0a226ad660906f1813822a8f06520658257b5857473c06c86e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the purchase when the seller's signature fails, so it calls the seller's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends the call and loses the purchase if the seller's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "8e6d7916731cd53cafa8f95c3bcea17e11dc05adc426e5b8112fe9d551e73a7c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and transfer show the buyer buys on the owner's signed price and loses the purchase when the signature fails: covered"
  claims: "8e6d7916731cd53cafa8f95c3bcea17e11dc05adc426e5b8112fe9d551e73a7c"
related: []
---

## What happens

This contract sells an NFT when its owner signs the price with ECDSA and a platform key co-signs. The buyer sends the call and loses the purchase if that signature fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [ResaleContract.sol](https://etherscan.io/address/0xa9ec8755a43384bef49c08e3f19294146de78c0b#code) recovers the seller from the signed price and requires it to equal the token's owner.
- [ResaleContract.sol](https://etherscan.io/address/0xa9ec8755a43384bef49c08e3f19294146de78c0b#code) moves the NFT from the seller to the buyer and pays the seller a share of the price.
- [ECDSA.sol](https://etherscan.io/address/0xa9ec8755a43384bef49c08e3f19294146de78c0b#code) reverts when the recovery returns no address, so a seller with real code sells here only if its wallet vouched first.

## Reviewer notes

### Mechanism

buyFixPrice (ResaleContract.sol 32-50) takes a token contract, token id, nonce, max block, the seller's signature and a platform signature. It reads the token's current owner with ownerOf (37) and requires ECDSA.recover of the EIP-191 hash of tokenContract, tokenId, nonce and msg.value to equal that owner (39-40). It recovers a co-signer from the hash of nonce and maxBlock, requires the config contract at slot 1 to accept it (42-44), marks the nonce used (46), moves the NFT from the seller to msg.sender with safeTransferFrom (48) and pays the seller a reseller share (49, 52-57). OpenZeppelin ECDSA 4.7 calls ecrecover (ECDSA.sol 171), treats an empty answer as InvalidSignature (172-174) and reverts (27, 104-107). Under EIP-8151 an account with real code makes ecrecover return nothing, so the seller's signature reverts and the sale fails. The buyer sends the call and loses the purchase when the seller's signature fails, so it can call the seller's wallet first, whose code vouches. The runtime code has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a seller with real code: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: a direct call that sells without the seller's signature: buyFixPrice is the only function that calls safeTransferFrom (line 48), and it requires the seller's signature (line 40); release pays ETH to payees (line 82) and the owner setters only change config, shares or payees.
- Ruled out: a signature another party relies on at a later step: the seller's signature is checked in the same call that moves the NFT and marks the nonce (lines 40, 46, 48).
- Ruled out: a gas amount fixed in code: ECDSA.recover calls ecrecover directly with all remaining gas (ECDSA.sol 171).
- Ruled out: a closed path: the owner is a live account with 434 transactions at the block (owner, owner-code, owner-nonce) that can change the config contract, reseller shares and payees (setter, set-reseller, set-payees), and the config contract accepts it as a platform signer (config, config-signer).
- Ruled out: the second recovery (lines 42-44) checks a platform co-signer through the config contract at slot 1; it is a separate key check, not the seller's own signature.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
