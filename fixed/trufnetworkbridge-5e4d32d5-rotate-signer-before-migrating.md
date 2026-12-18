---
id: trufnetworkbridge-5e4d32d5-rotate-signer-before-migrating
format: 2
title: TRUF bridge needs a new signer before its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  name: TrufNetworkBridge
  project: truf-network
  code: verified
  code_url: https://etherscan.io/address/0xc6e82d96d2b0204e6467b67752817939ec6162e9#code
  proxy_of: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  copies: 1
  upgradeable: 'yes'
  admin: '0xae9946fb686bb2e8c448066a8339d0d204e868a3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 92
  has: address signer = messageHash.recover(s.v, s.r, s.s);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 94
  has: if (!$._isSigner[signer]) revert InvalidSignatures();
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 85
  has: if (signatures.length != _requiredSigners) revert InvalidSignatures();
  says: a withdrawal carries exactly the required number of signatures
  for:
  - what
- id: payout
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 109
  has: $._bridgedToken.safeTransfer(recipient, amount);
  says: a signed withdrawal transfers the bridged token
  for:
  - what
- id: deposit
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 67
  has: safeTransferFrom(msg.sender, address(this), amount);
  says: users deposit the tokens the bridge holds
  for:
  - whose
- id: setter
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  lines:
  - 135
  - 138
  has: function setSigner(address signer, bool isSigner) external onlyOwner
  says: the owner adds or removes a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 18
  has: contract TrufNetworkBridge is
  says: the verified contract names TRUF Network
  for:
  - project
- id: required
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: getRequiredSigners()(uint256)
  is: '1'
  says: one signature is required per withdrawal
  for:
  - what
- id: owner
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: owner()(address)
  is: '0xae9946fb686bb2e8c448066a8339d0d204e868a3'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xae9946fb686bb2e8c448066a8339d0d204e868a3'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 owner approvals
  for:
  - what
- id: owners
  call: '0xae9946fb686bb2e8c448066a8339d0d204e868a3'
  fn: getOwners()(address[])
  is:
  - '0xcdcc880f5e15ad9be0bcce9ac4d2a3163fef1beb'
  - '0x1e03594ed4f55411eb5b7d87b79d157ab878b1f9'
  - '0xd09595413a85584fd2c8310d8bbfbf7804540c6a'
  - '0x277fabcfd2f5f229e925b6a1c5b970172ed43749'
  says: the Safe has four owners
  for:
  - what
- id: token
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: getBridgedToken()(address)
  is: '0x243c9be13faba09f945ccc565547293337da0ad7'
  says: the bridged token is TRUF
  for:
  - notes
- id: held
  call: '0x243c9be13faba09f945ccc565547293337da0ad7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  is: '1646703249709667531768482'
  says: the bridge holds about 1.65 million TRUF
  for:
  - whose
- id: signer
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: getSignerStatus(address)(bool)
  args:
  - '0xe89eb212c4dbce9576dec2cf079d7e4580a60a91'
  is: 'true'
  says: 0xe89eb212 is a signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0xe89eb212c4dbce9576dec2cf079d7e4580a60a91'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: settx
  tx: '0x429b69dc5bf46689f9bccf517e93dc3790f0ab7665875ac19274def86532ebed'
  to: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  ok: true
  says: the transaction that added the signer
  for:
  - evidence-2
- id: setlog
  logs: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  topic: '0xfc4acb499491cd850a8a21ab98c7f128850c0f0e5f1a875a62b7fa055c2ecf19'
  from: 24877753
  to: 24879752
  count: 1
  has: e89eb212c4dbce9576dec2cf079d7e4580a60a91
  says: SignerSet for 0xe89eb212 at block 24,877,754
  for:
  - evidence-2
- id: signernonce
  nonce: '0xe89eb212c4dbce9576dec2cf079d7e4580a60a91'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5e4d32d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). The TrufNetworkBridge proxy needs one ECDSA signature
    from a stored signer per withdrawal, with no ERC-1271 path, and the owner can replace signers with setSigner;
    the signed root names no signer, so a new signer can re-sign pending withdrawals (delayed, not lost: not PQ-15).
    Signers were read only from the first 6,000 blocks after deployment. It holds about 1.65M TRUF, unpriced. Project
    truf-network rests on the verified contract name. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers each signature with ECDSA and requires a stored signer (TrufNetworkBridge.sol:92-94); owner Safe can replace signers via setSigner (lines 135-141); all node checks hold"
  claims: "13e48e3f04bb9cf28f1cb578288aa67f8af3280b5e506b2e36a996ca6f2b2d1b"
related: []
---

## What happens

This bridge pays out TRUF only when each withdrawal carries ECDSA signatures from stored signers; one is required. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its owner, a 2-of-4 Safe, can add or remove signers.

## Evidence

- The [verified code](https://etherscan.io/address/0xc6e82d96d2b0204e6467b67752817939ec6162e9#code) recovers each withdrawal signature with ECDSA and requires it to be a stored signer.
- The [owner](https://etherscan.io/address/0xae9946fb686bb2e8c448066a8339d0d204e868a3) replaces signers with setSigner; the [signer set in April 2026](https://etherscan.io/tx/0x429b69dc5bf46689f9bccf517e93dc3790f0ab7665875ac19274def86532ebed) is still one.

## Reviewer notes

### Mechanism

withdraw (TrufNetworkBridge.sol, lines 73-112) requires exactly getRequiredSigners() signatures (1 at the block), recovers each with ECDSA over the eth-signed hash of (root, kwilBlockHash), requires each recovered address to be in the _isSigner mapping and in ascending order, then checks a Merkle proof of the withdrawal leaf and transfers the bridged token (TRUF, 0x243c9be1). setSigner (lines 135-141, onlyOwner) adds or removes a signer; setRequiredSigners changes the count; _authorizeUpgrade is onlyOwner. The owner at the block is a Safe 1.4.1 with threshold 2 of 4 owners. Signer 0xe89eb212 was added by tx 0x429b69dc at block 24,877,754 (SignerSet log) and getSignerStatus still returns true; it has no code and has sent no transaction (a signing key). If that key's account takes real code, ecrecover returns nothing for it under EIP-8151 and withdrawals stop until the owner adds another signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: withdraw has none (lines 85-98).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: the implementation 0xc6e82d96 itself: it disables initializers in its constructor (line 44); this card is about the proxy in use, which holds its own owner, signer and TRUF.
- Ruled out: other signers: only the first 6,000 blocks after deployment were read for SignerSet logs; other signers may exist, which would only keep withdrawals open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
