---
id: pigeongang-a0c7637c-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed-signature path is lost; the account can make the same call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  name: PigeonGang
  code: verified
  code_url: https://etherscan.io/address/0xa0c7637c711510fe7fe885054f84c1e7451aa005#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Make calls directly from the account, not by relayed signature, before moving it to real code.
evidence_level: source
checks:
- id: name
  source: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  file: /contracts/PigeonGang.sol
  line: 17
  has: contract PigeonGang is
  says: the contract is named PigeonGang
  for:
  - name
- id: ecdsa
  source: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the signer is compared with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed call requires verify to pass
  for:
  - evidence-1
  - what
- id: supply
  call: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  fn: totalSupply()(uint256)
  is: '269'
  says: total supply reads 269
  for:
  - what
- id: live
  call: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xf1022CE8E3bF1e5678b6eb9B273C37Be5BEd0395'
  - '0xa22cb46500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  - '0xce5bea187686aabcd380772772bb7d04629670debc6eef33666c4b41dca5410c'
  - '0x71c2f48c1297060e6d8da501350710d7c04222ce5fa1ba40799bd574bd45d536'
  - 28
  is: 0x
  says: a valid signature of a throwaway key executes the relayed call
  for:
  - what
- id: stubbad
  call: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xf1022CE8E3bF1e5678b6eb9B273C37Be5BEd0395'
  - '0xa22cb46500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  - '0xce5bea187686aabcd380772772bb7d04629670debc6eef33666c4b41dca5410c'
  - '0x71c2f48c1297060e6d8da501350710d7c04222ce5fa1ba40799bd574bd45d536'
  - 27
  override:
    '0xf1022ce8e3bf1e5678b6eb9b273c37be5bed0395':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: with ERC-1271-answering code at the named account, a bad signature still reverts as a signature mismatch
  for:
  - action
  - justification
  - what
- id: plainbad
  call: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xf1022CE8E3bF1e5678b6eb9B273C37Be5BEd0395'
  - '0xa22cb46500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  - '0xce5bea187686aabcd380772772bb7d04629670debc6eef33666c4b41dca5410c'
  - '0x71c2f48c1297060e6d8da501350710d7c04222ce5fa1ba40799bd574bd45d536'
  - 27
  reverts_with: Signer and signature do not match
  says: the same bad signature with no code at the account reverts the same way
  for:
  - what
- id: direct
  call: '0xa0c7637c711510fe7fe885054f84c1e7451aa005'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0xf1022CE8E3bF1e5678b6eb9B273C37Be5BEd0395'
  is: ''
  says: the same call made directly by the account succeeds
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
- who: r-0xa0c7637c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() returns signer == ecrecover(...) (NativeMetaTransaction.sol:97-104); live shows a valid signature runs, stubbad/plainbad show no ERC-1271 branch, direct call succeeds."
  claims: "a5af9c0bed800c80d3a78d7dff0fcc71847b274453a5806a0f8404b27ac264b1"
related: []
---

## What happens

Relayed signed calls are checked with ecrecover alone: the recovered address must equal the named account. An account that takes real code can no longer use that path; the same call made directly still works. Total supply reads 269 and a valid signature executes.

## Evidence

- [verify](https://etherscan.io/address/0xa0c7637c711510fe7fe885054f84c1e7451aa005#code) compares the named account with the ecrecover result and has no other signature check.

## Reviewer notes

### Mechanism

ecdsa and verify show the relayed call is accepted only when ecrecover returns the named account. live: a valid signature of a throwaway key runs. stubbad and plainbad: the same bad signature reverts the same way with and without ERC-1271-answering code at the named account. direct: the same call from that account works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stubbad and plainbad revert identically, so none is asked.
- Ruled out: Closed path: live shows a valid signature executes at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
