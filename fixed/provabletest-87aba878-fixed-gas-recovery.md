---
id: provabletest-87aba878-fixed-gas-recovery
format: 2
title: Provable randomness test contract rejects every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: 'No update path: the fixed gas makes the proof check fail for good under EIP-8151.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  name: ProvableTest
  code: verified
  code_url: https://etherscan.io/address/0x87aba878a41603a783b7701c38c87971bc43c6bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement that gives the signature check all available gas; this contract cannot be changed.
evidence_level: source
checks:
- id: test
  source: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  file: provableTest.sol
  lines:
  - 16
  - 22
  has: provable_newRandomDSQuery(QUERY_EXECUTION_DELAY, NUM_RANDOM_BYTES_REQUESTED, GAS_FOR_CALLBACK);
  says: test() sends a Provable query for random bytes
  for:
  - what
- id: callback
  source: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  file: provableTest.sol
  lines:
  - 24
  - 32
  has: if (provable_randomDS_proofVerify__returnCode(_queryId, _result, _proof ) != 0 ) {
  says: the callback accepts only the oracle, checks the proof and emits whether it passed
  for:
  - what
- id: gas
  source: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  file: provableAPI_0.6.sol
  line: 1221
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasbyte
  bytecode: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas (PUSH1 1 PUSH2 0x0bb8 CALL)
  for:
  - evidence-1
  - justification
  - what
- id: sigcmp
  source: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  file: provableAPI_0.6.sol
  lines:
  - 1087
  - 1091
  has: return (address(uint160(uint256(keccak256(_pubkey)))) == signer);
  says: verifySig accepts only when the recovered address equals the expected key's address
  for:
  - evidence-1
  - what
- id: step5
  source: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  file: provableAPI_0.6.sol
  line: 1173
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) {
  says: every proof check verifies the session key's signature, a recovery on every callback
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s pinned commit: a successful recovery costs 3,200 gas (warm) or 6,100 (cold)'
  for:
  - justification
  - what
- id: noproxy
  storage: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: noupgrade
  selector: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: conn
  storage: '0x87aba878a41603a783b7701c38c87971bc43c6bf'
  slot: '0x0'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract's stored Provable connector is 0x3dbd...fcf6
  for:
  - evidence-2
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - evidence-2
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not a registered callback address at the block
  for:
  - evidence-2
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first sender's transaction count at the block
  for:
  - evidence-2
  - what
- id: snonce14m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 14000000
  says: 'the same count at block 14,000,000 (January 2022): it has sent nothing since'
  for:
  - evidence-2
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second sender's transaction count at the block
  for:
  - evidence-2
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'the same count at block 14,000,000: it has sent nothing since'
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-87aba878, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: ProvableTest asks Provable for random bytes with a ledger proof and reports through GenerationStatus
    whether the proof verifies; the proof''s signature check gives ecrecover a fixed 3,000 gas, so under EIP-8151
    every proof is reported failed. Its one function, verifying the proof, dies; no owner, proxy or upgrade: PQ-14,
    CRITICAL from MEDIUM by the fixed-gas rule, though nothing is held. Unlike 0x249a7c08 (whose callback delivers
    the number whatever the proof says, removed), here the proof verdict is the contract''s output. Dormant: the
    connector''s admin can register a sender. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig calls 0x01 with a literal 3,000 gas (line 1221, bytecode 6001610bb8f1) so every proof is reported failed; no owner, proxy or upgrade"
  claims: "72c7d0c7a361ee9b6fe92b5411b7b468e1ad003511ab4143c8df9698ecf7ce82"
related: []
---

## What happens

ProvableTest asks the Provable oracle for random bytes; its callback reports whether the signed proof checks out. The proof's signature check gets a fixed 3,000 gas, below EIP-8151's price, so every proof fails. It holds no ETH; both known oracle callback senders are silent since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x87aba878a41603a783b7701c38c87971bc43c6bf#code) gives the signature check a fixed 3,000 gas; a failed check fails the proof.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither of its two known callback senders, both silent since January 2022.

## Reviewer notes

### Mechanism

test() sends a Provable random-number query with a Ledger proof (proof type set in the constructor). __callback accepts only provable_cbAddress() and runs provable_randomDS_proofVerify__returnCode, then emits GenerationStatus: 'return 1' when the proof verifies, 'return 0' otherwise; it does not revert and moves no value. Step 5 of the proof check verifies the session key's signature over the result on every callback (line 1173); verifySig calls safer_ecrecover, which CALLs precompile 0x01 with a literal 3,000 gas (line 1221; bytecode 6001610bb8f1). Under EIP-8151 a valid recovery costs 3,200 or 6,100 gas, so the CALL fails, the output word keeps the input hash, the address never equals keccak256(pubkey) (lines 1087, 1091), and the proof is reported failed. No proxy slot, no upgrade function, no owner. The stored connector is 0x3dbd...fcf6, the one the mainnet resolver names; it returns 0 for cbAddress() from both known senders, whose nonces did not move between blocks 14,000,000 and 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a handled failure: safer_ecrecover returns the CALL flag but verifySig ignores it and compares the output word, so a failed call is a rejection (lines 1071-1093).
- Ruled out: the session-key cache: provable_randomDS_sessionKeysHashVerified only skips steps 6-7; step 5 recovers on every callback (lines 1173-1180).
- Ruled out: an update path: the EIP-1967 slot is empty, there is no upgradeTo, and the contract has no owner or setter for the check.
- Ruled out: funds at stake: the contract holds 0 ETH and the callback moves no value; impact is liveness only.

### Questions

- Whether any Provable callback sender is registered at the block is not established: the connector's sender mapping cannot be listed without logs. Both known senders are unregistered and silent since January 2022; if none exists, callbacks already never arrive and the change adds nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
