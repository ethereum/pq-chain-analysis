---
id: contract-a051c99d-7702-own-key-only
format: 2
title: Account's signed rescues stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xa051c99d24278f3cc3af4e437c68c7c11cbdf88e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa051c99d24278f3cc3af4e437c68c7c11cbdf88e#code
  proxy_of:
  copies: 2
  family: '0xf5a3c07c7ad9070fa295d3ad7d08b9a044a8397c1221dc88c2a9844af6541645'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa051c99d24278f3cc3af4e437c68c7c11cbdf88e'
  is: delegation
  target: '0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xa051c99d24278f3cc3af4e437c68c7c11cbdf88e'
  is: 7
  says: 'the account''s transaction nonce is 7: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa051c99d24278f3cc3af4e437c68c7c11cbdf88e'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel
  bytecode: '0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed'
  has: 6311d18480
  says: the code pushes selector 0x11d18480, a signed entry
  for:
  - what
- id: sel2
  bytecode: '0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed'
  has: 63819499e1
  says: the code pushes selector 0x819499e1, a signed entry
  for:
  - what
- id: own
  bytecode: '0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed'
  has: 306107d4878585610b52565b6001600160a01b0316146107fb57
  says: ADDRESS is compared for equality with the masked value a helper returns; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: err
  bytecode: '0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed'
  has: 635cd5d23360e01b
  says: the code builds the error 0x5cd5d233
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "5145060299aba2aec227d732b9ab1001291569c90c1bb89ed7af3f55e1164e94"
related: []
---

## What happens

This account runs unverified rescue logic through an EIP-7702 delegation, which keeps working. A rescue runs only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed#code) runs a signed rescue only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed#code) reverts with error 0x5cd5d233 when another key signs.
- The [account](https://etherscan.io/address/0xa051c99d24278f3cc3af4e437c68c7c11cbdf88e) delegates to this logic, has nonce 7 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed (no verified source). The signed entries 0x11d18480 and 0x819499e1 check a namespaced rescueNonce (0x7a9), recover the signer in helper 0xb52 (ecrecover with all remaining gas at 0xc29) and revert 0x5cd5d233 unless it equals ADDRESS (0x7c9-0x7e2). No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed)
- the delegate 0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xa051c99d24278f3cc3af4e437c68c7c11cbdf88e: not verified
- Sourcify/Blockscout/Routescan for 0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0xc29), the comparison with ADDRESS (0x7c9-0x7e2) and the revert 0x5cd5d233.
- Copies: 2 accounts delegate to 0xb4c5f7b538eebadf6b9ff383b9ea16dada010aed at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
