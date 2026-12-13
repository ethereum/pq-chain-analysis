---
id: niftyerc721token-b57cde6a-rotate-signer-before-migrating
format: 2
title: Cosmic Creep's signer must sign before moving its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored signer moves its account to real code; it can sign first, or be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb57cde6af4d777f5f111ecd9953f44fe64a3cd7c'
  name: NiftyERC721Token
  label: 'deployed by Nifty Gateway: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xee2c03ced8b6755e8d76ab144677f5f350203cab#code
  proxy_of: '0xee2c03ced8b6755e8d76ab144677f5f350203cab'
  copies: 5098
  family: be579c176805d47978fb09855d453387
  upgradeable: 'no'
  admin: '0x2ce48f39c5440bf2216ecd04663c563cae49ccac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Complete sign() with the stored signer key, or set a new signer with setSigner, before that account moves
  to real code.
evidence_level: source
checks:
- id: signfn
  source: '0xee2c03ced8b6755e8d76ab144677f5f350203cab'
  file: contracts/utils/Signable.sol
  lines:
  - 34
  - 46
  has: signatureStatus.isVerified = true;
  says: sign() verifies the signature once and then marks the contract signed
  for:
  - action
  - what
- id: recover
  source: '0xee2c03ced8b6755e8d76ab144677f5f350203cab'
  file: contracts/utils/Signable.sol
  line: 43
  has: require(ECDSA.recover(ECDSA.toEthSignedMessageHash(expectedSaltedHash), signature_) == expectedSigner, ERROR_UNEXPECTED_DATA_SIGNER);
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xee2c03ced8b6755e8d76ab144677f5f350203cab'
  file: contracts/utils/Signable.sol
  line: 41
  has: require(_msgSender() == expectedSigner, ERROR_INVALID_MSG_SENDER);
  says: the caller of sign() must be the stored signer
  for:
  - evidence-1
- id: notsigned
  source: '0xee2c03ced8b6755e8d76ab144677f5f350203cab'
  file: contracts/utils/Signable.sol
  line: 27
  has: require(!signatureStatus.isVerified, ERROR_CONTRACT_ALREADY_SIGNED);
  says: setSigner works only while the contract is not signed
  for:
  - evidence-2
- id: setsigner
  source: '0xee2c03ced8b6755e8d76ab144677f5f350203cab'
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
- id: perm
  source: '0xee2c03ced8b6755e8d76ab144677f5f350203cab'
  file: contracts/utils/NiftyPermissions.sol
  lines:
  - 58
  - 63
  has: require(permissionsRegistry.isValidNiftySender(_msgSender()), ERROR_INVALID_MSG_SENDER);
  says: with no admin set, only senders the Nifty registry approves pass the permission check
  for:
  - evidence-2
- id: admin0
  call: '0xb57cde6af4d777f5f111ecd9953f44fe64a3cd7c'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no admin is set, so the registry decides who may call setSigner
  for:
  - evidence-2
- id: status
  call: '0xb57cde6af4d777f5f111ecd9953f44fe64a3cd7c'
  fn: signatureStatus()(bool,bool,address,bytes32)
  is:
  - 'true'
  - 'false'
  - '0x2CE48F39C5440BF2216ecd04663C563caE49CcAc'
  - '0x2949428a56b58415926a72b4fb1f74cd647c3ad6bb409b13abd86dc70a20d8d4'
  says: the contract is salted, not yet signed, and its stored signer is 0x2ce48f39
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x2ce48f39c5440bf2216ecd04663c563cae49ccac'
  is: empty
  says: the stored signer has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x2ce48f39c5440bf2216ecd04663c563cae49ccac'
  is: 1569
  says: the stored signer is a live account that has sent 1,569 transactions
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb57cde6af4d777f5f111ecd9953f44fe64a3cd7c'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b57cde6a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xb57cde6a is a Nifty Gateway NiftyERC721Token clone (Cosmic Creep): a one-time attestation,
    salted but not signed at the block, completes only with an ECDSA signature from the stored signer 0x2ce48f39
    (no code), with no ERC-1271 path. With no admin set, a sender the Nifty registry approves replaces the signer
    with setSigner. Nothing reads the flag and it holds no ETH. PQ-17, INFORMATIONAL (re-rated from LOW), candidate.
    Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All claims settled: Signable.sol lines 41/43 gate sign() on the stored signer, and the node shows it salted, unverified, with a codeless live signer, so PQ-17 applies."
  claims: "8ec647609042689bc8a25360a904b74a8f19b4380253bb3b5bbb6905b9ce1ed2"
related: []
---

## What happens

This NFT collection records a one-time attestation: its stored signer calls sign() with an ECDSA signature of a salted hash. At this block it is salted but not yet signed. If the signer's account takes real code, sign() fails; an EIP-7702 delegation keeps working.

## Evidence

- [sign()](https://etherscan.io/address/0xee2c03ced8b6755e8d76ab144677f5f350203cab#code) requires the caller to be the stored signer and the ECDSA-recovered address to equal it.
- [setSigner()](https://etherscan.io/address/0xee2c03ced8b6755e8d76ab144677f5f350203cab#code) replaces the signer until the contract is signed; only a permitted Nifty sender can call it.

## Reviewer notes

### Mechanism

The address is a minimal clone of NiftyERC721Token (0xee2c…). Signable.sign (lines 34-49) requires isVerified false and isSalted true, msg.sender equal to the stored signer, keccak(salt) equal to the stored salted hash, and ECDSA.recover of the eth-signed salted hash equal to the stored signer; it then stores the signature and sets isVerified. setSigner (lines 22-32) overwrites signer and salted hash while isVerified is false, gated by _requireOnlyValidSender: with admin() zero, the caller must be approved by the Nifty registry (NiftyPermissions lines 58-63). At the block signatureStatus() is (salted, not verified, signer 0x2ce48f39…, an account with no code and nonce 1,569); admin() is zero. isVerified is read nowhere else, so nothing else in the contract depends on the attestation.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,098 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: sign() has none (Signable.sol line 43 uses ECDSA.recover only).
- Ruled out: a path closed for good: isVerified is false at the block, so sign() and setSigner() are both open.
- Ruled out: a direct call without signature: sign() requires both the caller and the recovered address to be the signer (lines 41, 43).
- Ruled out: breaks with nobody migrating: ECDSA.recover forwards all gas through the ecrecover precompile; no fixed gas amount; the dossier lists no replay.
- Ruled out: funds at stake: the address holds no ETH (getEthBalance 0); the attestation gates no other function.

### Questions

- Which addresses does the Nifty registry approve as senders (isValidNiftySender) at the block, and is any of them live to call setSigner? That needs its logs; the signer itself is a live account (nonce 1,569).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
