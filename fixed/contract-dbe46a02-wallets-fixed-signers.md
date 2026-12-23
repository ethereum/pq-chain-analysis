---
id: contract-dbe46a02-wallets-fixed-signers
format: 2
title: Multisig with five fixed signers locks its funds once four move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; they can move the funds out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  code: bytecode
  code_url: https://etherscan.io/address/0xdbe46a02322e636b92296954637e1d7db9d5ed26#code
  proxy_of: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  copies: 1
  upgradeable: 'no'
value:
  usd: 90
  basis: held
activity: {}
impact: funds-locked
action: Before a fourth signer moves its account to real code, have the signers send the funds to a wallet whose
  signers can be replaced.
evidence_level: bytecode
checks:
- id: dispatcher
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 60806040526004361061007f5760003560e01c8063abe3219c1161004e578063abe3219c146101e1578063c6044c461461020c578063ca34837b14610235578063fc0f392d1461025e576100c9565b8063158ef93e14610113578063722769911461013e578063736c0d5b146101675780637df73e27146101a4576100c9565b
  says: 'the dispatcher has eight functions: initialized, safeMode, init, activateSafeMode, signers, isSigner and
    two sends; no signer setter'
  for:
  - action
  - justification
  - what
- id: five
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 5b60058282905014
  says: init requires exactly five signers
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 5b60018682858560405160008152602001604052604051610e519493929190611e83565b6020604051602081039080840390855afa
  says: signatures are recovered with the ecrecover precompile (address 1), the code's only STATICCALL
  for:
  - evidence-1
  - justification
  - what
- id: three-distinct
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 66697273745369676e65722073686f756c64206e6f7420626520657175616c20
  says: the code refuses a spend where the two signers or a signer and the caller are the same ('firstSigner should
    not be equal')
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: need2
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 7369676e6174757265206e6565642032
  says: 'the code carries the revert text ''signature need 2'': a transfer takes exactly two signatures'
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 7365636f6e645369676e65722073686f756c64206e6f7420626520657175616c
  says: the code checks that the second recovered signer differs from the first and from the sender (revert text
    'secondSigner should not be equal')
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 496e76616c6964207369676e6572
  says: the code reverts with 'Invalid signer' when an address is not in the signer list
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector (0x20c13b0b)
  for:
  - evidence-1
  - what
- id: onlysigner
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 4e6f6e2d7369676e657220696e206f6e6c795369676e6572206d6574686f64
  says: the send functions revert with 'Non-signer in onlySigner method' when the caller is not a signer
  for:
  - what
- id: init-done
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  data: '0xc6044c4600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Contract already initialized
  says: init, the only function that sets signers, cannot run again on this wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonsigner-call
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  data: '0x7227699100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Non-signer in onlySigner method
  says: this wallet refuses a token transfer sent by a non-signer
  for:
  - evidence-2
  - what
- id: safe
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  is: '50000000000000000'
  says: the wallet holds 0.05 ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  is: '0'
  says: the wallet holds 0.00 USDT
  for:
  - what
- id: s1
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  fn: isSigner(address)(bool)
  args:
  - '0x7f6a0886e9c06635802c823b1e01fa5ace23012f'
  is: true
  says: 0x7f6a0886… is one of the five signers
  for:
  - action
  - what
- id: c1
  code: '0x7f6a0886e9c06635802c823b1e01fa5ace23012f'
  is: empty
  says: signer 0x7f6a0886… has no code
  for:
  - evidence-2
  - what
- id: s2
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  fn: isSigner(address)(bool)
  args:
  - '0x6761ee52d24b4519f2ad3c7b80d6d5b57b825b74'
  is: true
  says: 0x6761ee52… is one of the five signers
  for:
  - action
  - what
- id: c2
  code: '0x6761ee52d24b4519f2ad3c7b80d6d5b57b825b74'
  is: empty
  says: signer 0x6761ee52… has no code
  for:
  - evidence-2
  - what
- id: s3
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  fn: isSigner(address)(bool)
  args:
  - '0x1458e52d23b531df0e5a2b0d8db43d85018069f9'
  is: true
  says: 0x1458e52d… is one of the five signers
  for:
  - action
  - what
- id: c3
  code: '0x1458e52d23b531df0e5a2b0d8db43d85018069f9'
  is: empty
  says: signer 0x1458e52d… has no code
  for:
  - evidence-2
  - what
- id: s4
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  fn: isSigner(address)(bool)
  args:
  - '0xd59a643bbb558cdbfdc1f9747aa171218bdc3357'
  is: true
  says: 0xd59a643b… is one of the five signers
  for:
  - action
  - what
- id: c4
  code: '0xd59a643bbb558cdbfdc1f9747aa171218bdc3357'
  is: empty
  says: signer 0xd59a643b… has no code
  for:
  - evidence-2
  - what
- id: s5
  call: '0xdbe46a02322e636b92296954637e1d7db9d5ed26'
  fn: isSigner(address)(bool)
  args:
  - '0xe4af0df01622386bf1d3589ba325c66293850632'
  is: true
  says: 0xe4af0df0… is one of the five signers
  for:
  - action
  - what
- id: c5
  code: '0xe4af0df01622386bf1d3589ba325c66293850632'
  is: empty
  says: signer 0xe4af0df0… has no code
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dbe46a02, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multisig with five fixed signers locks its funds once four move to real code. One of five fixed
    signers sends each payout with ECDSA signatures of two others; no signer can be replaced. A signer with real
    code can still send but not sign (a delegation still can); once four of five have real code, funds lock. It
    holds 0.05 ETH. Before a fourth signer moves its account to real code, have the signers send the funds to a
    wallet whose INFORMATIONAL PQ-17 (candidate), moved from the old unrated entry. Refuter agreed.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; both sends require the sender to be a signer and two other signers' signatures, so a signer sends the transaction and has the two co-signers' wallets vouch first; the payout goes to the signed destination."
related: []
---

## What happens

One of five fixed signers sends each payout with ECDSA signatures of two others; no signer can be replaced. A signer with real code can still send but not sign (a delegation still can); once four of five have real code, funds lock. It holds 0.05 ETH.

## Evidence

- [The wallet code](https://etherscan.io/address/0x0d424072d658e6abd92c36f8fc16fd6479ae15a0#code) recovers two ECDSA signatures from signers distinct from each other and the sender, and never asks ERC-1271.
- [This wallet](https://etherscan.io/address/0xdbe46a02322e636b92296954637e1d7db9d5ed26#code) refuses a non-signer sender and a second setup; its five signers hold no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of unverified 0x0d424072 (read from the bytecode). The dispatcher has eight functions: initialized, safeMode, init(address[]), activateSafeMode, signers, isSigner and two sends (0xca34837b ETH/call, 0x72276991 token). init requires exactly five signers and runs once; nothing else writes the signer mapping. Both sends require msg.sender to be a signer, then a shared verifier requires exactly two signatures, recovers each with the ecrecover precompile (all gas), requires each recovered address to be a signer and the two to differ from each other and from the sender. A signer with real code can still be the sender, so a payout needs two signers that can still sign with ECDSA: the funds lock once four of the five have real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a way to replace signers or upgrade: no setter among the eight functions, init reverts 'Contract already initialized', and the clone target is fixed.
- Ruled out: signers already with code: all five signers have no code at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
