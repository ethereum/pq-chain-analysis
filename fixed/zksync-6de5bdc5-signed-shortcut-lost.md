---
id: zksync-6de5bdc5-signed-shortcut-lost
format: 2
title: 'zkSwap v1: accounts with real code keep an onchain pubkey path'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ChangePubKey authorization stops; the account can still call setAuthPubkeyHash itself,
  so nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6de5bdc580f55bc9dacafcb67b91674040a247e3'
  name: ZkSync
  code: verified
  code_url: https://etherscan.io/address/0xf2c351f22b148a9ff583a0f81701471a74e7338e#code
  proxy_of: '0xf2c351f22b148a9ff583a0f81701471a74e7338e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0dcce462ddea102d3ecf84a991d3ecfc251e02c7'
value:
  usd: 134330
  basis: held
activity: {}
impact: liveness
action: Tell users whose accounts take real code to call setAuthPubkeyHash directly instead of signing a ChangePubKey
  authorization.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe26ebb18144cd2d8dcb14ce87fdcfbeb81bacad4'
  file: contracts/ZkSyncCommitBlock.sol
  lines:
  - 422
  - 425
  has: bool valid = verifyChangePubkeySignature(currentEthWitness, op.pubKeyHash, op.nonce, op.owner, op.accountId);
  says: a ChangePubKey op is verified either by a recovered ECDSA signature or against authFacts, with no signature
  for:
  - evidence-1
  - what
- id: authfacts
  source: '0xf2c351f22b148a9ff583a0f81701471a74e7338e'
  file: contracts/Storage.sol
  line: 101
  has: mapping(address => mapping(uint32 => bytes32)) public authFacts;
  says: the contract records an onchain fact hash per account and nonce, the alternative to a signature
  for:
  - evidence-2
  - justification
  - what
- id: call
  call: '0x6de5bdc580f55bc9dacafcb67b91674040a247e3'
  fn: setAuthPubkeyHash(bytes,uint32)()
  args:
  - '0x0011223344556677889900112233445566778899'
  - 1
  reverts: false
  says: calling setAuthPubkeyHash directly on the proxy succeeds at the block
  is: ''
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stale1
  call: '0x6de5bdc580f55bc9dacafcb67b91674040a247e3'
  fn: totalBlocksCommitted()(uint32)
  at: 20000000
  is: 32257
  says: blocks committed at block 20,000,000
  for:
  - what
- id: stale2
  call: '0x6de5bdc580f55bc9dacafcb67b91674040a247e3'
  fn: totalBlocksCommitted()(uint32)
  at: 23000000
  is: 32259
  says: blocks committed at block 23,000,000, unchanged at 26,438,999
  for:
  - what
- id: exodus
  call: '0x6de5bdc580f55bc9dacafcb67b91674040a247e3'
  fn: exodusMode()(bool)
  is: false
  says: exodus mode is off, so the operator can still resume committing
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6de5bdc5-3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''zkSwap v1: accounts with real code keep an onchain pubkey path''. A user authorizes a new L2 public
    key by an off-chain ECDSA signature, or by calling setAuthPubkeyHash itself. Real code loses the signed path;
    the direct call still works, so nothing locks. No L2 block has committed since before block 23,000,000; exodus
    mode is off, so the operator can resume. Tell users whose accounts take real code to call setAuthPubkeyHash
    directly instead of signing a ChangePubKey INFORMATIONAL PQ-19 (confirmed), kept from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

A user authorizes a new L2 public key by an off-chain ECDSA signature, or by calling setAuthPubkeyHash itself. Real code loses the signed path; the direct call still works, so nothing locks. No L2 block has committed since before block 23,000,000; exodus mode is off, so the operator can resume.

## Evidence

- [ZkSyncCommitBlock](https://etherscan.io/address/0xe26ebb18144cd2d8dcb14ce87fdcfbeb81bacad4#code) recovers a ChangePubKey signer with ecrecover, reached by the proxy's fallback delegatecall.
- [authFacts](https://etherscan.io/address/0xf2c351f22b148a9ff583a0f81701471a74e7338e#code), "user authenticated fact hashes", records the onchain alternative; a live call to setAuthPubkeyHash on the proxy succeeds at the block.

## Reviewer notes

### Mechanism

Operations.sol's ChangePubKey op carries an owner and a pubKeyHash (lines 166-171). The commit facet (ZkSyncCommitBlock.sol, reached by the proxy's fallback delegatecall, ZkSync.sol lines 513-520) verifies it either with an Ethereum witness, recovering the signer with Utils.recoverAddressFromEthSignature (ecrecover) and comparing it to op.owner (lines 422, 601-611), or, with no witness, against authFacts[op.owner][op.nonce] (line 425), which the account sets directly by calling setAuthPubkeyHash. An eth_call to setAuthPubkeyHash on the proxy at the block succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: exodus mode blocking the call: exodusMode is false at the block.
- Ruled out: a closed system: exodusMode is false, so the operator can resume; it is dormant, not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
