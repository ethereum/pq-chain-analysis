---
id: thesheep-458fb411-fixed-signer
format: 2
title: Test NFT whitelist mint stops if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the key is set only at deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  name: TheSheep
  code: verified
  code_url: https://etherscan.io/address/0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9de628fd900f1159c1285c7d53e8da97276e24bd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code, or deploy a new contract with a new signer before
  it migrates.
evidence_level: source
checks:
- id: recover
  source: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  file: TheSheep.sol
  line: 295
  has: _signer == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  file: TheSheep.sol
  line: 293
  has: bytes32 messageHash = keccak256(abi.encodePacked(msg.sender));
  says: the voucher signs the caller's address, so the buyer sends the mint
  for:
  - what
- id: ctor
  source: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  file: TheSheep.sol
  line: 117
  has: _signer = signer;
  says: the signer is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  file: TheSheep.sol
  line: 152
  has: require(verifyAddressSigner(signature), "Signature valudation failed.");
  says: the whitelist mint requires the signer's voucher
  for:
  - what
- id: pay
  source: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  file: TheSheep.sol
  lines:
  - 174
  - 177
  has: msg.value >= (_minMintPriceForWhitelist * mintCount)
  says: the buyer pays the whitelist price in ETH
  for:
  - notes
- id: signer
  storage: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  slot: '0x7'
  is: '0x000000000000000000000000587c6237c258377e6bda2a4bdeacb16f184da3a1'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x587c6237c258377e6bda2a4bdeacb16f184da3a1'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0x587c6237c258377e6bda2a4bdeacb16f184da3a1'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: perm
  storage: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: '_mintPermission is DENY: minting is closed at the block'
  for:
  - what
- id: reopen
  source: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  file: TheSheep.sol
  lines:
  - 274
  - 276
  has: function allowMintForWhitelistRaffle() public onlyAdmin {
  says: the admin can reopen the whitelist mint
  for:
  - what
- id: admin
  storage: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  slot: '0x6'
  is: '0x0000000000000000000000009de628fd900f1159c1285c7d53e8da97276e24bd'
  says: _admin, who can open and close minting
  for:
  - admin
  - what
- id: admincode
  code: '0x9de628fd900f1159c1285c7d53e8da97276e24bd'
  is: empty
  says: the admin is an account with no code
  for:
  - what
- id: adminnonce
  nonce: '0x9de628fd900f1159c1285c7d53e8da97276e24bd'
  is: 8
  says: the admin has sent transactions
  for:
  - what
- id: name
  call: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  fn: name()(string)
  is: THESHEEP - TEST
  says: the token is named as a test deployment
  for:
  - what
- id: wlprice
  storage: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  slot: '0xe'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: '_minMintPriceForWhitelist is 0: the whitelist mint costs nothing'
  for:
  - what
- id: wlprice-ctor
  source: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  file: TheSheep.sol
  line: 124
  has: _minMintPriceForWhitelist = minMintPriceForWhitelist;
  says: the whitelist price is written in the constructor; no other function writes it
  for:
  - what
- id: layout
  storage: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  slot: '0x10'
  is: '0x0000000000000000000000000000000000000000000000000000000000000adc'
  says: _maxTokenId is 2780 in slot 0x10, confirming slot 0xe is the whitelist price
  for:
  - what
- id: withdraw-is-admin
  storage: '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  slot: '0x12'
  is: '0x0000000000000000000000009de628fd900f1159c1285c7d53e8da97276e24bd'
  says: _withdrawAddress, which receives every mint payment, is the admin
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-458fb411, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the whitelist mint is free (whitelist price slot 0xe is 0, set only in the constructor);
    drop ''paying ETH''; whose: no users'' ETH is at stake on this path and the contract holds 0 ETH; ''users''
    is not backed, leave it empty or say the mint is free (the card was edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TheSheep (test deployment): the whitelist mint accepts only vouchers from one signer key set in the
    constructor, no setter; buyers send the mint; minting is set to DENY and the live admin can reopen it. PQ-17
    INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Corrections by the reader
    on the refuter''s objections: what-1 says the whitelist mint is free (price 0, set only in the constructor),
    not paid; whose is operator (0 ETH held, public-mint payments go to the admin''s withdraw address), with the
    refuter''s checks added.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. TheSheep (test deployment): the whitelist mint accepts only vouchers from one signer key set in the constructor, no setter; buyers send the mint; minting is set to DENY and the live admin can reopen it. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Corrections by the reader on the refuter's objections: what-1 says the whitelist mint is free (price 0, set only in the constructor), not paid; whose is operator (0 ETH held, public-mint payments go to the admin's withdraw address), with the refuter's checks added."
  claims: "3a723e3a920c92bdbb36711769b7de0bd47c412ce957a57230366673d043d41d"
related: []
---

## What happens

This test NFT lets whitelisted buyers mint for free, only with a voucher from one signer key set at deployment. If that key's account takes real code, vouchers fail; buyers send the mint and cannot make it vouch. Minting is closed; the admin can reopen it.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x458fb4114dd3224b1ea211ed807bc90c14a0f1c4#code) compares the ECDSA-recovered address with the signer stored by the constructor.
- The [signer](https://etherscan.io/address/0x587c6237c258377e6bda2a4bdeacb16f184da3a1) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

createCollectibleForWhitelist (TheSheep.sol, lines 146-189) is payable and requires verifyAddressSigner (line 152). verifyAddressSigner (lines 288-296) hashes msg.sender, applies the eth-signed prefix, recovers the signature with OpenZeppelin ECDSA.recover and compares it with _signer (storage slot 7). _signer is written only in the constructor (line 117); no other line of the source writes it and there is no proxy. The buyer sends the paying call, so the signer's account would have to vouch inside a buyer's transaction, which the buyer cannot bring about. At block 26,438,999: name() is 'THESHEEP - TEST', totalSupply is 9, _mintPermission (slot 11) is 0 (DENY), so every mint is closed; _admin (slot 6) is an account with no code and nonce 8, which can call allowMintForWhitelist* (onlyAdmin) to reopen the whitelist mint. Mint payments are forwarded to _withdrawAddress at once; the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has no isValidSignature and verifyAddressSigner only recovers (lines 288-296).
- Ruled out: an empty answer counted as a match: OpenZeppelin ECDSA.recover reverts on a zero result, so the mint reverts.
- Ruled out: a setter for the key: _signer appears only at lines 29, 117 and 295 of TheSheep.sol.
- Ruled out: path closed for good: mint is DENY at the block, but the admin account has no code and has sent transactions, so it can reopen it.
- Ruled out: a direct path: the public createCollectible needs no signature but is a different sale (ALLOW_FOR_ALL, other price); whitelist minting has no unsigned path.
- Ruled out: a rated gas issue: ECDSA.recover forwards all gas to the precompile.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
