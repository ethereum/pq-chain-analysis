---
id: ppadealers-a81a8d09-rotate-signer-before-migrating
format: 2
title: PPADealers' shut signed mints would refuse a signer whose account has real code
status: confirmed
severity: INFORMATIONAL
justification: Shut, with no signer set; a signer the owner sets later stops working once its account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  name: PPADealers
  code: verified
  code_url: https://etherscan.io/address/0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13#code
  copies: 1
  upgradeable: 'no'
  admin: '0x132266286f204d9eb2b48f16d25ed74ce5275636'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set the mint signer with setSignerAddress, and replace it before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  fn: name()(string)
  is: PPADealers
  says: the token's on-chain name is PPADealers
  for:
  - what
- id: recover
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: contracts/PPADealers.sol
  lines:
  - 110
  - 112
  has: address recoveredAddress = ethSignedMessageHash.recover(signature);
  says: the prefixed hash is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: contracts/PPADealers.sol
  line: 112
  has: return recoveredAddress == signerAddress;
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: zero-err
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 175
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses ecrecover and treats a zero result as an invalid signature
  for:
  - notes
- id: zero-throw
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 104
  has: _throwError(error);
  says: recover reverts on any recovery error
  for:
  - notes
- id: wl-require
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: contracts/PPADealers.sol
  line: 48
  has: require(isValidSignature(msg.sender, 1, 1, signature), "Invalid signature");
  says: whitelistMint requires a signature over the caller
  for:
  - what
- id: sp-require
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: contracts/PPADealers.sol
  lines:
  - 80
  - 83
  has: isValidSignature(msg.sender, totalMintsAllowed, 3, signature),
  says: shuttlepassMint requires a signature over the caller and its allowance
  for:
  - what
- id: no-1271
  selector: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: state
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  fn: saleState()(uint256)
  is: 0
  says: the sale state is 0 (closed); the signed mints need 1 or 3
  for:
  - justification
  - what
- id: signer
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - justification
  - what
- id: supply
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: mint-now
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x0d9c450dfe0287a42eeab041a483c93450d3db32'
  data: '0x37bc4c0b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412881eeee7de6ace2788cfb3b4d3152edfe363234c7e9e23f4c70cadc1efecc9e395cbebf612e27456031b0a6482cb3329760c5456a7db0c0277f7a916fc2bc211b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Whitelist mint not open
  says: 'a whitelist mint at the block reverts: the sale is closed'
  for:
  - what
- id: sp-now
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x0d9c450dfe0287a42eeab041a483c93450d3db32'
  data: '0x9244caea0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Shuttlepass minting not open
  says: 'a Shuttlepass mint at the block reverts: the sale is closed'
  for:
  - what
- id: mint-no-signer
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x0d9c450dfe0287a42eeab041a483c93450d3db32'
  data: '0x37bc4c0b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412881eeee7de6ace2788cfb3b4d3152edfe363234c7e9e23f4c70cadc1efecc9e395cbebf612e27456031b0a6482cb3329760c5456a7db0c0277f7a916fc2bc211b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: with the whitelist sale opened and no signer set, a test key's valid signature is refused
  for:
  - what
- id: mint-with-signer
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x0d9c450dfe0287a42eeab041a483c93450d3db32'
  data: '0x37bc4c0b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412881eeee7de6ace2788cfb3b4d3152edfe363234c7e9e23f4c70cadc1efecc9e395cbebf612e27456031b0a6482cb3329760c5456a7db0c0277f7a916fc2bc211b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000d9c450dfe0287a42eeab041a483c93450d3db32'
  is: 0x
  says: with the stored signer slot set to the test key, the same signature mints
  for:
  - what
- id: setter
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: contracts/PPADealers.sol
  lines:
  - 169
  - 171
  has: function setSignerAddress(address newAddress) public onlyOwner {
  says: only the owner sets the stored signer, with setSignerAddress
  for:
  - action
  - evidence-2
- id: set-signer-owner
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x132266286f204d9eb2b48f16d25ed74ce5275636'
  data: '0x046dc1660000000000000000000000000d9c450dfe0287a42eeab041a483c93450d3db32'
  is: 0x
  says: the owner's setSignerAddress call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-other
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x0d9c450dfe0287a42eeab041a483c93450d3db32'
  data: '0x046dc1660000000000000000000000000d9c450dfe0287a42eeab041a483c93450d3db32'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's setSignerAddress call reverts
  for:
  - notes
- id: set-state-owner
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x132266286f204d9eb2b48f16d25ed74ce5275636'
  data: '0x084c40880000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner's setSaleState call opening the whitelist sale succeeds at the block
  for:
  - evidence-2
  - what
- id: set-state-other
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  from: '0x0d9c450dfe0287a42eeab041a483c93450d3db32'
  data: '0x084c40880000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's setSaleState call reverts
  for:
  - notes
- id: owner
  call: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  fn: owner()(address)
  is: '0x132266286f204d9eb2b48f16d25ed74ce5275636'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x132266286f204d9eb2b48f16d25ed74ce5275636'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x132266286f204d9eb2b48f16d25ed74ce5275636'
  min: 569
  says: the owner has sent 569 transactions, so it is live
  for:
  - what
- id: ownermint
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: contracts/PPADealers.sol
  lines:
  - 122
  - 125
  has: function ownerMint(uint256 numToMint) public onlyOwner {
  says: the owner can mint without a signature
  for:
  - evidence-2
- id: public-mints
  source: '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  file: contracts/PPADealers.sol
  lines:
  - 89
  - 94
  has: require(saleState == 4, "Public mint not open");
  says: publicMint needs no signature and opens at sale state 4
  for:
  - evidence-2
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13'
  is: 0
  says: the contract holds 0 ETH
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change recovers an account holding an EIP-7702 delegation and refuses only real code
  for:
  - evidence-3
  - justification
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
- who: r-a81a8d09, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dormant PQ-17 notice; no signer set, sale shut, owner can set both; zero signer rejected by ECDSA;
    refuter agreed; justification no longer says must'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (PPADealers.sol:110-112) compares an ECDSA recovery with the owner-set signerAddress; saleState 0 and zero signer read at the block, owner setter calls succeed: dormant"
  claims: "6f9c231a213032bab113601426fc15eeebfd7bee13aedee8404a247b86e76cd3"
related: []
---

## What happens

PPADealers' whitelist and Shuttlepass mints accept a buyer only with an ECDSA signature from the signer the owner sets. Both are shut: the sale state is 0, no signer is set and nothing is minted. The owner, a live account, can open them and set a signer; one whose account takes real code is refused.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xa81a8d09ed2a137ea3325af8ab4b64d2f8932a13#code) recovers the signature with ECDSA and compares it with the stored signer; it never asks the signer's account.
- The [owner](https://etherscan.io/address/0x132266286f204d9eb2b48f16d25ed74ce5275636) can set the signer and sale state, mint with ownerMint, or open public mints that need no signature.
- Under the change, an [account holding an EIP-7702 delegation still recovers](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md); only real code is refused.

## Reviewer notes

### Mechanism

whitelistMint (PPADealers.sol lines 42-52) needs saleState 1, a supply within 489, one mint per caller, then isValidSignature(caller, 1, 1, sig); shuttlepassMint (lines 68-86) needs saleState 3 and isValidSignature(caller, totalMintsAllowed, 3, sig). isValidSignature (lines 101-113) recovers the prefixed hash with OpenZeppelin ECDSA and compares with signerAddress. tryRecover returns an error when ecrecover gives zero and recover reverts on it, so with the signer unset no signature passes. At block 26,438,999 saleState is 0, signerAddress is zero and totalSupply is 0. With slot 18 (saleState) set to 1 a test key's valid signature is refused; with slot 13 (signerAddress) also set to that key it mints. setSignerAddress and setSaleState are onlyOwner; the owner, an account without code that has sent 569 transactions, can call both, and another account cannot. The contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code; the contract's own public isValidSignature takes an address and counts and only recovers.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover (ECDSA.sol line 173), which forwards the remaining gas.
- Ruled out: a signature-rechecked issue: the signature is checked in the same call that mints.
- Ruled out: a closed path: the owner can set the sale state and the signer, so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
