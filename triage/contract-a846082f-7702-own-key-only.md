---
id: contract-a846082f-7702-own-key-only
format: 2
title: Account's signed rescues stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xa846082fbc95a0440b06edc052110654c7077302"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa846082fbc95a0440b06edc052110654c7077302#code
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
  code: '0xa846082fbc95a0440b06edc052110654c7077302'
  is: delegation
  target: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xa846082fbc95a0440b06edc052110654c7077302'
  is: 3
  says: 'the account''s transaction nonce is 3: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa846082fbc95a0440b06edc052110654c7077302'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-eth
  selector: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  fn: rescue_eth(address,uint256,bytes)
  says: the signed ETH rescue function is in the code
  for:
  - evidence-2
  - what
- id: sel-erc20
  selector: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  fn: rescue_erc20(address,address[],uint256,bytes)
  says: the signed token rescue function is in the code
  for:
  - evidence-2
  - what
- id: own
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461072d57
  says: ADDRESS is compared for equality with the recovered signer; only equality goes on
  for:
  - action
  - evidence-1
  - justification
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
reviews: []
related: []
---

## What happens

This account runs unverified rescue logic through an EIP-7702 delegation, which keeps working. A named relayer moves its ETH or tokens out only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x2f59ff8da69892beb0b5abd6418bb840df9e73bc#code) moves ETH or tokens only when the signature recovers the address it runs at.
- The [rescue functions](https://etherscan.io/address/0x2f59ff8da69892beb0b5abd6418bb840df9e73bc#code) are its only way to move ETH or tokens, and both take that signature.
- The [account](https://etherscan.io/address/0xa846082fbc95a0440b06edc052110654c7077302) delegates to this logic, has nonce 3 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x2f59ff8da69892beb0b5abd6418bb840df9e73bc (no verified source). rescue_eth (0x4b28ceed) and rescue_erc20 (0xc563da15) build an EIP-712 struct that includes CALLER and nonces[ADDRESS] (0x10e-0x138, 0x34c-0x458); the signature helper recovers the signer with the ecrecover precompile (0xdc8) and requires it to equal ADDRESS (0x6c9-0x6fb). The only SSTORE is the nonce. The digest binds the submitter, so only the relayer named in the signature can submit. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2f59ff8da69892beb0b5abd6418bb840df9e73bc)
- the delegate 0x2f59ff8da69892beb0b5abd6418bb840df9e73bc is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xa846082fbc95a0440b06edc052110654c7077302: not verified
- Sourcify/Blockscout/Routescan for 0x2f59ff8da69892beb0b5abd6418bb840df9e73bc: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0xdc8) and the comparison with ADDRESS (0x6c9-0x6fb).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- That no function other than the two rescues moves value was read from the selector list of the disassembly, not shown by a check.
