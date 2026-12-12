---
id: niftyerc721token-022440f5-rotate-signer-before-migrating
format: 2
title: A signer whose account has real code cannot sign this NFT collection
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no signer is set, but a live key can set one, and that signer cannot sign once its account
  takes real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x022440f5a64472014a7d0bbd7601eb9798277cd1'
  name: NiftyERC721Token
  project: nifty-gateway
  code: verified
  code_url: https://etherscan.io/address/0x81780c4233bb60b24ea7e35259a9f6ad111f8a66#code
  proxy_of: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  copies: 28
  family: d464e69039af9c22e528ba3ac5a020fc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: When setting a signer with setSigner, pick an account without real code and have it sign before that account
  takes real code.
evidence_level: source
checks:
- id: sender
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/Signable.sol
  line: 41
  has: require(_msgSender() == expectedSigner, ERROR_INVALID_MSG_SENDER);
  says: sign accepts a call only from the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/Signable.sol
  line: 43
  has: require(ECDSA.recover(ECDSA.toEthSignedMessageHash(expectedSaltedHash), signature_) == expectedSigner, ERROR_UNEXPECTED_DATA_SIGNER);
  says: sign also requires an ECDSA signature over the stored hash that recovers to the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/libraries/ECDSA.sol
  lines:
  - 173
  - 176
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the library recovers with the ecrecover precompile and treats an empty answer as an invalid signature
  for:
  - what
- id: once
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/Signable.sol
  lines:
  - 35
  - 36
  has: require(!signatureStatus.isVerified, ERROR_CONTRACT_ALREADY_SIGNED); require(signatureStatus.isSalted, ERROR_CONTRACT_NOT_SALTED);
  says: guard, sign runs only while the contract is unsigned and after setSigner has stored a signer and hash
  for:
  - what
- id: setter
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/Signable.sol
  lines:
  - 22
  - 23
  has: function setSigner(address signer_, bytes32 saltedHash_) external { _requireOnlyValidSender();
  says: setSigner starts with the permission check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-open
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/Signable.sol
  line: 27
  has: require(!signatureStatus.isVerified, ERROR_CONTRACT_ALREADY_SIGNED);
  says: setSigner works only while the contract is unsigned
  for:
  - evidence-2
- id: setter-writes
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/Signable.sol
  lines:
  - 29
  - 31
  has: signatureStatus.signer = signer_; signatureStatus.saltedHash = saltedHash_; signatureStatus.isSalted = true;
  says: setSigner stores the new signer and the hash it signs
  for:
  - action
  - evidence-2
  - what
- id: gate
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/NiftyPermissions.sol
  lines:
  - 57
  - 64
  has: if(currentAdmin == address(0)) { require(permissionsRegistry.isValidNiftySender(_msgSender()), ERROR_INVALID_MSG_SENDER);
    } else { require(_msgSender() == currentAdmin, ERROR_INVALID_MSG_SENDER); }
  says: the permission check accepts the admin, or with no admin a sender the registry accepts
  for:
  - evidence-2
  - justification
  - what
- id: team
  source: '0x81780c4233bb60b24ea7e35259a9f6ad111f8a66'
  file: contracts/utils/NiftyPermissions.sol
  line: 18
  has: If address(0), use enable Nifty Gateway permissions
  says: the source says that with no admin set the contract uses Nifty Gateway's permissions
  for:
  - project
- id: reg-valid
  source: '0x6e53130ddff21e3bc963ee902005223b9a202106'
  file: NiftyRegistry.sol
  lines:
  - 58
  - 60
  has: function addNiftyKey(address new_sending_key) external onlyOwner { validNiftyKeys[new_sending_key] = true;
  says: the registry's owners add the senders it accepts with addNiftyKey
  for:
  - what
- id: status
  call: '0x022440f5a64472014a7d0bbd7601eb9798277cd1'
  fn: signatureStatus()(bool,bool,address,bytes32)
  is:
  - false
  - false
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: guard, not salted, not signed, no signer and no hash stored at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin
  call: '0x022440f5a64472014a7d0bbd7601eb9798277cd1'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no admin at the block, so the registry decides who may call setSigner
  for:
  - evidence-3
  - justification
  - project
  - what
- id: registry
  storage: '0x022440f5a64472014a7d0bbd7601eb9798277cd1'
  slot: 13
  is: '0x0000000000000000000000006e53130ddff21e3bc963ee902005223b9a202106'
  says: the permissions registry in storage slot 13 is 0x6e53130ddff21e3bc963ee902005223b9a202106
  for:
  - justification
  - what
- id: supply
  call: '0x022440f5a64472014a7d0bbd7601eb9798277cd1'
  fn: getCollectionStatus()(bool,uint88,address)
  is:
  - false
  - 50
  - '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  says: the collection is not finalized, has 50 tokens created, and has a default owner
  for:
  - evidence-3
  - what
- id: reg-key
  call: '0x6e53130ddff21e3bc963ee902005223b9a202106'
  fn: isValidNiftySender(address)(bool)
  args:
  - '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  is: true
  says: the registry accepts the collection's default owner as a sender at the block
  for:
  - justification
  - what
- id: key-code
  code: '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  is: empty
  says: the accepted sender has no code at the block, so it is a key
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-022440f5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Nifty Gateway NFT collection whose signed status needs an ECDSA signature from a stored signer.
    Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. At the block no signer and no admin are set;
    a sender the registry accepts (the collection''s default owner, a key with no code) can set one, so the path
    is dormant and can reopen. Fix: pick a signer without real code. The refuter agreed after one ETH-balance read;
    no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sign needs the stored signer's ECDSA signature (sender, recover); no signer or admin set, and an accepted codeless key can set one (reg-key, key-code)"
  claims: "61ecbbf2c3220fdc237da011157c704c3c7ec15fd0327c0d8b0f26d4a180bb84"
related: []
---

## What happens

This NFT collection, with 50 tokens created, can be signed once by a stored signer that calls sign with its ECDSA signature. No signer is set. A signer whose account has real code cannot sign; an EIP-7702 delegation still can. With no admin, a live key the Nifty Gateway registry accepts can set one.

## Evidence

- [sign](https://etherscan.io/address/0x81780c4233bb60b24ea7e35259a9f6ad111f8a66#code) accepts only the stored signer as caller and requires an ECDSA signature that recovers to that same address.
- [setSigner](https://etherscan.io/address/0x81780c4233bb60b24ea7e35259a9f6ad111f8a66#code) stores a new signer while the contract is unsigned; the admin, or with none a sender the registry accepts, calls it.
- [This collection](https://etherscan.io/address/0x022440f5a64472014a7d0bbd7601eb9798277cd1) has 50 tokens created, is unsigned, and has no signer and no admin set.

## Reviewer notes

### Mechanism

sign (Signable.sol, lines 34-49) requires that the contract is not yet signed, that setSigner has run (isSalted), that the caller is the stored signer, that the salt hashes to the stored hash, and that ECDSA.recover over the stored hash returns the stored signer (ECDSA.sol, line 173, calls ecrecover; an empty answer reverts). It then stores the signature and sets isVerified. No other line of the source reads signatureStatus: signing moves nothing and gates nothing else. setSigner (lines 22-32) stores a new signer and hash while isVerified is false, behind _requireOnlyValidSender (NiftyPermissions.sol, lines 57-64): the admin, or with admin zero a sender that the registry in storage slot 13 accepts. No function clears isVerified. The address is a clone with a fixed target; its state is read through it. At the block: isSalted and isVerified are false, the signer and hash are zero, admin is zero, slot 13 holds the registry 0x6e53130ddff21e3bc963ee902005223b9a202106, and getCollectionStatus shows 50 tokens created, not finalized. The registry (NiftyRegistry) answers isValidNiftySender from a mapping that only its owners change, through addNiftyKey and removeNiftyKey. The registry accepts 0xe052113bd7d7700d623414a0a4585bcae754e9d5, this collection's default owner, which has no code at the block (a key, presumed live). So the signed path is dormant: that key can call setSigner and open it again.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: sign has none (Signable.sol, lines 34-49; ECDSA.sol, lines 150-179).
- Ruled out: a direct call without a signature: sign requires the caller check (line 41) and the recovery (line 43) together, and no other function writes isVerified.
- Ruled out: a stored signer that would lose its signature today: none is set at the block (signatureStatus reads false, false, zero, zero).
- Ruled out: a rated issue: the signature is checked in the call that uses it; the scan shows no constant gas, no replay and no recovery here.
- Ruled out: funds at stake on the signed path: sign stores the signature and a flag (lines 45-48) and moves no token or ETH.
- Ruled out: the other 27 addresses that run this code: their state is their own; this card reads this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
