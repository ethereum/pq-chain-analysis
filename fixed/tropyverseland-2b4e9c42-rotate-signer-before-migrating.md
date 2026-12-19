---
id: tropyverseland-2b4e9c42-rotate-signer-before-migrating
format: 2
title: Minting stops for buyers if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  name: TropyverseLand
  code: verified
  code_url: https://etherscan.io/address/0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xba2c54bb9859e3fcfef965bc851a0edee6141f42'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  lines:
  - 2135
  - 2157
  has: address signer = ECDSA.recover(message, _signature);
  says: verifySignature recovers the signer address with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  line: 2153
  has: _receiver != address(0) && signer == signerAddress
  says: the recovered address must equal the stored signer address
  for:
  - evidence-1
  - what
- id: stored
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  line: 1827
  has: address signerAddress;
  says: the signer address is kept in contract storage
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  line: 1561
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - justification
  - what
- id: empty
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  lines:
  - 1561
  - 1565
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  lines:
  - 1413
  - 1418
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - what
- id: mint
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  lines:
  - 2045
  - 2054
  has: function mint( string[] memory _assets, string memory _nonce, bytes calldata _signature ) external payable
    mintCompliance(_assets) { require(!usedNonce[_nonce], INVALID_SIGNATURE); require( verifySignature(msg.sender,
    _assets, msg.value, _nonce, _signature),
  says: mint checks the signer's signature before minting
  for:
  - evidence-1
  - what
- id: mint2
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  lines:
  - 2071
  - 2082
  has: function mintWithCommission( string[] memory _assets, address _recruiter, address _agent, string memory _nonce,
    bytes calldata _signature ) external payable mintCompliance(_assets) { require(!usedNonce[_nonce], INVALID_SIGNATURE);
    require( verifySignature(msg.sender, _assets, msg.value, _nonce, _signature),
  says: mintWithCommission checks the signer's signature before minting
  for:
  - evidence-1
  - what
- id: guards
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  lines:
  - 1863
  - 1880
  has: require(publicSaleActive == true, PUBLIC_SALE_NOT_ACTIVE);
  says: minting requires the public sale to be active and supply below the cap
  for:
  - what
- id: setter
  source: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  file: contracts/TropyverseLand.sol
  lines:
  - 1999
  - 2002
  has: function setSignerAddress(address _signer) public onlyOwner { require(signerAddress != _signer, SET_SIGNER_ERROR);
    signerAddress = _signer; }
  says: only the owner can replace the stored signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  fn: owner()(address)
  is: '0xba2c54bb9859e3fcfef965bc851a0edee6141f42'
  says: the owner that can call setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xba2c54bb9859e3fcfef965bc851a0edee6141f42'
  is: empty
  says: the owner is an externally owned account, not a contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xba2c54bb9859e3fcfef965bc851a0edee6141f42'
  min: 1
  says: the owner has sent transactions and is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  fn: getSignerAddress()(address)
  from: '0xba2c54bb9859e3fcfef965bc851a0edee6141f42'
  is: '0xabaf95265227261607d3c6ec197756557f3522b1'
  says: the stored signer key at the block is 0xabaf95265227261607d3c6ec197756557f3522b1
  for:
  - evidence-3
- id: signer-code
  code: '0xabaf95265227261607d3c6ec197756557f3522b1'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale
  call: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  fn: publicSaleActive()(bool)
  is: true
  says: the public sale is active
  for:
  - evidence-3
  - what
- id: supply
  call: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens have been minted
  for:
  - evidence-3
  - what
- id: cap
  call: '0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4'
  fn: MAX_SUPPLY()(uint256)
  is: 2100
  says: the supply cap leaves room to mint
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
- who: r-2b4e9c42, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TropyverseLand''s public mint functions trust a stored signer key that the owner replaces with
    setSignerAddress. The study filed the row LOW; a notice that breaks only when that key holder moves its own
    account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part: the signer currently
    holds an EIP-7702 delegation which still recovers, the owner is a live account with no code, and there is no
    ERC-1271 or direct unsigned path. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: both public mints recover the signer with ECDSA and compare with the stored address, the owner replaces it, and the sale is active with no tokens minted."
  claims: "b3d8fcb6664e9af5c9c27bc652e15e990c3e23fd6fb2f49e10cc5d038acc0404"
related: []
---

## What happens

Buyers mint TropyverseLand NFTs with an ECDSA signature from a stored signer key the owner can replace. If the signer's account takes real code, public minting reverts until the owner sets a new key; an EIP-7702 delegation still works. The sale is active and no tokens have been minted yet.

## Evidence

- [verifySignature](https://etherscan.io/address/0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4#code) recovers the signer with ECDSA and requires it to equal the stored signer address; both public mint functions call it.
- [The owner](https://etherscan.io/address/0xba2c54bb9859e3fcfef965bc851a0edee6141f42) can replace the signer key with setSignerAddress.
- The stored [signer account](https://etherscan.io/address/0xabaf95265227261607d3c6ec197756557f3522b1) holds an EIP-7702 delegation; the sale is active and no tokens have been minted.

## Reviewer notes

### Mechanism

TropyverseLand is an ERC-721 sale. Its public mint functions mint (lines 2045-2068) and mintWithCommission (lines 2071-2107) both call verifySignature (lines 2135-2157), which hashes the receiver, assets, price and nonce, signs the hash with ECDSA.toEthSignedMessageHash, recovers the signer with ECDSA.recover (line 2151) and requires the result to equal the stored signerAddress (line 2153). ECDSA.recover calls ecrecover (line 1561); when ecrecover returns address(0) it returns InvalidSignature (lines 1562-1564) and _throwError reverts with "ECDSA: invalid signature" (line 1417). Under EIP-8151 an account with real code yields no recovered address, so both public mint functions revert for every caller until the signer is replaced. signerAddress is set in the constructor (line 1903) and replaced by setSignerAddress (lines 1999-2002), onlyOwner. At the block: the owner 0xba2c54bb9859e3fcfef965bc851a0edee6141f42 is an EOA with nonce 78, the stored signer is 0xabaf95265227261607d3c6ec197756557f3522b1 and holds an EIP-7702 delegation (still recovered under EIP-8151), publicSaleActive is true and totalSupply is 0 of MAX_SUPPLY 2100. verifyTransactionHistory (lines 2253-2262) also compares a recovered signer with signerAddress for the view getTransferHistory.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the source has no isValidSignature call; both recoveries compare the recovered address with signerAddress (lines 2135-2157 and 2253-2262).
- Ruled out: The signer key is set and the sale is active (publicSaleActive true, totalSupply 0, MAX_SUPPLY 2100), so the signed path is open, not closed.
- Ruled out: The signer account holds an EIP-7702 delegation, which EIP-8151 still recovers; the path works today and breaks only if the account takes real code.
- Ruled out: The owner is an EOA with nonce 78 (live) and the owner-only setter writes signerAddress, so the key can be rotated.
- Ruled out: The signature is checked in the same call that uses it, so it is not a signature checked again after others relied on it; the recovered address is the contract's stored signer, not the caller or a user.
- Ruled out: No fixed gas is given to ecrecover: the Solidity ecrecover call forwards gas, so a fixed-gas break does not apply.
- Ruled out: The dossier has no scan, use, replays or recoveries for this address, so there is no executed failure to cite; the finding rests on verified source and state at the block.
- Ruled out: adminMint is onlyOwner and does not use the signer; the notice covers the two public mint functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
