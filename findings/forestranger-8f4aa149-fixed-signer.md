---
id: forestranger-8f4aa149-fixed-signer
format: 2
title: ForestRanger whitelist mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist minting needs the fixed signer's voucher; if that account takes real code, recovery fails
  and mint reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  name: ForestRanger
  code: verified
  code_url: https://etherscan.io/address/0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787#code
  copies: 1
  upgradeable: 'no'
  admin: '0x390dcfddebeff949b9862ec91d7be337b8995553'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new contract with a new signer, before the signer
  migrates.
evidence_level: source
checks:
- id: signer-var
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 64
  has: address public _signer;
  says: the contract keeps one signer address in public storage
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 70
  has: _signer = signer;
  says: the constructor sets the signer once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: free-check
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 144
  has: require(_signer == signatureWallet(msg.sender, signature), "not in white list");
  says: freeMint requires the signature to recover to _signer
  for:
  - evidence-1
  - justification
  - what
- id: pre-check
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 194
  has: require(_signer == signatureWallet(msg.sender, signature), "not in white list");
  says: _preMint requires the signature to recover to _signer
  for:
  - evidence-1
  - justification
  - what
- id: sigwallet
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  lines:
  - 244
  - 252
  has: ECDSA.recover(hash, signature)
  says: signatureWallet recovers the signer from the minter address with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - justification
  - what
- id: no-setter
  selector: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: setSigner(address)
  absent: true
  says: no setSigner function is in the runtime code
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function is in the runtime code
  for:
  - evidence-2
  - what
- id: free-sel
  selector: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: freeMint(bytes)
  says: the deployed code has freeMint
  for:
  - evidence-2
  - what
- id: pre-sel
  selector: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: preMintNormal(uint256,bool,bytes)
  says: the deployed code has preMintNormal
  for:
  - evidence-2
  - what
- id: pre-call
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  lines:
  - 155
  - 157
  has: _preMint(Size.OG, amount, useEth, signature);
  says: preMintOG passes its voucher to _preMint
  for:
  - what
- id: pre-call2
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  lines:
  - 169
  - 171
  has: _preMint(Size.Normal, amount, useEth, signature);
  says: preMintNormal passes its voucher to _preMint
  for:
  - what
- id: signer
  call: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: _signer()(address)
  is: '0xeAFB2019a8E7ddFB52763D6B0D49f53983Bc0764'
  says: the fixed signer at the block is 0xeafb2019
  for:
  - action
- id: signer-code
  code: '0xeafb2019a8e7ddfb52763d6b0d49f53983bc0764'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
- id: signer-nonce
  nonce: '0xeafb2019a8e7ddfb52763d6b0d49f53983bc0764'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - evidence-3
- id: stage
  call: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: currentStage()(uint8)
  is: 3
  says: currentStage is 3, the public sale stage, at the block
  for:
  - evidence-2
  - what
- id: free-stage
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 143
  has: require(currentStage == Stage.FreeMint, "free mint not start");
  says: freeMint runs only in the FreeMint stage
  for:
  - what
- id: pre-stage
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 193
  has: require(currentStage == Stage.PreSale, "pre sale not start");
  says: _preMint runs only in the PreSale stage
  for:
  - what
- id: free-reverts
  call: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: freeMint(bytes)
  args:
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: free mint not start
  says: freeMint reverts at the block because the stage is not FreeMint
  for:
  - what
- id: pre-reverts
  call: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: preMintNormal(uint256,bool,bytes)
  args:
  - 1
  - true
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: pre sale not start
  says: preMintNormal reverts at the block because the stage is not PreSale
  for:
  - what
- id: set-stage
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 97
  has: function setStage(Stage _stage) external onlyOwner {
  says: setStage is restricted to the owner
  for:
  - what
- id: owner
  call: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: owner()(address)
  is: '0x390DcFdDeBEff949b9862ec91D7Be337b8995553'
  says: the owner at the block is 0x390dcfdd
  for:
  - what
- id: owner-code
  code: '0x390dcfddebeff949b9862ec91d7be337b8995553'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x390dcfddebeff949b9862ec91d7be337b8995553'
  is: 323
  says: the owner account has sent 323 transactions at the block
  for:
  - evidence-3
  - what
- id: normal-supply
  call: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: totalSupplyBySize(uint8)(uint256)
  args:
  - 1
  is: 357
  says: 357 Normal tokens are minted at the block
  for:
  - evidence-3
- id: normal-cap
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 68
  has: 5000, 4991
  says: the Normal size cap is 5,000 tokens
  for:
  - evidence-3
- id: og-supply
  call: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  fn: totalSupplyBySize(uint8)(uint256)
  args:
  - 0
  is: 4990
  says: 4,990 OG tokens are minted at the block
  for:
  - notes
- id: og-cap
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 67
  has: 4990, 1
  says: the OG size cap is 4,990 tokens
  for:
  - notes
- id: eoa-gate
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  line: 142
  has: require(msg.sender == tx.origin, "no contracts please");
  says: freeMint requires the caller to be the transaction sender
  for:
  - what
- id: onlyeoa
  source: '0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787'
  file: contracts/ForestRanger.sol
  lines:
  - 136
  - 139
  has: require(msg.sender == tx.origin
  says: _preMint's onlyEOA gate requires the caller to be the transaction sender
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f4aa149, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ForestRanger is a PQ-17 migration notice (INFORMATIONAL, liveness): freeMint, preMintOG and preMintNormal
    take a voucher from a signer set in the constructor; currentStage is PublicSale at the block and the live owner
    can setStage back. No setter, no ERC-1271; minters submit and cannot make the signer vouch, so unfixed third-party.
    Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint, preMintOG and preMintNormal take a voucher from the fixed signer; currentStage is PublicSale at the block; minters cannot make it vouch, so unfixed third-party; all checks pass."
  claims: "88a2f3ed6acd6bd2c67aba9dd5c07f657db2f9f4624afa904b5ad8ca4d3792a9"
related: []
---

## What happens

Whitelist mints freeMint, preMintOG and preMintNormal take a voucher from a signer key set at deployment. The sale is in its public stage at the block; the owner can set the stage back. If the signer takes real code, recovery fails: minters lose the mint, not the signer, and cannot make it vouch.

## Evidence

- [ForestRanger.sol](https://etherscan.io/address/0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787#code) sets the signer once in its constructor and checks freeMint and preMint vouchers against it with ECDSA.recover.
- [The deployed code](https://etherscan.io/address/0x8f4aa1497c395c0dc6482019c1fd5db6cdee4787#code) has freeMint and the preMint functions, no signer setter, no ERC-1271 path, and its stage is public at the block.
- [The signer account](https://etherscan.io/address/0xeafb2019a8e7ddfb52763d6b0d49f53983bc0764) has no code and has sent no transaction at the block; the owner is a live account and 357 of 5,000 Normal tokens are minted.

## Reviewer notes

### Mechanism

freeMint (ForestRanger.sol lines 141-153) and _preMint (lines 192-217, called by preMintOG at 155-157 and preMintNormal at 169-171) both require _signer == signatureWallet(msg.sender, signature). signatureWallet (lines 244-252) hashes the minter address with the EIP-191 prefix and calls ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 157). _signer is written once in the constructor (line 70); the contract is verified, is not a proxy, and no function writes it again. freeMint requires Stage.FreeMint (line 143) and _preMint Stage.PreSale (line 193); currentStage is 3 (PublicSale) at the block, so both revert until the owner calls setStage (line 97); the owner account has no code and nonce 323. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts with 'ECDSA: invalid signature' and the whitelist mints revert. The minter sends the transaction itself (msg.sender == tx.origin, lines 137 and 142) and loses the mint; the signer's code never runs in that transaction to vouch, and the contract has no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the signer: the source calls ECDSA.recover directly and neither isValidSignature selector is in the runtime code.
- Ruled out: a way to replace the signer: _signer is written only in the constructor (line 70), setSigner(address) is absent, and the address is not a proxy.
- Ruled out: a fixed gas amount: signatureWallet forwards all remaining gas to ecrecover, so the 5,900-gas cold price stops nothing.
- Ruled out: the path closed for good: at the block currentStage is PublicSale (3), but setStage is onlyOwner and the owner is a live account (no code, nonce 323), so the owner can switch back; Normal supply is 357 of 5,000, so room remains.
- Ruled out: OG tokens are sold out (4,990 of 4,990), so preMintOG could not run even if the stage returned; preMintNormal has room.
- Ruled out: an empty recovery read as a match: ECDSA.tryRecover returns InvalidSignature and recover reverts when ecrecover returns zero, so a failed recovery cannot equal _signer.
- Ruled out: a direct mint without a voucher: publicMintOG and publicMintNormal need no signature, but they are a separate paid path open only in PublicSale; they do not replace the whitelist mint.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
