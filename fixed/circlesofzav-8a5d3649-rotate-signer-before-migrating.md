---
id: circlesofzav-8a5d3649-rotate-signer-before-migrating
format: 2
title: Circles of Zav's shut whitelist mint would refuse a signer with real code
status: confirmed
severity: INFORMATIONAL
justification: Shut, with no signer set; if the owner sets one, that signer must rotate before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  name: CirclesOfZav
  code: verified
  code_url: https://etherscan.io/address/0x8a5d3649127a9216702ff5492c9771939b3b07c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab235dd2f5da0c50f8a34b2f97ada94bf29a4d0e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a whitelist signer with setMerkleAddress, and replace it before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: name()(string)
  is: Circles of Zav
  says: the token's on-chain name is Circles of Zav
  for:
  - what
- id: recover
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  line: 1750
  has: return merkleAddress == signed.recover(sig);
  says: the signature is recovered with ECDSA and compared with the stored merkleAddress
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  lines:
  - 1747
  - 1751
  has: function isValidSignature(bytes32 hash, bytes calldata sig) internal view returns (bool) {
  says: the internal isValidSignature prefixes the hash, recovers it and compares with merkleAddress
  for:
  - evidence-1
  - justification
  - what
- id: zero-throw
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  lines:
  - 1313
  - 1314
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature, a zero recovery included
  for:
  - notes
- id: require-sig
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  line: 1689
  has: require(isValidSignature(keccak256(abi.encodePacked(msg.sender, amount)), proof), "Invalid Proof Signature");
  says: whitelistMint requires a signature over the caller and amount
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  lines:
  - 1460
  - 1462
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses ecrecover and treats a zero result as an invalid signature
  for:
  - notes
- id: no-1271
  selector: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: stage
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: saleState()(uint256)
  is: 0
  says: the sale stage is 0; whitelistMint needs stage 1
  for:
  - justification
  - what
- id: signer
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: merkleAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no whitelist signer is set at the block
  for:
  - justification
  - what
- id: supply
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: totalSupply()(uint256)
  is: 2
  says: the supply counter reads 2
  for:
  - notes
- id: cap
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: maxCircles()(uint256)
  is: 1000
  says: the supply cap is 1,000
  for:
  - notes
- id: reserved
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: circlesReserved()(uint256)
  is: 1
  says: one token was reserved by the owner
  for:
  - notes
- id: mint-now
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0x9e852f7500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004169c1871ee5b03fa3bfdaf112ee7898c54e2b683a28d0d7bf268032832a010ee8145f5be256286e14ac7489ce517eaded889366ccebf7bfe94d65ed09b5d177ca1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Whitelist Mint is not ready
  says: 'a whitelist mint at the block reverts: the stage is shut'
  for:
  - what
- id: mint-no-signer
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0x9e852f7500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004169c1871ee5b03fa3bfdaf112ee7898c54e2b683a28d0d7bf268032832a010ee8145f5be256286e14ac7489ce517eaded889366ccebf7bfe94d65ed09b5d177ca1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x8a5d3649127a9216702ff5492c9771939b3b07c8':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid Proof Signature
  says: with the stage opened and no signer set, a test key's valid signature is refused
  for:
  - what
- id: mint-with-signer
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0x9e852f7500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004169c1871ee5b03fa3bfdaf112ee7898c54e2b683a28d0d7bf268032832a010ee8145f5be256286e14ac7489ce517eaded889366ccebf7bfe94d65ed09b5d177ca1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x8a5d3649127a9216702ff5492c9771939b3b07c8':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x0000000000000000000000004ed878a580ed803f37ff69c90815478b9eb6794c'
  is: 0x
  says: with the stored signer slot set to the test key, the same signature mints
  for:
  - what
- id: setter
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  lines:
  - 1754
  - 1755
  has: function setMerkleAddress(address _markleAddress) public onlyOwner {
  says: only the owner sets the stored signer, with setMerkleAddress
  for:
  - action
  - evidence-2
- id: set-signer-owner
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  from: '0xab235dd2f5da0c50f8a34b2f97ada94bf29a4d0e'
  data: '0x84a822e60000000000000000000000004ed878a580ed803f37ff69c90815478b9eb6794c'
  is: 0x
  says: the owner's setMerkleAddress call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-other
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0x84a822e60000000000000000000000004ed878a580ed803f37ff69c90815478b9eb6794c'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's setMerkleAddress call reverts
  for:
  - notes
- id: set-stage-owner
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  from: '0xab235dd2f5da0c50f8a34b2f97ada94bf29a4d0e'
  data: '0x084c40880000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner's setSaleState call opening stage 1 succeeds at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  fn: owner()(address)
  is: '0xab235dd2f5da0c50f8a34b2f97ada94bf29a4d0e'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xab235dd2f5da0c50f8a34b2f97ada94bf29a4d0e'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xab235dd2f5da0c50f8a34b2f97ada94bf29a4d0e'
  min: 79
  says: the owner has sent 79 transactions, so it is live
  for:
  - what
- id: reserve
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  line: 1667
  has: function reserve(uint256 amount) public payable onlyOwner {
  says: the owner can mint with reserve, without a signature
  for:
  - evidence-2
- id: public-stage
  source: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  file: CirclesOfZav.sol
  lines:
  - 1700
  - 1703
  has: require(saleState == 2, "Public Mint is not ready");
  says: publicMint needs no signature and opens at stage 2
  for:
  - evidence-2
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change recovers an account holding an EIP-7702 delegation and refuses only real code
  for:
  - evidence-3
  - justification
  - what
- id: set-stage-other
  call: '0x8a5d3649127a9216702ff5492c9771939b3b07c8'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0x084c40880000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'another account''s setSaleState call reverts: only the owner can open the sale'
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
- who: r-8a5d3649, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only whitelist mint, dormant (sale off, signer zero) and only the owner can
    reopen it and set a signer, each backed by an attempt; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (CirclesOfZav.sol:1689,1747-1751) needs an ECDSA signature equal to merkleAddress; stage 0 and signer zero at the block, owner's setter calls succeed, others revert"
  claims: "28721f75229cb4e900ca315f5e35078b73084b45838e63166d61ea42a58077bc"
related: []
---

## What happens

Circles of Zav's whitelist mint accepts a buyer only with an ECDSA signature from the signer the owner stores. It is shut: the sale stage is 0 and no signer is set, so it reverts. The owner, a live account, can open it and set a signer; one whose account takes real code is then refused.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x8a5d3649127a9216702ff5492c9771939b3b07c8#code) recovers the signature with ECDSA and requires the stored signer; it never asks the signer's account.
- The [owner](https://etherscan.io/address/0xab235dd2f5da0c50f8a34b2f97ada94bf29a4d0e) can set the signer and the sale stage, mint with reserve, or open a public mint that needs no signature.
- Under the change, an [account holding an EIP-7702 delegation still recovers](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md); only real code is refused.

## Reviewer notes

### Mechanism

whitelistMint (CirclesOfZav.sol, lines 1681-1698) requires tx.origin == msg.sender (line 1658), saleState == 1 (line 1684), the supply counter at most maxCircles, mintPrice times amount as payment, an amount of 1 to maxPerTxn and fewer than 3 earlier whitelist mints, then isValidSignature (lines 1747-1751): the prefixed hash of (caller, amount) is recovered with OpenZeppelin ECDSA and must equal merkleAddress. When ecrecover returns zero, tryRecover returns an error and recover's _throwError reverts (lines 1461 and 1314), so with merkleAddress unset no signature passes. At block 26,438,999 saleState is 0, merkleAddress is zero, totalSupply reads 2 of a cap of 1,000, and one token was reserved. With the stage, the price and merkleAddress overridden to a test key, that key's signature mints; without the signer it reverts. setMerkleAddress and setSaleState are onlyOwner; the owner, an account without code that has sent transactions, can call both, and another account cannot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code; the contract's own isValidSignature is internal and only recovers.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover (line 1460), which forwards the remaining gas.
- Ruled out: a signature-rechecked issue: the signature is checked in the same call that mints; nobody acts on it earlier.
- Ruled out: a closed path: the owner can set the stage and the signer, so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
