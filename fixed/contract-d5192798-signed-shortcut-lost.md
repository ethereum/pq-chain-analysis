---
id: contract-d5192798-signed-shortcut-lost
format: 2
title: R314 holders whose accounts take real code can no longer approve a sweep
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed sweep, and only by moving its account to real code; direct transfers
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  code: bytecode
  code_url: https://etherscan.io/address/0xd519279898ca656eb96a5d6790a13b07d1429ef3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Submit a holder's sweep signature before that holder's account takes real code, or move balances by transfer.
evidence_level: bytecode
checks:
- id: proxy-impl
  call: '0xa50d578361824012dec8412a6d1a3347c1f68e6e'
  fn: erc20Impl()(address)
  is: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  says: the R314 token proxy runs its logic at this address
  for:
  - evidence-2
  - what
- id: store-impl
  call: '0x244ea72a9ae16971e8c503d932861a0e9125c5e8'
  fn: erc20Impl()(address)
  is: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  says: the token's balance store accepts changes from this address
  for:
  - notes
- id: sel-enable
  selector: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  fn: enableSweep(uint8[],bytes32[],bytes32[],address)
  says: the code has the signed sweep function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweepmsg
  call: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  fn: sweepMsg()(bytes32)
  is: '0xb608548139bd473127727bc57a88f72b6401814ee426d35dfa6ed685e9f3f0a2'
  says: 'the sweep message is fixed: keccak256 of this address and ''sweep'''
  for:
  - what
- id: sweeper
  call: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  fn: sweeper()(address)
  is: '0x4a1192f0a89d00a3e11778ca94aaf649e2b53fb2'
  says: the sweeper is set at the block
  for:
  - action
  - what
- id: not-sweeper
  call: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  data: '0xb7279ca6000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000013f1fdb4d4f1192a669d5e563f51bba0fbb14210b1a30df24081f2d57667eedf900000000000000000000000000000000000000000000000000000000000000012d911405bc7a7bb282fde4132b62f51bb595fb448e6bd8354a56f3e655a12fc9'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: enableSweep reverts when anyone but the sweeper calls it
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: proxy-transfer
  call: '0xa50d578361824012dec8412a6d1a3347c1f68e6e'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x4a1192f0a89d00a3e11778ca94aaf649e2b53fb2'
  is: true
  says: a holder moves its own balance by a direct transfer, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: custodian-transfer
  call: '0xd519279898ca656eb96a5d6790a13b07d1429ef3'
  fn: transfer(address,address,uint256)(bool)
  args:
  - '0x4a1192f0a89d00a3e11778ca94aaf649e2b53fb2'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x037ee47127cb2196759f7aac57d350ae3bf5668c'
  is: true
  says: the custodian moves a holder's balance without the holder's signature
  for:
  - action
- id: supply
  call: '0xa50d578361824012dec8412a6d1a3347c1f68e6e'
  fn: totalSupply()(uint256)
  is: 59500000
  says: 595,000.00 R314 exist at the block
  for:
  - notes
- id: sweeper-code
  code: '0x4a1192f0a89d00a3e11778ca94aaf649e2b53fb2'
  is: empty
  says: the sweeper is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-d5192798, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified live logic behind the R314 token, not a fixed signer. Its sweeper-only enableSweep recovers
    each holder from a fixed message with all gas, with no ERC-1271 path; holders can still transfer directly and
    replaySweep repeats a sweep without a new signature. So holders whose accounts take real code lose only the
    signed shortcut: PQ-19, INFORMATIONAL (was HIGH). The custodian can also move balances without signatures, by
    design. The refuter agreed. A candidate on bytecode evidence.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sel-enable, not-sweeper and the absent 1271 selectors show a sweeper-only ECDSA sweep; proxy-impl and proxy-transfer show the R314 token runs this logic and allows unsigned transfers"
  claims: "c1356a153056f1a746b5b0dd973927fa0b42cc6e9af57550df31c3c2d5418ad1"
related: []
---

## What happens

This logic of the R314 token lets its sweeper move a holder's balance once the holder signs a fixed sweep message with ECDSA. A holder whose account takes real code can no longer give that signature; an EIP-7702 delegation keeps working. Direct transfers still work.

## Evidence

- [enableSweep](https://etherscan.io/address/0xd519279898ca656eb96a5d6790a13b07d1429ef3#code) is in the code and reverts for any caller but the sweeper; the code has no ERC-1271 check.
- [The R314 token](https://etherscan.io/address/0xa50d578361824012dec8412a6d1a3347c1f68e6e#code) runs its logic here and lets a holder transfer its balance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode and a decompiler's reading of it. This address is the live logic of the R314 token proxy 0xa50d...6e6e (erc20Impl() and the store's erc20Impl() both point here). enableSweep(uint8[],bytes32[],bytes32[],address), callable only by sweeper() 0x4a11...3fb2 (an account without code), recovers each signature over sweepMsg with ecrecover (a STATICCALL to the precompile that forwards all remaining gas), skips a zero result, marks the recovered address in sweptSet, sets its store balance to zero and credits the destination. sweepMsg equals keccak256 of this address and the text 'sweep'. The recovered address is the holder whose balance moves; no stored or fixed signer is compared. replaySweep later moves addresses already in sweptSet without a signature. Under EIP-8151 a holder whose account has real code recovers to nothing and is skipped. The holder keeps transfer on the proxy (transferWithSender here), and the impl's custodian 0x037e...668c, a contract, can move any holder's balance with transfer(address,address,uint256) without a signature. totalSupply is 595,000.00 R314; the sweeper itself holds 100,000.00.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed signer, the row's earlier claim: the code compares the recovered address with no stored key or constant; completeUnlock (0x3b3d5b88), the custodian signer set of the original source family, is not in this code.
- Ruled out: a gas amount fixed in the code: the only precompile call is a STATICCALL preceded by GAS, so it forwards all remaining gas.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: a signature another party relied on and checks later: the signature is checked in the same call that sweeps, and the holder can move its balance itself until then.
- Ruled out: an unused implementation: the R314 proxy and its store both name this address as their logic at the block.

### Questions

- The sweep reading (the recovered holder's own balance moves, no stored key) comes from unverified bytecode and a decompiler; verified source or a replay of a real sweep would confirm it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
