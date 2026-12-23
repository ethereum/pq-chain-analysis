---
id: contract-72ff166a-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x72ff166a13f03703c6c68a447b3c9aaa5d7000a2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x72ff166a13f03703c6c68a447b3c9aaa5d7000a2#code
  proxy_of:
  copies: 1
  family:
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
  code: '0x72ff166a13f03703c6c68a447b3c9aaa5d7000a2'
  is: delegation
  target: '0xe5181a2e135316897d19deda6291657acfa90ef3'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x72ff166a13f03703c6c68a447b3c9aaa5d7000a2'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72ff166a13f03703c6c68a447b3c9aaa5d7000a2'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel
  bytecode: '0xe5181a2e135316897d19deda6291657acfa90ef3'
  has: 63d570ea2f
  says: the code pushes selector 0xd570ea2f, the signed batch entry
  for:
  - what
- id: own
  bytecode: '0xe5181a2e135316897d19deda6291657acfa90ef3'
  has: 73ffffffffffffffffffffffffffffffffffffffff8116301461028357
  says: the masked recovered signer is compared for equality with ADDRESS; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xe5181a2e135316897d19deda6291657acfa90ef3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: sel-self
  selector: '0xe5181a2e135316897d19deda6291657acfa90ef3'
  fn: executeBatch((address,uint256,bytes)[])
  says: the unsigned batch function is in the code
  for:
  - evidence-2
- id: self
  bytecode: '0xe5181a2e135316897d19deda6291657acfa90ef3'
  has: 33301461014b57
  says: CALLER is compared for equality with ADDRESS; only equality goes on
  for:
  - evidence-2
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "ea32608f56d22fd82d58bc62612a9e2c30f1069db7b01ca0ea3d8d13222ccacf"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayer's batch needs a signature recovering the account itself; otherwise the account calls itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0xe5181a2e135316897d19deda6291657acfa90ef3#code) runs a signed batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0xe5181a2e135316897d19deda6291657acfa90ef3#code) runs an unsigned call or batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x72ff166a13f03703c6c68a447b3c9aaa5d7000a2) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xe5181a2e135316897d19deda6291657acfa90ef3 (no verified source). The signed entry 0xd570ea2f recovers an EIP-712 digest with the ecrecover precompile, passing all remaining gas (0x664), and reverts 0x8baa579f (InvalidSignature) unless the signer equals ADDRESS (0x235-0x251); then it bumps nonces[ADDRESS]. execute (0xb61d27f6) and executeBatch (0x34fcd5be) require CALLER to equal ADDRESS (0x113-0x119). The only SSTORE is the nonce; no stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xe5181a2e135316897d19deda6291657acfa90ef3)
- the delegate 0xe5181a2e135316897d19deda6291657acfa90ef3 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x72ff166a13f03703c6c68a447b3c9aaa5d7000a2: not verified
- Sourcify/Blockscout/Routescan for 0xe5181a2e135316897d19deda6291657acfa90ef3: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0x664), the comparison with ADDRESS (0x235-0x251) and the self-call gate (0x113).
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
