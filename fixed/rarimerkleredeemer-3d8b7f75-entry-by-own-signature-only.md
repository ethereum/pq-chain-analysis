---
id: rarimerkleredeemer-3d8b7f75-entry-by-own-signature-only
format: 2
title: Registering for claims needs the caller's own ECDSA signature
status: candidate
severity: INFORMATIONAL
justification: Registering needs a signature that recovers to the caller's own address.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  name: RariMerkleRedeemer
  code: verified
  code_url: https://etherscan.io/address/0x3d8b7f7544113bf082d9da5b5b97c9544c142596#code
  copies: 11
  family: a5f1a275d3c56ffe3a2f9fe0e2e6c29c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register with sign from the account before moving that account to real code.
evidence_level: source
checks:
- id: name
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: contract RariMerkleRedeemer is MultiMerkleRedeemer
  says: the contract's declaration line names it RariMerkleRedeemer
  line: 2098
  for:
  - name
- id: sign-hdr
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: function sign(bytes calldata signature) external override hasNotSigned nonReentrant {
  says: the function sign is declared with the hasNotSigned and nonReentrant modifiers
  line: 2131
  for:
  - action
  - what
- id: sign-call
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: _sign(signature);
  says: sign calls _sign with the signature
  line: 2132
  for:
  - what
- id: sign-impl
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: function _sign(bytes calldata _signature) internal virtual {
  says: _sign is declared with the signature as its argument
  line: 2236
  for:
  - notes
- id: cmp
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: require(ECDSA.recover(MESSAGE_HASH, _signature) == msg.sender, "Signature not valid");
  says: _sign requires the address recovered by ECDSA from the signature of MESSAGE_HASH to equal msg.sender
  line: 2238
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: userSignatures[msg.sender] = _signature;
  says: _sign stores the signature under msg.sender after the comparison
  lines:
  - 2236
  - 2244
  for:
  - evidence-1
  - what
- id: sac-hdr
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: function signAndClaim(
  says: signAndClaim is declared
  line: 2171
  for:
  - what
- id: sac-call
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: _sign(signature);
  says: signAndClaim calls _sign
  line: 2178
  for:
  - what
- id: sacr-hdr
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: function signAndClaimAndRedeem(
  says: signAndClaimAndRedeem is declared
  line: 2191
  for:
  - what
- id: sacr-call
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: _sign(signature);
  says: signAndClaimAndRedeem calls _sign
  line: 2198
  for:
  - what
- id: hassigned
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: require(keccak256(userSignatures[msg.sender]) != keccak256(userSignatures[address(0)]), "User has not signed.");
  says: the hasSigned modifier compares the caller's stored signature with the empty entry
  line: 2102
  for:
  - what
- id: claim-hdr
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: function claim(
  says: claim is declared
  line: 2135
  for:
  - what
- id: claim-mod
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: ) external override hasSigned nonReentrant {
  says: claim carries the hasSigned modifier
  line: 2139
  for:
  - what
- id: redeem-hdr
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  has: function redeem(address cToken, uint256 cTokenAmount) external override hasSigned nonReentrant {
  says: redeem is declared with the hasSigned modifier
  line: 2151
  for:
  - what
- id: no1271
  selector: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the selector of the ERC-1271 function isValidSignature is absent from the contract's runtime code
  for:
  - notes
- id: ok
  call: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  data: '0x76cd7cbc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000410d09025359cb4bf405526b0990129dedb17b39adb8b5d509ad86eb9a5d2ec4f9729bef3c823a1397d1ec6de9effa5e2fdd87a42eb2186594eaad7b3041a7dbd51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x03b77b89a001caead893d09b8d308b73ae0b2be7'
  is: 0x
  says: sign called from an address whose key signed MESSAGE_HASH returns without reverting
  for:
  - what
- id: bad
  call: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  data: '0x76cd7cbc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000410d09025359cb4bf405526b0990129dedb17b39adb8b5d509ad86eb9a5d2ec4f9729bef3c823a1397d1ec6de9effa5e2fdd87a42eb2186594eaad7b3041a7dbd51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb6462d7aa6084b2afdad2b65716851a20aa23626'
  reverts_with: Signature not valid
  says: the same sign call from a different address reverts with Signature not valid
  for:
  - evidence-2
  - what
- id: bad-stub
  call: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  data: '0x76cd7cbc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000410d09025359cb4bf405526b0990129dedb17b39adb8b5d509ad86eb9a5d2ec4f9729bef3c823a1397d1ec6de9effa5e2fdd87a42eb2186594eaad7b3041a7dbd51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb6462d7aa6084b2afdad2b65716851a20aa23626'
  override:
    '0xb6462d7aa6084b2afdad2b65716851a20aa23626':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signature not valid
  says: the same call still reverts with Signature not valid when the caller holds ERC-1271 answering code
  for:
  - evidence-2
- id: claim-body
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  line: 2140
  has: _claim(_cToken, _amount, _merkleProof);
  says: claim calls _claim with the cToken, the amount and the proof
  for:
  - what
- id: claimed
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  line: 2254
  has: require(claims[msg.sender][_cToken] == 0, "User has already claimed for this cToken.");
  says: _claim requires the caller's stored claim for the cToken to read 0
  for:
  - what
- id: proof
  source: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  file: RariMerkleRedeemer.sol
  line: 2258
  has: require(MerkleProof.verifyCalldata(_merkleProof, merkleRoots[_cToken], leafHash), "Merkle proof not valid.");
  says: _claim requires the Merkle proof to verify against the cToken's root
  for:
  - what
- id: base
  call: '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  fn: baseToken()(address)
  is: '0x956f47f50a910163d8bf957cf5846d573e7f87ca'
  says: baseToken reads the address 0x956f47f5…87ca
  for:
  - what
- id: bal
  call: '0x956f47f50a910163d8bf957cf5846d573e7f87ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d8b7f7544113bf082d9da5b5b97c9544c142596'
  is: 0
  says: that base token address reads balance 0 for the contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x3d8b7f75, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: Registering needs a signature that recovers to the caller''s own address.
    (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _sign requires ECDSA.recover(MESSAGE_HASH, sig) == msg.sender (RariMerkleRedeemer.sol:2238); call from another address reverts Signature not valid, with or without 1271 code"
  claims: "d20b29d304afcb3bd403bd485870e4d0419a708b5cb6ff2e33c405b7d183c1e8"
related: []
---

## What happens

sign, signAndClaim and signAndClaimAndRedeem need a signature recovering to the caller's address. claim and redeem carry hasSigned. claim also requires an unclaimed cToken and a valid Merkle proof. The signer's call returns; another address's reverts. The contract's base token balance reads 0.

## Evidence

- [The signature check](https://etherscan.io/address/0x3d8b7f7544113bf082d9da5b5b97c9544c142596#code) compares the recovered address with msg.sender before storing the signature.
- [A call from another address](https://etherscan.io/address/0x3d8b7f7544113bf082d9da5b5b97c9544c142596#code) reverts with Signature not valid, with or without ERC-1271 answering code at it.

## Reviewer notes

### Mechanism

sign-hdr and sign-call: sign calls _sign. cmp: _sign requires the recovered address to equal msg.sender. store: it then stores the signature under msg.sender. sac-call and sacr-call: the two combined functions call _sign too. hassigned, claim-mod, redeem-hdr: claim and redeem carry hasSigned. claim-body, claimed, proof: claim calls _claim, which requires the caller's stored claim for the cToken to read 0 and a Merkle proof to verify. base, bal: baseToken reads the base token address, whose balance for the contract reads 0. ok, bad: a call from the signing key's address returns, from another address it reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271: no1271 reads the isValidSignature selector absent; bad-stub reads the same revert with answering code at the caller.

### Questions

- Whether another function writes userSignatures is not read.
- Whether a pause or deadline outside the lines read limits claim is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
