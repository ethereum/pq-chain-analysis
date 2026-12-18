---
id: contract-fcbd3100-7702-own-key-only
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
  address: "0xfcbd310085b1e7f2afd3e9f320e7356f81aabb68"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfcbd310085b1e7f2afd3e9f320e7356f81aabb68#code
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
  code: '0xfcbd310085b1e7f2afd3e9f320e7356f81aabb68'
  is: delegation
  target: '0x3cc8f80db3db33dad0edccf22f4e987365143098'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xfcbd310085b1e7f2afd3e9f320e7356f81aabb68'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcbd310085b1e7f2afd3e9f320e7356f81aabb68'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel
  selector: '0x3cc8f80db3db33dad0edccf22f4e987365143098'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the signed batch function is in the code
  for:
  - what
- id: own
  bytecode: '0x3cc8f80db3db33dad0edccf22f4e987365143098'
  has: 6001600160a01b038116301461011a57
  says: the masked recovered signer is compared for equality with ADDRESS; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x3cc8f80db3db33dad0edccf22f4e987365143098'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: err
  bytecode: '0x3cc8f80db3db33dad0edccf22f4e987365143098'
  has: 604051638baa579f
  says: the code builds the error 0x8baa579f after the comparison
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
  claims: "294ee3edc3a8386cafb4ec9a24477dc8805d4f14255c37d302242210834d5b64"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x3cc8f80db3db33dad0edccf22f4e987365143098#code) runs a signed batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x3cc8f80db3db33dad0edccf22f4e987365143098#code) reverts with error 0x8baa579f (invalid signature) when another key signs.
- The [account](https://etherscan.io/address/0xfcbd310085b1e7f2afd3e9f320e7356f81aabb68) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x3cc8f80db3db33dad0edccf22f4e987365143098 (no verified source). execute(calls, signature) (0x6171d1c9) builds a digest that includes CHAINID and ADDRESS (0x9e), recovers the signer with the ecrecover precompile, passing all remaining gas (0x33b), and reverts 0x8baa579f (InvalidSignature) unless it equals ADDRESS (0xf2-0x101); the nonce is in slot 0. It is a BatchCallAndSponsor clone; no stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3cc8f80db3db33dad0edccf22f4e987365143098)
- the delegate 0x3cc8f80db3db33dad0edccf22f4e987365143098 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xfcbd310085b1e7f2afd3e9f320e7356f81aabb68: not verified
- Sourcify/Blockscout/Routescan for 0x3cc8f80db3db33dad0edccf22f4e987365143098: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0x33b) and the comparison with ADDRESS (0xf2-0x101), followed by the revert 0x8baa579f.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
