---
id: distributor-8a8a4ebe-rotate-signer-before-migrating
format: 2
title: Airdrop refuses claims if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x8a8a4ebe56378b48f321aeb4931fe61209c87885#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: contracts/SolanaDistributor.sol
  lines:
  - 157
  - 161
  has: address recoveredSigner = ECDSA.recoverCalldata(
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: contracts/SolanaDistributor.sol
  line: 163
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: the claim reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: solady/src/utils/ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: recoverCalldata calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: empty-revert
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 87
  - 108
  has: if returndatasize() { break }
  says: a recovery that returns nothing loops back to revert InvalidSignature
  for:
  - what
- id: no1271
  selector: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  fn: signer()(address)
  is: '0x89db19c95d6dff7b2adc208c82c3860a1801f87b'
  says: the stored signer key at the block
  for:
  - what
- id: signer-code
  code: '0x89db19c95d6dff7b2adc208c82c3860a1801f87b'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: active
  call: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  fn: active()(bool)
  is: false
  says: claims are switched off at the block
  for:
  - evidence-2
  - what
- id: active-src
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: contracts/SolanaDistributor.sol
  line: 111
  has: if (!active) revert NotActive();
  says: claim reverts while active is false
  for:
  - what
- id: claim-off
  call: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  data: '0x56ab5e55000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c7265766965772d70726f62650000000000000000000000000000000000000000'
  reverts_with: '0x80cb55e2'
  says: a claim attempt at the block reverts with NotActive
  for:
  - evidence-2
  - what
- id: token
  call: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  fn: token()(address)
  is: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  says: the token the airdrop pays out
  for:
  - what
- id: symbol
  call: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  fn: symbol()(string)
  is: ATH
  says: the airdropped token's symbol is ATH
  for:
  - what
- id: bal-ath
  call: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  is: 0
  says: the airdrop holds no ATH at the block
  for:
  - what
- id: bal-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  is: 0
  says: the airdrop holds no ETH at the block
  for:
  - what
- id: owner
  call: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  fn: owner()(address)
  is: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-version
  call: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner answers as a Safe 1.4.1
  for:
  - what
- id: safe-threshold
  call: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 owner signatures
  for:
  - what
- id: safe-owners
  call: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
  fn: getOwners()(address[])
  is:
  - '0x1cecafb05739347550b4520db98314127c64d414'
  - '0xf96442d928d484ee29b5374a3bf316b7ea060e21'
  - '0x5579af2c9f39a458011339dc3994431c4d937887'
  - '0x592d94371731fde68334fd9286e3ab2cc8a613fe'
  says: the owner Safe has four owners
  for:
  - what
- id: safe-modules
  call: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: the owner Safe has no module enabled
  for:
  - notes
- id: set-src
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: contracts/SolanaDistributor.sol
  lines:
  - 59
  - 61
  has: function setSigner(address _signer) external onlyOwner { signer = _signer; }
  says: the owner replaces the stored signer with setSigner
  for:
  - action
  - justification
  - what
- id: set-sim
  call: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  from: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a setSigner call from the owner Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle-src
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: contracts/SolanaDistributor.sol
  lines:
  - 92
  - 94
  has: function toggleActive() external onlyOwner { if (claimRoot == bytes32(0)) revert MerkleRootNotSet(); active
    = !active;
  says: the owner switches claims on or off with toggleActive
  for:
  - what
- id: toggle-sim
  call: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  from: '0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4'
  data: '0x29c68dc1'
  is: 0x
  says: a toggleActive call from the owner Safe succeeds at the block
  for:
  - evidence-2
  - what
- id: withdraw-src
  source: '0x8a8a4ebe56378b48f321aeb4931fe61209c87885'
  file: contracts/SolanaDistributor.sol
  lines:
  - 84
  - 88
  has: uint256 amount ) external onlyOwner { IERC20(token).safeTransfer(receiver, amount);
  says: the owner sends the token to any receiver with withdrawTokens, no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8a8a4ebe, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only claim check, dormant (claims off, nothing held), and the owner Safe can
    turn claims on, set a signer and fund it; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs ECDSA from stored signer (SolanaDistributor.sol:157-163, no 1271); dormant: active false, claim reverts NotActive, 0 ATH/ETH; owner Safe setSigner/toggleActive sims pass"
  claims: "8ba83a59288b81a2db6d13d5a0b42829afa14b56f58afa35ca4d16ff71d3dc80"
related: []
---

## What happens

Claims pay out its token only with an ECDSA signature from one stored signer key, so a signer whose account moves to real code is refused. The path is dormant: claims are off and it holds no ATH or ETH. Its owner, a 2-of-4 Safe, can turn claims on, replace the signer or withdraw the token.

## Evidence

- [claim](https://etherscan.io/address/0x8a8a4ebe56378b48f321aeb4931fe61209c87885#code) recovers the signature with ECDSA and reverts unless it matches the stored signer; it asks no ERC-1271.
- Claims are [off](https://etherscan.io/address/0x8a8a4ebe56378b48f321aeb4931fe61209c87885#readContract); the [owner Safe](https://etherscan.io/address/0x3e7e6c3d084879837310d26b30e52d4b56a8c2f4) can call toggleActive and setSigner.

## Reviewer notes

### Mechanism

claim (lines 102-121) checks the fee, the contract's token balance, the claimed flag and active, then a Merkle proof and _signatureCheck. _signatureCheck (lines 141-164) hashes the Solana address, caller, contract, amount and chain id, recovers it with Solady's recoverCalldata, which calls the precompile with all gas and reverts InvalidSignature when it returns nothing, and requires the result to equal the stored signer. setSigner, toggleActive and withdrawTokens are onlyOwner. At the block active is false and a claim attempt reverts NotActive; the contract holds 0 ATH and 0 ETH. The owner is a Safe 1.4.1 with threshold 2 of 4 owners and no module; simulated calls from it to setSigner and toggleActive succeed. The signer key has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector and _signatureCheck compares the recovered address only.
- Ruled out: a gas limit: recoverCalldata forwards all gas to the precompile.
- Ruled out: a closed path: claimRoot is set and a simulated toggleActive from the owner Safe succeeds, so the owner can reopen claims.
- Ruled out: a proxy: the address keeps its own signer, owner and active flag, read through calls at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
