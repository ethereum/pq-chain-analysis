---
id: niftyerc721token-b5c2a29b-rotate-signer-before-migrating
format: 2
title: Cathodian Box Burn's signer must sign before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks when the signer moves its account to real code; it can sign first, and an approved sender
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  name: NiftyERC721Token
  code: verified
  code_url: https://etherscan.io/address/0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c#code
  proxy_of: '0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c'
  copies: 357
  family: 4c03806f31cf8923d411ba0eeff01cbb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Complete the attestation with the signer before its account takes real code, or replace it with setSigner
  first.
evidence_level: source
checks:
- id: status
  call: '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  fn: signatureStatus()(bool,bool,address,bytes32)
  is:
  - 'false'
  - 'false'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no signer is set and nothing is signed at the block
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  fn: getCollectionStatus()((bool,uint88,address))
  is:
  - 'false'
  - 25
  - '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  says: the collection has 25 tokens and a default owner
  for:
  - evidence-3
  - what
- id: can-set
  call: '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  fn: setSigner(address,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  is: 0x
  says: an approved sender can set a signer at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approved
  call: '0x6e53130ddff21e3bc963ee902005223b9a202106'
  fn: isValidNiftySender(address)(bool)
  args:
  - '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  is: true
  says: the Nifty registry approves that sender as a valid one
  for:
  - evidence-3
  - what
- id: gate
  source: '0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c'
  file: contracts/utils/NiftyPermissions.sol
  lines:
  - 57
  - 63
  has: require(permissionsRegistry.isValidNiftySender(_msgSender()), ERROR_INVALID_MSG_SENDER);
  says: with no admin, only senders the Nifty registry approves pass the check
  for:
  - action
  - evidence-2
  - what
- id: admin
  call: '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no admin is set, so the registry decides who may set a signer
  for:
  - what
- id: sender-code
  code: '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  is: empty
  says: the approved sender is an account with no code
  for:
  - notes
- id: sender-nonce
  nonce: '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  min: 1
  says: the approved sender is a live account that has sent transactions
  for:
  - notes
- id: recover
  source: '0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c'
  file: contracts/utils/Signable.sol
  line: 43
  has: require(ECDSA.recover(ECDSA.toEthSignedMessageHash(expectedSaltedHash), signature_) == expectedSigner, ERROR_UNEXPECTED_DATA_SIGNER);
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c'
  file: contracts/utils/Signable.sol
  line: 41
  has: require(_msgSender() == expectedSigner, ERROR_INVALID_MSG_SENDER);
  says: the caller of sign must be the stored signer itself
  for:
  - action
  - evidence-1
  - what
- id: record
  source: '0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c'
  file: contracts/utils/Signable.sol
  lines:
  - 34
  - 49
  has: signatureStatus.isVerified = true;
  says: sign stores the signature once and marks the contract signed
  for:
  - what
- id: setsigner
  source: '0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c'
  file: contracts/utils/Signable.sol
  lines:
  - 22
  - 31
  has: signatureStatus.signer = signer_;
  says: setSigner overwrites the stored signer and salted hash
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notsigned
  source: '0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c'
  file: contracts/utils/Signable.sol
  line: 27
  has: require(!signatureStatus.isVerified, ERROR_CONTRACT_ALREADY_SIGNED);
  says: setSigner works only until the contract is signed
  for:
  - evidence-2
- id: zero-sender
  call: '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  fn: setSigner(address,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: Invalid msg.sender
  says: any other sender is refused
  for:
  - notes
- id: no-reinit
  call: '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  fn: initializeNiftyEntity(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  reverts_with: Re-initialization not permitted
  says: the registry pointer cannot be changed
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5c2a29b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A NiftyERC721Token clone, verified, holds nothing. Its only ECDSA check is the one-time sign() attestation,
    and the signer is unset at the block, so the card is a dormant notice: setSigner installs one, the registry-approved
    sender 0xe052… (the default owner, no code) can call it, and any other sender reverts. Nothing else in the verified
    source reads the attestation, so the impact is the liveness of a record no other function uses. A signer whose
    account takes real code is refused until replaced. PQ-17, INFORMATIONAL, liveness. project and whose left empty:
    the source names no team and the contract holds nothing. The refuter agreed.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signatureStatus reads no signer and nothing signed, and the verified Signable lines require msg.sender and the recovered address to be that signer, with setSigner open to a registry-approved sender."
  claims: "566dc3a4fe2b0ffba7f94dd5e9f37b815e1211f7be88df8e25d613c2649be781"
related: []
---

## What happens

This NFT collection can record one attestation: a signer it stores must call sign() and sign a salted hash with ECDSA. No signer is set here; a sender the Nifty registry approves can set one. A signer whose account takes real code cannot sign until replaced; an EIP-7702 delegation still works.

## Evidence

- [sign()](https://etherscan.io/address/0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c#code) takes a signature only from the stored signer: the caller and the ECDSA-recovered address must both be that signer.
- [setSigner()](https://etherscan.io/address/0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c#code) replaces the stored signer until the contract is signed, and with no admin set, only a sender the Nifty registry approves may call it.
- [This collection](https://etherscan.io/address/0xb5c2a29b87d1844e9dfb69d648f08f14530ffabc) has 25 tokens and no stored signer, and a sender the Nifty registry approves can set one.

## Reviewer notes

### Mechanism

The address is a minimal clone of NiftyERC721Token (0xc16bea34a4ae71cebe2a6b8ec1d86829fed89d4c). Signable.setSigner (lines 22-32) stores a signer and a salted hash while isVerified is false, gated by _requireOnlyValidSender: admin() is zero, so the caller must pass the Nifty registry's isValidNiftySender (NiftyPermissions lines 57-63). Signable.sign (lines 34-49) requires isSalted, msg.sender equal to the stored signer, keccak256(salt) equal to the stored salted hash, and ECDSA.recover of the eth-signed salted hash equal to the stored signer; it then stores the signature and sets isVerified. At the block signatureStatus() is (false, false, 0x0, 0x0): no signer is set and nothing is signed. An address the registry approves (0xE052113bd7D7700d623414a0a4585BCaE754E9d5, the collection's default owner, no code, nonce 585,934) can call setSigner at the block: eth_call succeeds. No other function in the verified source reads signatureStatus or isVerified.

### Checks

- Header facts: this address alone, at block 26,438,999; 357 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: sign() compares only the ECDSA recovery (Signable.sol line 43), and the source has no other recovery or ERC-1271 call.
- Ruled out: a direct call that skips the signature: sign() requires both the caller and the recovered address to be the stored signer (lines 41 and 43), and no other function sets isVerified.
- Ruled out: a gas amount fixed below the new cost: ECDSA.recover calls the precompile with all gas, and the dossier lists no replay for this code.
- Ruled out: funds at stake: the address holds no ETH at the block (Multicall3 getEthBalance 0), and no other function reads the attestation.
- Ruled out: a path closed for good: no signer is set (signatureStatus all zero), but a registry-approved sender can call setSigner at the block, so the path can be opened again.
- Ruled out: a signature another party already holds and acts on (a voucher, a channel state): the signature is checked in the same call that records it, and no other party relies on it.
- Ruled out: another address's card: this clone has its own name, default owner and 25 tokens; the 356 other copies run the same code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
