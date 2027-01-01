---
id: structerc721-89b207ea-fixed-signer
format: 2
title: Nakamotos III allowlist mint stops once its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the private mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89b207ea9d00484a0b3051f8e24b543c2c59f08a'
  name: StructERC721
  code: verified
  code_url: https://etherscan.io/address/0x89b207ea9d00484a0b3051f8e24b543c2c59f08a#code
  copies: 29
  family: 'b98aabff90ef0cc27cc40e8e4587afe3'
  admin: '0x9e0c000c465baf5169318da09c61fc07735497e3'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the allowlist signer key off real code, or run any later sale through publicMint via setMintSettings.
evidence_level: source
checks:
- id: priv-sig
  source: '0x1ad74ab09a04f0f5f3ceeefabcf79dd823f96e7b'
  file: contracts/mint/logic/erc721/StructERC721.sol
  lines:
  - 385
  - 392
  has: if (config.signer != ECDSA.recover(
  says: privateMint requires the stored signer's signature
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  source: '0x1ad74ab09a04f0f5f3ceeefabcf79dd823f96e7b'
  file: contracts/mint/logic/erc721/StructERC721.sol
  line: 162
  has: config = _config;
  says: config, with the signer, is written in initialize
  for:
  - evidence-1
  - justification
  - what
- id: pub-mint
  source: '0x1ad74ab09a04f0f5f3ceeefabcf79dd823f96e7b'
  file: contracts/mint/logic/erc721/StructERC721.sol
  lines:
  - 401
  - 406
  has: _mint(amount, mintSettings.publicPrice);
  says: publicMint needs no signature
  for:
  - justification
- id: set-ms
  source: '0x1ad74ab09a04f0f5f3ceeefabcf79dd823f96e7b'
  file: contracts/mint/logic/erc721/StructERC721.sol
  lines:
  - 303
  - 325
  has: mintSettings = newMintSettings;
  says: the owner sets the mint status
  for:
  - action
- id: release-all
  source: '0x1ad74ab09a04f0f5f3ceeefabcf79dd823f96e7b'
  file: contracts/mint/logic/erc721/StructERC721.sol
  lines:
  - 425
  - 428
  has: release(payable(payee(i)));
  says: proceeds go to the splitter's payees
  for:
  - whose
- id: signer
  call: '0x89b207ea9d00484a0b3051f8e24b543c2c59f08a'
  fn: config()(address,uint16,uint16,bool,bool,bool)
  args: []
  is:
  - '0xf661eaff557a8a1bcb1400d67dd34c6e1d01dfc4'
  - 3333
  - 3
  - true
  - true
  - true
  says: the allowlist signer
  for:
  - what
- id: signer-eoa
  code: '0xf661eaff557a8a1bcb1400d67dd34c6e1d01dfc4'
  is: empty
  says: the signer has no code
  for:
  - what
- id: status
  call: '0x89b207ea9d00484a0b3051f8e24b543c2c59f08a'
  fn: mintSettings()(uint8,uint16,uint112,uint112)
  args: []
  is:
  - 2
  - 33
  - 3300000000000000
  - 3300000000000000
  says: the mint status is PUBLIC
  for:
  - what
- id: priv-unlocked
  call: '0x89b207ea9d00484a0b3051f8e24b543c2c59f08a'
  fn: functionLocked(bytes4)(bool)
  args:
  - '0x92eca5b4'
  is: 'false'
  says: privateMint is not locked
  for:
  - what
- id: ms-unlocked
  call: '0x89b207ea9d00484a0b3051f8e24b543c2c59f08a'
  fn: functionLocked(bytes4)(bool)
  args:
  - '0xb3e85798'
  is: 'false'
  says: setMintSettings is not locked
  for:
  - action
- id: owner
  call: '0x89b207ea9d00484a0b3051f8e24b543c2c59f08a'
  fn: owner()(address)
  args: []
  is: '0x9e0c000c465baf5169318da09c61fc07735497e3'
  says: the owner
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89b207ea9d00484a0b3051f8e24b543c2c59f08a'
  is: '3300000000000000'
  says: the contract holds 0.0033 ETH
  for:
  - whose
- id: "who-sends"
  source: "0x1ad74ab09a04f0f5f3ceeefabcf79dd823f96e7b"
  file: "contracts/mint/logic/erc721/StructERC721.sol"
  line: 390
  has: "ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(msg.sender))),"
  says: "privateMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-89b207ea, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StructERC721 proxy: the allowlist mint needs the signer set once in initialize, so it stops once
    that key takes code; the sale is public today and the owner can keep later sales public; releaseAll pays the
    payees with no signature. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (the implementation''s verified source was
    added from Sourcify). Refuter agreed.'
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks re-ran ok; the private mint is a refused act on a signer set once in initialize; publicMint needs no signature; proceeds go to the splitter, not behind the signature."
  claims: "8edf4ed84ff4d0d883dca4871e19c97030cf742710adf634a86c3df23cf68c62"
related: []
---

## What happens

The private mint accepts a buyer only with an ECDSA signature from a signer set once at deployment; no function changes it. The sale is public today and the signer has no code. If it takes real code, the private mint cannot reopen. Allowlisted buyers cannot make it vouch.

## Evidence

- [privateMint](https://etherscan.io/address/0x1ad74ab09a04f0f5f3ceeefabcf79dd823f96e7b#code) reverts unless config.signer signed the buyer's address; config is written only in initialize.

## Reviewer notes

### Mechanism

The proxy delegates to a fixed implementation. privateMint (lines 385-395) needs status PRIVATE or OPEN and reverts unless ECDSA.recover of the buyer's address equals config.signer. config is written whole only in initialize (line 162, initializer); setRevealed and setOperatorFilter change other fields only. Status at the block is PUBLIC (2). The owner, a plain account, can set any status with setMintSettings (lines 303-326), which is not locked. publicMint (401-406) needs no signature. Mint proceeds leave through the payment splitter (releaseAll, onlyOwner, and release). The contract holds 0.0033 ETH. Amended text: allowlisted buyers need the key's signature and lose the private mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 30 addresses run this code.
- Ruled out: the receipt issuer: _validatePrepaid returns false on a bad receipt and the owner then pays the fee (lines 241-253, 200-201, 321-322); nothing reverts.
- Ruled out: an ERC-1271 path: privateMint only calls ECDSA.recover (line 389).
- Ruled out: locked funds: release and releaseAll pay the splitter's payees with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
