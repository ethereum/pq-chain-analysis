---
id: hyperminterc721a-2-3-0-bb4e5e06-rotate-signer-before-migrating
format: 2
title: Authorisation signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed transfers refuse a signer on real code; the contract manager can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  name: HyperMintERC721A_2_3_0
  code: verified
  code_url: https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b58d24ed811b1cba23887855982f283fade1493'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the authorisation address with setAddresses before moving that key's account to real code.
evidence_level: source
checks:
- id: rectransfer
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  line: 368
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: transferAuthorised compares the recovered address with the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: recbuy
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  line: 251
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: buyAuthorised makes the same comparison
  for:
  - notes
- id: ecrecover
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  lines:
  - 171
  - 173
  has: function setAddresses(
  says: setAddresses stores a new set of addresses and is restricted to the contract manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mgrguard
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/Ownable_1_0_0.sol
  lines:
  - 99
  - 102
  has: _msgSender() == _contractManager
  says: onlyContractManager lets only the stored contract manager call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager
  call: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  fn: contractManager()(address)
  is: '0x007c76f38da709b75a8a9a7373ce40981d91cd38'
  says: the contract manager at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  fn: addresses()(address,address,address,address,address,address,address)
  is:
  - '0x7b58d24ed811b1cba23887855982f283fade1493'
  - '0x7b58d24ed811b1cba23887855982f283fade1493'
  - '0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2'
  - '0x0000000000000000000000000000000000000000'
  - '0x62d516276381042016b38b65c89c05ea59ccb13b'
  - '0x7b58d24ed811b1cba23887855982f283fade1493'
  - '0x72ec88d4318e0a976d0999f5d6ad943bc0ac3b7a'
  says: the third stored address, the authorisation address, is 0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2
  for:
  - what
- id: signercode
  code: '0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2'
  is: empty
  says: the authorisation address has no code
  for:
  - what
- id: signernonce
  nonce: '0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2'
  is: 0
  says: the authorisation address has sent no transaction
  for:
  - what
- id: cap
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  lines:
  - 279
  - 280
  has: _totalMinted() + _amount > tokenConfig.maxSupply
  says: a purchase reverts when the minted count plus the amount exceeds the cap
  for:
  - what
- id: minted
  call: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  fn: supply()(uint256)
  is: 500
  says: 500 tokens are minted
  for:
  - what
- id: tokencfg
  call: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  fn: tokenConfig()(uint256,uint256,uint256)
  is:
  - 1500000000000000000
  - 500
  - 3
  says: the cap is 500
  for:
  - what
- id: expiry
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  has: if (block.timestamp >= _expires) revert SignatureExpired();
  says: transferAuthorised refuses an expired signature
  line: 352
  for:
  - what
- id: noncontract
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  has: external override nonContract
  says: transferAuthorised carries the nonContract modifier
  line: 351
  for:
  - what
- id: nonmod
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  has: tx.origin != msg.sender
  says: nonContract requires the caller to be the transaction origin
  lines:
  - 392
  - 395
  for:
  - notes
- id: bypass
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  has: msg.sig == this.transferAuthorised.selector
  says: a transfer by transferAuthorised skips the public-transfer switch
  lines:
  - 397
  - 402
  for:
  - what
- id: settoken
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  has: onlyContractManager
  says: setTokenConfig, which sets the cap, is restricted to the contract manager
  lines:
  - 159
  - 163
  for:
  - notes
- id: buyon
  source: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  file: src/contracts/HyperMintERC721A_2_3_0.sol
  has: if (!generalConfig.allowBuy) revert BuyDisabled();
  says: purchases need allowBuy
  line: 386
  for:
  - what
- id: gencfg
  call: '0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce'
  fn: generalConfig()(string,string,string,string,bool,bool,uint256,uint256,uint256,uint256)
  is:
  - Vanta Club
  - VANTA
  - https://api.hypermint.com/metadata/1748046e-a7e7-4988-8896-30395cf9b664
  - https://api.hypermint.com/metadata/1748046e-a7e7-4988-8896-30395cf9b664/
  - true
  - true
  - 1708707600
  - 0
  - 500
  - 500
  says: allowBuy and allowPublicTransfer are on and no sale close date is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bb4e5e06, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the stored authorisation address signs transferAuthorised
    and buyAuthorised with ECDSA; the contract manager replaces it with setAddresses; purchases are dormant (supply
    equals the cap) and the signed transfer bypasses the public-transfer switch.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferAuthorised (sol:368) compares ECDSA.recover with addresses.authorisationAddress, bypasses the public-transfer switch (bypass), and setAddresses is onlyContractManager (setter, mgrguard, manager); cap 500 = supply() 500, so buys dormant, transfers live."
  claims: "c6a5feb2a171aad1efc9592058dc03bb2aa8a6098563b51e9e5486ddeba12e70"
related: []
---

## What happens

Authorised transfers pass when the stored authorisation address signed them with ECDSA. If that address takes real code, its signatures stop counting; the manager can replace it. Signed transfers are live; signed purchases revert while the 500 cap is minted.

## Evidence

- [transferAuthorised](https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code) recovers the signature with ECDSA and compares it with the stored authorisation address.
- [setAddresses](https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code) lets the contract manager store a new authorisation address.

## Reviewer notes

### Mechanism

rectransfer, ecrecover, signer: transferAuthorised compares the ECDSA recovery with the stored authorisation address. expiry, noncontract, nonmod: it also needs an unexpired signature and an externally owned caller. bypass, gencfg: it skips the public-transfer switch. setter, mgrguard, manager: setAddresses replaces the address. cap, minted, tokencfg, settoken, buyon, gencfg: purchases revert at the cap, which the manager can raise.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the signed functions have no such path (rectransfer, recbuy).
- Ruled out: The cap can be raised by the manager (settoken), so signed purchases are dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
