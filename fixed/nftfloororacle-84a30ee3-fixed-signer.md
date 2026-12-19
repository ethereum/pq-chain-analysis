---
id: nftfloororacle-84a30ee3-fixed-signer
format: 2
title: Dormant NFT floor oracle's fixed message signer cannot move to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed price messages stop if the fixed signer's account takes real code; only a new deployment changes
  the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  name: NFTFloorOracle
  project: paraspace
  code: verified
  code_url: https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new oracle with a new signer before the current signer's account takes real code, if this dormant
  oracle is to resume.
evidence_level: source
checks:
- id: fixed
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/misc/NFTFloorOracle.sol
  line: 54
  has: address private immutable messageIdSigner;
  says: the signer is an immutable value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/misc/NFTFloorOracle.sol
  line: 86
  has: messageIdSigner = _messageIdSigner;
  says: the signer is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/misc/NFTFloorOracle.sol
  lines:
  - 109
  - 117
  has: messageIdSigner,
  says: validateMessageIdSignature checks the signature against messageIdSigner
  for:
  - evidence-1
  - what
- id: gate
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/misc/NFTFloorOracle.sol
  lines:
  - 137
  - 140
  has: validateMessageIdSignature(message.messageId, message.signature)
  says: a CCIP price message is accepted only with a valid message signature
  for:
  - evidence-1
  - justification
  - what
- id: vrs
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/misc/NFTFloorOracle.sol
  lines:
  - 36
  - 40
  has: struct MessageIdSignature {
  says: the message signature carries only v, r and s
  for:
  - what
- id: erc1271
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/dependencies/looksrare/contracts/libraries/SignatureChecker.sol
  lines:
  - 62
  - 66
  has: isValidSignature(digest, abi.encodePacked(r, s, v))
  says: a signer with code is asked through ERC-1271 with r, s, v packed
  for:
  - evidence-2
  - justification
  - what
- id: stub
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  data: '0x808a61470000000000000000000000000000000000000000000000000000000000000336000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  override:
    '0x9d80f33ecdab2515c3abcdd11e1dc3c7f7681ee7':
      code: '0x3660c4147f1626ba7e000000000000000000000000000000000000000000000000000000000260005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a stub at 0x9d80 accepting only 0xc4 bytes of calldata makes it true: that is the signer, and ERC-1271
    gets 65 bytes'
  for:
  - evidence-2
  - justification
  - what
- id: stub-longer
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  data: '0x808a61470000000000000000000000000000000000000000000000000000000000000336000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  override:
    '0x9d80f33ecdab2515c3abcdd11e1dc3c7f7681ee7':
      code: '0x3660c5147f1626ba7e000000000000000000000000000000000000000000000000000000000260005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same stub wanting 0xc5 bytes of calldata is refused: the ERC-1271 call is not longer'
  for:
  - what
- id: signer-code
  code: '0x9d80f33ecdab2515c3abcdd11e1dc3c7f7681ee7'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: lastid
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: receivedMessageId()(uint256)
  is: 822
  says: the last accepted message id
  for:
  - what
- id: emergency
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/misc/NFTFloorOracle.sol
  lines:
  - 157
  - 160
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setEmergencyPrice sets prices for an admin role holder without a signature
  for:
  - action
- id: team
  source: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  file: contracts/misc/NFTFloorOracle.sol
  line: 91
  has: ParaSpace
  says: the EIP-712 domain name is ParaSpace
  for:
  - project
- id: admin-role
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x19293fbec52f94165f903708a74513dd6dfedd0a'
  is: true
  says: the Safe 0x1929 holds DEFAULT_ADMIN_ROLE
  for:
  - action
- id: old-admin
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf2b18c20ed5e5a6abb15377d619c1879639339ad'
  is: false
  says: the deployer 0xf2b1 no longer holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: role-admin
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is administered by itself
  for:
  - notes
- id: admin-code
  code: '0x19293fbec52f94165f903708a74513dd6dfedd0a'
  is: contract
  says: the admin role holder is a contract
  for:
  - notes
- id: admin-safe
  call: '0x19293fbec52f94165f903708a74513dd6dfedd0a'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin is a Safe needing 3 owner signatures
  for:
  - action
- id: admin-version
  call: '0x19293fbec52f94165f903708a74513dd6dfedd0a'
  fn: VERSION()(string)
  is: 1.3.0
  says: the admin Safe runs version 1.3.0
  for:
  - notes
- id: admin-nonce
  nonce: '0x19293fbec52f94165f903708a74513dd6dfedd0a'
  is: 1
  says: the admin Safe account's nonce at the block
  for:
  - notes
- id: admin-used
  call: '0x19293fbec52f94165f903708a74513dd6dfedd0a'
  fn: nonce()(uint256)
  is: 297
  says: the admin Safe has executed transactions
  for:
  - notes
- id: msg-before
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: receivedMessageId()(uint256)
  at: 23311001
  is: 821
  says: the message id before the last delivery
  for:
  - what
- id: msg-at
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: receivedMessageId()(uint256)
  at: 23311002
  is: 822
  says: message 822, the last accepted, arrived in block 23,311,002 (2025-09-07)
  for:
  - what
- id: bayc-ts
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: assetPriceMap(address)(uint128,uint128)
  args:
  - '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d'
  is:
  - 12764833333397968366
  - 1757245299
  says: the BAYC price was last updated at 1757245299 (2025-09-07)
  for:
  - what
- id: bayc-expired
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: getPrice(address)(uint256)
  args:
  - '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d'
  reverts_with: 'NFTOracle: asset price expired'
  says: the BAYC price read reverts as expired
  for:
  - what
- id: mayc-expired
  call: '0x84a30ee3a5801479f58a61106a811eb85b1153d9'
  fn: getPrice(address)(uint256)
  args:
  - '0x60e4d786628fea6478f785a6d7e704777c86a7c6'
  reverts_with: 'NFTOracle: asset price expired'
  says: the MAYC price read reverts as expired
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-84a30ee3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17 (fixed-signer): the NFT floor oracle takes CCIP price messages only with
    an ECDSA signature from a signer fixed at deployment; ERC-1271 gets only the 65-byte signature; no setter or
    upgrade replaces it. Dormant: no message since block 23311002 (2025-09-07), prices expired. The admin Safe (3
    of 4) can set emergency prices. Author resolved the admin question and applied the refuter''s dormancy objection;
    refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed signer (immutable, line 54/86) is asked via ERC-1271 with only (v, r, s): stub checks show 0xc4 bytes; per #1030 the path is lost, PQ-17; dormancy read at block"
  claims: "3ddf8b2499d1938258967d6f7d155898ce45d5d7b83345c612a9817a2ae01bcc"
related: []
---

## What happens

This oracle takes NFT floor prices over Chainlink CCIP only with a signature from one key fixed at deploy. It is dormant: no message since 2025-09-07, so price reads revert as expired; it restarts if the sender sends again. A signer with real code is asked via ERC-1271 with only a 65-byte signature.

## Evidence

- [validateMessageIdSignature](https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code) checks each price message against the immutable messageIdSigner, set only in the constructor.
- [SignatureChecker.verify](https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code) asks a signer with code isValidSignature with abi.encodePacked(r, s, v): 65 bytes.

## Reviewer notes

### Mechanism

_ccipReceive (NFTFloorOracle.sol 121-151) checks the CCIP source chain and sender, requires a messageId above receivedMessageId (821 at block 23,311,001, 822 at 23,311,002 and at the block, so nothing accepted since 2025-09-07) and requires validateMessageIdSignature (105-118), which calls SignatureChecker.verify with the immutable messageIdSigner (line 54, assigned only in the constructor, line 86). verify (SignatureChecker.sol 51-68) asks a signer with code isValidSignature(digest, abi.encodePacked(r, s, v)), else ecrecovers. Stub calls with a state override at 0x9d80f33e... (true for 0xc4 bytes of calldata, false for 0xc5) show it is the signer and ERC-1271 gets 65 bytes. The signer has no code. No proxy, no upgrade, no signer setter. setEmergencyPrice (157-166) lets DEFAULT_ADMIN_ROLE set prices without a signature; that role is its own admin and the only role. hasRole gives it to 0x19293fbe..., a Safe 1.3.0 with threshold 3 and Safe nonce 297, and not to the deployer 0xf2b18c20..., which granted it and renounced its own (explorer logs, as leads). getPrice reverts "asset price expired" for BAYC and MAYC (updated 1757245299).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that takes a longer signature: the checker passes only abi.encodePacked(r, s, v) (SignatureChecker.sol line 64) and the message struct holds only v, r, s; the stub calls show 0xc4 bytes of calldata.
- Ruled out: a setter for the signer: messageIdSigner is immutable (line 54), assigned only in the constructor (line 86), and the contract is not upgradeable.
- Ruled out: a break under EIP-8151 alone: the checker never hands a signer with code to ecrecover, and the signer has no code today, so nothing fails with nobody moving.
- Ruled out: an EIP-7702 delegation: Address.isContract sees the 23-byte delegation as code, so this checker would ask the delegate through ERC-1271 already today; that is not an effect of EIP-8151, and the card does not claim a delegation keeps working.
- Ruled out: an admin that can replace the signer: the Safe holding DEFAULT_ADMIN_ROLE can call setEmergencyPrice but no function changes messageIdSigner; the deployer no longer holds the role.
- Ruled out: a sender-gas-limits break: the oracle fixes no gas amount; the CCIP execution gas limit is set per message by the sender on the source chain. No delivery to this address has a replay record, and none has arrived since 2025-09-07, so no real transaction shows a limit too tight under EIP-8151; whoever sends again sets that limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
