---
id: fewoworldpaint-06911466-rotate-signer-before-migrating
format: 2
title: 'FewoWorldPaint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No signer is set. If one is set, a signer with real code cannot sign; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06911466341299d79e9e1368a016c73d009691cc'
  name: FewoWorldPaint
  code: verified
  code_url: https://etherscan.io/address/0x06911466341299d79e9e1368a016c73d009691cc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 179
impact: liveness
action: Set or replace the signer with setSigner so that it has no real code when it calls sign.
evidence_level: source
checks:
- id: recover
  source: '0x06911466341299d79e9e1368a016c73d009691cc'
  file: '@niftygateway/nifty-contracts/contracts/utils/Signable.sol'
  line: 43
  has: require(ECDSA.recover(ECDSA.toEthSignedMessageHash(expectedSaltedHash), signature_) == expectedSigner
  says: sign recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x06911466341299d79e9e1368a016c73d009691cc'
  file: '@niftygateway/nifty-contracts/contracts/utils/Signable.sol'
  line: 41
  has: require(_msgSender() == expectedSigner
  says: the stored signer must also send the sign call
  for:
  - evidence-1
  - what
- id: once
  source: '0x06911466341299d79e9e1368a016c73d009691cc'
  file: '@niftygateway/nifty-contracts/contracts/utils/Signable.sol'
  lines:
  - 45
  - 46
  has: signatureStatus.isVerified = true;
  says: sign stores the signature and marks the contract signed
  for:
  - what
- id: setter
  source: '0x06911466341299d79e9e1368a016c73d009691cc'
  file: '@niftygateway/nifty-contracts/contracts/utils/Signable.sol'
  lines:
  - 22
  - 32
  has: require(!signatureStatus.isVerified, ERROR_CONTRACT_ALREADY_SIGNED);
  says: setSigner, gated by _requireOnlyValidSender, writes a new signer while the contract is unsigned
  for:
  - action
  - evidence-2
  - justification
  - what
- id: perm
  source: '0x06911466341299d79e9e1368a016c73d009691cc'
  file: '@niftygateway/nifty-contracts/contracts/utils/NiftyPermissions.sol'
  lines:
  - 57
  - 64
  has: require(permissionsRegistry.isValidNiftySender(_msgSender()), ERROR_INVALID_MSG_SENDER);
  says: with admin zero, a sender the Nifty registry accepts may call the gated functions
  for:
  - action
  - what
- id: admin
  call: '0x06911466341299d79e9e1368a016c73d009691cc'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: admin is zero, so the Nifty registry decides who may call setSigner
  for:
  - action
  - what
- id: registry
  storage: '0x06911466341299d79e9e1368a016c73d009691cc'
  slot: 13
  is: '0x0000000000000000000000006e53130ddff21e3bc963ee902005223b9a202106'
  says: the permissions registry is 0x6e53130ddff21e3bc963ee902005223b9a202106
  for:
  - action
  - what
- id: nifty-key
  call: '0x6e53130ddff21e3bc963ee902005223b9a202106'
  fn: isValidNiftySender(address)(bool)
  args:
  - '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  is: 'true'
  says: the default owner is a valid Nifty sender, so it can call setSigner
  for:
  - action
  - what
- id: nifty-key-code
  code: '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  is: empty
  says: that Nifty key has no code
  for:
  - notes
- id: nifty-key-nonce
  nonce: '0xe052113bd7d7700d623414a0a4585bcae754e9d5'
  min: 585934
  says: 'that Nifty key has sent transactions: it is live'
  for:
  - what
- id: status
  call: '0x06911466341299d79e9e1368a016c73d009691cc'
  fn: signatureStatus()(bool,bool,address,bytes32)
  is:
  - 'false'
  - 'false'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: not salted, not signed, and no signer set at the block
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x06911466341299d79e9e1368a016c73d009691cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x06911466341299d79e9e1368a016c73d009691cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06911466, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FewoWorldPaint (verified): sign accepts only the stored signer''s plain ecrecover, no ERC-1271.
    No signer is set at the block, but the live default owner 0xe052…e9d5 can call setSigner through the Nifty registry,
    so the path is dormant, not closed. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sign requires msg.sender and ECDSA.recover to equal the stored signer (Signable.sol:41-43); setSigner via live Nifty key (registry true, no code) reopens; status all zero"
  claims: "714815c9222a140ccd2f23a4479bed05d08bc60355b590e41b905caa634154b5"
related: []
---

## What happens

FewoWorldPaint lets one stored signer sign the contract once: sign checks its ECDSA signature and records it. No signer is set, so this path is dormant; a key its registry accepts can set one with setSigner. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- [sign](https://etherscan.io/address/0x06911466341299d79e9e1368a016c73d009691cc#code) recovers the signature with ECDSA and accepts only the stored signer, which must also send the call.
- [setSigner](https://etherscan.io/address/0x06911466341299d79e9e1368a016c73d009691cc#code) sets the signer until the contract is signed; no signer is set at the block.

## Reviewer notes

### Mechanism

sign (Signable.sol, lines 34-49) requires that the contract is not yet signed and is salted, that the caller is the stored signer (line 41), that the salt hashes to the stored salted hash (line 42), and that ECDSA.recover of the signed salted hash equals the stored signer (line 43). It then stores the signature and sets isVerified (line 46); nothing else in the code reads isVerified, so the signature is a record and gates no funds. setSigner (lines 22-32) writes signer and salted hash while the contract is unsigned; it calls _requireOnlyValidSender (NiftyPermissions.sol, lines 57-64), which, with admin zero, asks the Nifty registry 0x6e53130ddff21e3bc963ee902005223b9a202106 (slot 13) isValidNiftySender. At the block signatureStatus is all zero (not salted, not signed, signer zero) and admin is zero. The default owner 0xe052113bd7d7700d623414a0a4585bcae754e9d5 is a valid Nifty sender, has no code and has sent 585,934 transactions, so a live key can set a signer. Under EIP-8151 the recovery returns no address for a signer with real code, so its sign call reverts; setSigner can install another signer first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code, and sign has no code-size branch (lines 34-49).
- Ruled out: path closed for good: the contract is not signed and a live Nifty key (the default owner, valid in the registry) can call setSigner, so the dormant path can be opened.
- Ruled out: funds at stake: the address holds nothing and isVerified is read only inside Signable; the signature gates no transfer or mint.
- Ruled out: unused implementation: the address is not a proxy and has its own state (7,303 tokens created, 179 calls in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
