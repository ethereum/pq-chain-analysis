---
id: takrutv2-fab0c227-rotate-signer-before-migrating
format: 2
title: Takrut's mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  name: TakrutV2
  code: verified
  code_url: https://etherscan.io/address/0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e#code
  proxy_of: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6d4c95fd8c53f7bd401751949c22e2b792970e30'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSaleConfig and setFreeMintValidator before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: allowlist
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  lines:
  - 114
  - 117
  has: _verify(saleId, _hash(_msgSenderERC721A(), saleId), signature), "Invalid signature"
  says: allowlistMint reverts unless the signature for the sender and sale verifies
  for:
  - evidence-1
  - what
  - whose
- id: freemint
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  lines:
  - 194
  - 200
  has: _verifyFreeMint( _hashFreeMint(_msgSenderERC721A(), secretCode), signature ), "Invalid signature"
  says: freeMint reverts unless the signature for the sender and code verifies
  for:
  - evidence-1
  - what
  - whose
- id: verify
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  lines:
  - 316
  - 318
  has: _saleConfig[saleId].signerAddress == ECDSAUpgradeable.recover(digest, signature);
  says: the allowlist signature is recovered with ECDSA and compared with the sale's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: verifyfree
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  lines:
  - 337
  - 339
  has: freeMintSignerAddress == ECDSAUpgradeable.recover(digest, signature);
  says: the free-mint signature is recovered with ECDSA and compared with the stored free-mint signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 157
  - 159
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: recovery uses the ecrecover built-in, and an empty result is an invalid signature
  for:
  - what
- id: setsale
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  lines:
  - 247
  - 258
  has: address signerAddress, uint256 maxPerRound ) public onlyOwner {
  says: setSaleConfig, owner only, sets a sale's signer
  for:
  - action
  - evidence-2
  - justification
- id: setfree
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  lines:
  - 342
  - 350
  has: function setFreeMintValidator(address freeMintSignerAddress_) public onlyOwner
  says: setFreeMintValidator, owner only, replaces the free-mint signer
  for:
  - action
  - evidence-2
  - justification
- id: status
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  line: 269
  has: function setSaleStatus(uint256 saleId, bool enabled) external onlyOwner
  says: the owner can enable a sale
  for:
  - evidence-2
  - what
- id: newfree
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutV2.sol
  line: 59
  has: function setNewMaxFreeSupply(uint256 _newMaxFreeSupply) public onlyOwner
  says: the owner can raise the free-mint supply
  for:
  - what
- id: freecheck
  source: '0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e'
  file: contracts/upgrades/TakrutSaleV2.sol
  line: 193
  has: require(MAX_FREE_SUPPLY > 0, "All free mint has been claimed!");
  says: freeMint reverts while the free supply is 0
  for:
  - what
- id: owner
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: owner()(address)
  is: '0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e'
  says: the owner that can replace the signer and reopen sales
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e'
  min: 109
  says: the owner account has sent at least 109 transactions
  for:
  - evidence-2
  - what
- id: ownerempty
  code: '0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: signer1
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: getSaleConfig(uint256)(bool,uint8,uint8,uint64,address,uint256)
  args:
  - 1
  is:
  - false
  - 4
  - 4
  - 50000000000000000
  - '0xbf17bcb397010d16be98b0c21f4e0183f1b61cac'
  - 2566
  says: sale 1 is disabled and its signer is 0xbf17...1cac
  for:
  - what
- id: sale1
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: getSaleConfig(uint256)(bool,uint8,uint8,uint64,address,uint256)
  args:
  - 1
  is:
  - false
  - 4
  - 4
  - 50000000000000000
  - '0xbf17bcb397010d16be98b0c21f4e0183f1b61cac'
  - 2566
  says: sale 1 is disabled
  for:
  - what
- id: sale2
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: getSaleConfig(uint256)(bool,uint8,uint8,uint64,address,uint256)
  args:
  - 2
  is:
  - false
  - 2
  - 2
  - 40000000000000000
  - '0xbf17bcb397010d16be98b0c21f4e0183f1b61cac'
  - 4358
  says: sale 2 is disabled, same signer
  for:
  - what
- id: sale3
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: getSaleConfig(uint256)(bool,uint8,uint8,uint64,address,uint256)
  args:
  - 3
  is:
  - false
  - 1
  - 1
  - 40000000000000000
  - '0xbf17bcb397010d16be98b0c21f4e0183f1b61cac'
  - 92
  says: sale 3 is disabled, same signer
  for:
  - what
- id: public
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: getPublicSaleConfig()(bool,uint8,uint8,uint64,address,uint256)
  is:
  - false
  - 0
  - 5
  - 200000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  says: the public sale is disabled
  for:
  - what
- id: maxfree
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: MAX_FREE_SUPPLY()(uint256)
  is: 0
  says: no free-mint supply is left
  for:
  - what
- id: freeon
  call: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  fn: isFreeMintEnabled()(bool)
  is: true
  says: the free mint is switched on
  for:
  - what
- id: freesigner
  storage: '0xfab0c2274ce0a9a8a290b4e0586030aadf0ff55c'
  slot: 257
  is: '0x000000000000000000000000bf17bcb397010d16be98b0c21f4e0183f1b61cac'
  says: the private free-mint signer (the slot after _devMultiSigWallet at 256, before MAX_SUPPLY at 258) is 0xbf17...1cac
  for:
  - what
- id: signernocode
  code: '0xbf17bcb397010d16be98b0c21f4e0183f1b61cac'
  is: empty
  says: the signer account has no code today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fab0c227, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): the Takrut proxy (verified TakrutV2) checks allowlist
    and free mints with OpenZeppelin ECDSA.recover against stored signers (no code, no ERC-1271 path); the live
    owner (109 transactions) replaces them with setSaleConfig and setFreeMintValidator and can reopen sales, which
    are all off at the block. 528 of 10,000 minted. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "26f2adb46e2d0311ff8fadc5bd081a323d1596557d0c11c85fa05ade5cf18091"
related: []
---

## What happens

Takrut's allowlist and free mints need an ECDSA signature from a signer the owner stores. All sales are off and the free mint has no supply left, but the owner can reopen them. If the signer's account takes real code, these mints refuse everyone; an EIP-7702 delegation still works.

## Evidence

- [allowlistMint and freeMint](https://etherscan.io/address/0xbdf6edbe467b96b002cf06388c8c0a28016a1d3e#code) recover the signature with ECDSA and revert unless it matches the stored signer.
- The [owner](https://etherscan.io/address/0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e) can replace the signer with setSaleConfig and setFreeMintValidator, and reopen the sales.

## Reviewer notes

### Mechanism

allowlistMint (TakrutSaleV2, lines 108-149) requires _verify(saleId, hash of sender and saleId, signature); _verify (lines 311-319) compares _saleConfig[saleId].signerAddress with ECDSAUpgradeable.recover. freeMint (lines 180-210) requires _verifyFreeMint, which compares the private freeMintSignerAddress (slot 257) with ECDSA recover (lines 332-340). OpenZeppelin recover reverts when ecrecover returns zero, so a signer whose account has real code makes both mints revert under EIP-8151. setSaleConfig (lines 247-260) and setFreeMintValidator (lines 342-351) are onlyOwner and replace the signer. At block 26,438,999 sales 1 to 3 use signer 0xbf17bcb3...1cac (also the free-mint signer, an account with no code and nonce 0), all sales and the public sale are disabled, isFreeMintEnabled is true but MAX_FREE_SUPPLY is 0, so freeMint reverts before the signature check. The owner, 0x7303bd4d...bc4e, an account with no code and 109 transactions, can reopen sales (setSaleStatus), raise MAX_FREE_SUPPLY (setNewMaxFreeSupply) and also owns the ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verify and _verifyFreeMint have none (lines 311-319, 332-340).
- Ruled out: a closed path: sales are disabled and the free supply is 0, but the owner is a live account that can reopen both (setSaleStatus, setNewMaxFreeSupply).
- Ruled out: publicMint (lines 151-163) needs no signature, so buyers keep a path when the owner enables the public sale; devMint is owner-only.
- Ruled out: no failure under EIP-8151 alone: the recovery is through the ecrecover built-in with all gas forwarded, and nobody migrating means nothing changes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
