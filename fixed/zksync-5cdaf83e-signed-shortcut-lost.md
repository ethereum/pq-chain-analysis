---
id: zksync-5cdaf83e-signed-shortcut-lost
format: 2
title: 'ZKSpace: users with real code lose signed ChangePubKey, not setAuthPubkeyHash'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: a user registers its layer-2 key by calling setAuthPubkeyHash, and fullExit stays
  a direct exit.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cdaf83e077dbac2692b5864ca18b61d67453be8'
  name: ZkSync
  code: verified
  code_url: https://etherscan.io/address/0x467a2b91f231d930f5eeb6b982c7666e81da8626#code
  proxy_of: '0x467a2b91f231d930f5eeb6b982c7666e81da8626'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb0c7e781f70c0b8e3e62f1766a4be6e435431390'
value:
  usd: 160317
  basis: held
activity: {}
impact: liveness
action: Tell users whose accounts take real code to register their layer-2 key with setAuthPubkeyHash instead of
  a signed ChangePubKey.
evidence_level: bytecode
checks:
- id: helper
  source: '0x467a2b91f231d930f5eeb6b982c7666e81da8626'
  file: contracts/Utils.sol
  has: return ecrecover(keccak256(_message), signV, signR, signS);
  says: the ECDSA recovery helper
  line: 77
  for:
  - evidence-1
  - what
- id: fb
  source: '0x467a2b91f231d930f5eeb6b982c7666e81da8626'
  file: contracts/ZkSync.sol
  has: address nextAddress = zkSeaAddress;
  says: unknown calls go to the zkSea code
  line: 598
  for:
  - what
- id: exit
  source: '0x467a2b91f231d930f5eeb6b982c7666e81da8626'
  file: contracts/ZkSync.sol
  has: function fullExit(uint32 _accountId, address _token) external nonReentrant {
  says: fullExit is a direct call
  line: 431
  for:
  - justification
- id: cb
  call: '0x5cdaf83e077dbac2692b5864ca18b61d67453be8'
  fn: zkSyncCommitBlockAddress()(address)
  is: '0x49dce53faead4538f77c3b8bae8347f1644101db'
  says: the commit-block code
  for:
  - notes
- id: prefix
  bytecode: '0x49dce53faead4538f77c3b8bae8347f1644101db'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a'
  says: the commit code builds Ethereum signed messages
  for:
  - evidence-1
  - what
- id: commitsel
  selector: '0x49dce53faead4538f77c3b8bae8347f1644101db'
  fn: commitBlock(uint32,uint32,bytes32[],bytes,bytes,uint32[])
  says: the commit code has commitBlock
  for:
  - what
- id: authsel
  selector: '0x49dce53faead4538f77c3b8bae8347f1644101db'
  fn: setAuthPubkeyHash(bytes,uint32)
  says: the commit code has setAuthPubkeyHash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reach
  call: '0x5cdaf83e077dbac2692b5864ca18b61d67453be8'
  fn: commitBlock(uint32,uint32,bytes32[],bytes,bytes,uint32[])
  args:
  - 1
  - 0
  - []
  - 0x
  - 0x
  - []
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: fck11
  says: a commitBlock call through the proxy reaches the commit code
  for:
  - what
- id: fck
  bytecode: '0x49dce53faead4538f77c3b8bae8347f1644101db'
  has: '0x66636b3131'
  says: fck11 is the commit code's own revert reason
  for:
  - what
- id: direct
  call: '0x5cdaf83e077dbac2692b5864ca18b61d67453be8'
  data: '0x595a5ebc0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000141111111111111111111111111111111111111111000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  is: 0x
  says: any account can set its key by a direct setAuthPubkeyHash call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5cdaf83e-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ''ZKSpace: users with real code lose signed ChangePubKey, not setAuthPubkeyHash''. ZKSpace lets
    a user set its layer-2 key by an ECDSA-signed ChangePubKey in a committed block, or by calling setAuthPubkeyHash
    itself. A user whose account takes real code loses the signed path and keeps the direct one; an EIP-7702 delegation
    keeps working. Tell users whose accounts take real code to register their layer-2 key with setAuthPubkeyHash
    instead of INFORMATIONAL PQ-19 (candidate), moved from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

ZKSpace lets a user set its layer-2 key by an ECDSA-signed ChangePubKey in a committed block, or by calling setAuthPubkeyHash itself. A user whose account takes real code loses the signed path and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [ZkSync](https://etherscan.io/address/0x467a2b91f231d930f5eeb6b982c7666e81da8626#code) recovers with ecrecover; the commit code at 0x49dce53f… carries the signed-message prefix and setAuthPubkeyHash.

## Reviewer notes

### Mechanism

The proxy's implementation holds the ecrecover helper (Utils.sol line 77) and forwards unknown calls to zkSeaAddress (ZkSync.sol 597-603), which reaches the commit-block code stored as zkSyncCommitBlockAddress: a commitBlock call through the proxy reverts with that code's own reason fck11. The commit code carries the Ethereum signed-message prefix used for ChangePubKey and the setAuthPubkeyHash selector; a simulated setAuthPubkeyHash through the proxy from an arbitrary account succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock for users with real code: setAuthPubkeyHash and fullExit are direct calls.

### Questions

- Is the commit-block code at 0x49dce53faead4538f77c3b8bae8347f1644101db verified anywhere? The ChangePubKey check is read from its bytecode only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
