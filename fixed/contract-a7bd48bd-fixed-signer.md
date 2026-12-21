---
id: contract-a7bd48bd-fixed-signer
format: 2
title: Swap contract's fixed signing key stops counting if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator's key account takes real code; the key is fixed in the code and cannot
  be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  code: bytecode
  code_url: https://etherscan.io/address/0xa7bd48bd0611694da5de5625e39e18313da75f8b#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving 0xad71…9b21 to real code, deploy a new contract with another key and move funds and approvals
  to it.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2181511461011057
  says: the ecrecover precompile (address 1) is called with all gas and its result is compared with the constant
    0xad71…9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  has: 5b50630b135d3f60e11b8152f3
  says: on a match the function returns 0x0b135d3f shifted left by one, the ERC-1271 value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: erc1271sel
  selector: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  fn: isValidSignature(bytes32,bytes)
  says: the contract dispatches the ERC-1271 isValidSignature selector
  for:
  - notes
- id: nostate
  code: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  is: contract
  bytes: 3847
  says: the address runs its own 3,847-byte code, which holds the key as a constant
  for:
  - justification
  - what
- id: deleg
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: 16957
  says: the key's account has sent 16,957 transactions, so the key is live
  for:
  - action
  - evidence-2
- id: admin
  bytecode: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146102c5565b81601719360191826018833760401c6001600160a01b03165af4
  says: when the caller is 0xad71…9b21 the contract delegate-calls a target taken from calldata, with no signature
  for:
  - action
  - evidence-3
  - whose
- id: adminsel
  bytecode: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  has: 63c89e43611461025f57
  says: selector 0xc89e4361 leads to that operator-only delegate-call
  for:
  - notes
- id: operators
  bytecode: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  has: 5b73d267fda7ecbe322e64bf807de06e8e2284b72da98114730ff82acd0cd11bff58729e7dc9cdcdbe1fcf7a748214
  says: other entry points compare the caller with a list of constant operator addresses
  for:
  - whose
- id: swap
  bytecode: '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  has: 63fa461e331461
  says: the contract dispatches the Uniswap V3 swap callback selector 0xfa461e33
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7bd48bd0611694da5de5625e39e18313da75f8b'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-a7bd48bd, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only
    when ecrecover (all gas, no ERC-1271 fallback) returns one constant key 0xad71...9b21 (an EIP-7702 delegated
    account, 16,957 txs); the refuter confirmed the recovery is reached (the path is picked by signature length,
    not by unwritten memory). No proxy, no upgrade, no storage write, so moved from signer-upgrade-only to fixed-signer,
    PQ-17, re-rated MEDIUM to INFORMATIONAL (a migration notice); the key holders keep their direct owner-only calls.
    Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only when ecrecover (all gas, no ERC-1271 fallback) returns one constant key 0xad71...9b21 (an EIP-7702 de..."
  claims: "564f77a1a360c2ce628a9231609c87461816b005ec1a07743b0bfe63ab05ff43"
related: []
---

## What happens

This unverified swap contract answers ERC-1271 signature checks for itself: it accepts a signature only when ECDSA recovers one address fixed in its code. If that account takes real code, its signatures stop counting and nothing can change the key; its EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa7bd48bd0611694da5de5625e39e18313da75f8b#code) recovers the signer with ecrecover, compares it with the constant 0xad71…9b21, and only then returns the ERC-1271 value.
- The key's [account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, and has sent 16,957 transactions.
- That account can still run any code through [this contract](https://etherscan.io/address/0xa7bd48bd0611694da5de5625e39e18313da75f8b#code) by a direct call, without a signature. The contract holds no ETH.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. Selector 0x1626ba7e (isValidSignature(bytes32,bytes)) takes a 65-byte or 64-byte (EIP-2098) signature, rejects a high s, calls the ecrecover precompile with all gas, and returns 0x1626ba7e only when the result equals the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21. The contract keeps no key in storage and is not a proxy, so the key can change only by deploying new code. Selector 0xc89e4361 lets that same address (CALLER == constant) delegate-call any target given in calldata, a direct path that needs no signature. Other entry points (a Uniswap V3 swap callback, a fallback, selector 0x1944799f) check CALLER or ORIGIN against a list of eight constant operator addresses, including 0xad71…9b21, or against 0x4bc3e539…3377, and run Uniswap V2/V3-style swaps and token transfers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replaceable key: the comparison is with a PUSH20 constant and the contract is not a proxy (no EIP-1967 or other proxy slot, per the scaffold); a delegate-call by the operator runs in this context but cannot rewrite the code.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only calls the ecrecover precompile and compares; it never asks 0xad71…9b21 itself.
- Ruled out: the key already being real code: 0xad71…9b21 holds a 23-byte EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, which EIP-8151 still recovers.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), not a fixed amount.
- Ruled out: the old root issue signer-upgrade-only: there is no upgrade path at this address, so the key is fixed in the code.
- Ruled out: the operator list (0xd267…2da9, 0x0ff8…7a74, 0xc47e…f010, 0xc252…b42a, 0xad67…4a0f, 0xd665…95dd, 0x00d2…bde7, 0xad71…9b21) is matched against CALLER or ORIGIN, not a recovered signature, so EIP-8151 does not touch it.

### Questions

- Which protocol, if any, relies on this contract's ERC-1271 signatures (for example Permit2 or an order book), and has anything called it in the 90 days to the block? The value and activity reads give $0 and no known calls, so the signed path may be dormant; the operator 0xad71…9b21 (a live key) could use it again at any time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
