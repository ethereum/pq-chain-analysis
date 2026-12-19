---
id: uxuysmartlogic-df75f756-signed-shortcut-lost
format: 2
title: UXUY wallet owners whose accounts take real code lose signed batches
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed, signed path is lost, and only if the owner moves its account to real code; the
  direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf75f7562aa976f96c76bec3942426a247df53d0'
  name: UxuySmartLogic
  code: verified
  code_url: https://etherscan.io/address/0x68f2a9688bcfa153939d15e593ac675b466a8146#code
  proxy_of: '0x68f2a9688bcfa153939d15e593ac675b466a8146'
  copies: 624
  family: 66614fc2b1f462d24ec2dfe6790e973b
  upgradeable: 'yes'
  admin: '0x0e9a6c40a53855fb25f85b83ba7102170707b83c'
value:
  usd: 267
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell wallet owners that signed batches stop once their account takes real code; the direct executeBatch
  call keeps working.
evidence_level: source
checks:
- id: entry-recover
  source: '0x68f2a9688bcfa153939d15e593ac675b466a8146'
  file: contracts/UxuySmartLogic.sol
  line: 175
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, params.ownerSignature);
  says: the relayed batch recovers its signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: entry-owner
  source: '0x68f2a9688bcfa153939d15e593ac675b466a8146'
  file: contracts/UxuySmartLogic.sol
  line: 176
  has: require(recoveredSigner == owner, "Invalid user signature");
  says: the recovered signer must equal the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: entry-addr
  source: '0x68f2a9688bcfa153939d15e593ac675b466a8146'
  file: contracts/UxuySmartLogic.sol
  lines:
  - 168
  - 168
  has: external whenNotPaused onlyEntry{
  says: only the entry account may call the relayed path
  for:
  - what
- id: direct
  source: '0x68f2a9688bcfa153939d15e593ac675b466a8146'
  file: contracts/UxuySmartLogic.sol
  lines:
  - 112
  - 116
  has: function executeBatch(
  says: executeBatch is restricted to the owner and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  source: '0x68f2a9688bcfa153939d15e593ac675b466a8146'
  file: contracts/UxuySmartLogic.sol
  line: 55
  has: require(msg.sender == owner, "Not the owner");
  says: the onlyOwner modifier compares the caller with the stored owner
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf75f7562aa976f96c76bec3942426a247df53d0'
  is: 147754876620891166
  says: the wallet holds about 0.148 ETH at the block
  for:
  - whose
- id: nonce-now
  call: '0xdf75f7562aa976f96c76bec3942426a247df53d0'
  fn: nonce()(uint256)
  is: 3
  says: the signed-batch counter is 3 at the block
  for:
  - what
- id: nonce-then
  call: '0xdf75f7562aa976f96c76bec3942426a247df53d0'
  fn: nonce()(uint256)
  at: 24197308
  is: 3
  says: the signed-batch counter was already 3 at block 24,197,308
  for:
  - what
- id: owner-is
  call: '0xdf75f7562aa976f96c76bec3942426a247df53d0'
  fn: owner()(address)
  is: '0x0e9a6c40a53855fb25f85b83ba7102170707b83c'
  says: the stored owner is this account
  for:
  - whose
- id: owner-code
  code: '0x0e9a6c40a53855fb25f85b83ba7102170707b83c'
  is: empty
  says: the owner is a plain account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x0e9a6c40a53855fb25f85b83ba7102170707b83c'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df75f756, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor, not blocking: what-1 omits that executeBatchByAdmin (admin 0x3f3e... EOA) also recovers the
    owner''s signature unless the owner authorized the admin; signed batches via it stop too'
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: UXUY wallet owners whose accounts take real code lose signed batches. This wallet has one owner
    key. The owner runs batches directly, or an entry account relays them with the owner''s ECDSA signature. If
    the owner''s account takes real code, signed batches stop; the direct call works. The signed-batch counter has
    stayed at 3 since block 24,197,308. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose
    users. Refuter: agree. Moved to PQ-19 (signed-shortcut-lost).'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBatchByEntry recovers ECDSA signer == owner (lines 175-176), no 1271; direct owner-only executeBatch remains; PQ-19 fits"
  claims: "013731440b6ee80e1d3e08eaac4a76586b5827c9dc6ff09870e9693c59c9c37b"
related: []
---

## What happens

This wallet has one owner key. The owner runs batches directly, or an entry account relays them with the owner's ECDSA signature. If the owner's account takes real code, signed batches stop; the direct call works. The signed-batch counter has stayed at 3 since block 24,197,308.

## Evidence

- [executeBatchByEntry](https://etherscan.io/address/0x68f2a9688bcfa153939d15e593ac675b466a8146#code) recovers the signer with ECDSA and requires it to be the owner.
- [executeBatch](https://etherscan.io/address/0x68f2a9688bcfa153939d15e593ac675b466a8146#code) lets the owner make the same calls directly, with no signature.

## Reviewer notes

### Mechanism

executeBatchByEntry (UxuySmartLogic.sol, lines 168-197) builds a hash of the calls and recovers its signer with OpenZeppelin ECDSA (the 5.1 library), requires the signer to equal the stored owner, then runs the calls. executeBatchByAdmin (lines 132-165) does the same for the admin unless the owner has opened an authorization window. executeBatch (lines 112-129) lets the owner run the same calls with a plain call. There is no ERC-1271 path: an owner with real code cannot sign for the relayed path, but keeps the direct one. The owner at the block is a plain account that has never sent a transaction; the wallet has made no signed batch since block 24,197,308.

### Checks

- Header facts: this address alone, at block 26,438,999; 624 addresses run this code.
- Ruled out: An ERC-1271 path for an owner with code: the signed functions only call ECDSA.recover (lines 142, 175), so none exists.
- Ruled out: A fixed gas amount for the recovery: the code uses the library's ecrecover with all gas, so no PQ-14 issue.
- Ruled out: Copies: 623 other addresses run this code with their own owners; their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
