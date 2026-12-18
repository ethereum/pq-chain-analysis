---
id: contract-a846082f-7702-own-key-only
format: 2
title: Delegated account's signed rescues stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa846082fbc95a0440b06edc052110654c7077302'
  code: bytecode
  code_url: https://etherscan.io/address/0xa846082fbc95a0440b06edc052110654c7077302#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa846082fbc95a0440b06edc052110654c7077302'
  is: delegation
  target: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  says: the account's code is an EIP-7702 delegation to the rescue logic
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xa846082fbc95a0440b06edc052110654c7077302'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-2
- id: used
  call: '0xa846082fbc95a0440b06edc052110654c7077302'
  fn: nonces(address)(uint256)
  args:
  - '0xa846082fbc95a0440b06edc052110654c7077302'
  is: '2'
  says: the logic's rescue counter for this account reads 2
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa846082fbc95a0440b06edc052110654c7077302'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
  - what
- id: domain
  call: '0xa846082fbc95a0440b06edc052110654c7077302'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Rescuerooor
  - '1'
  - 1
  - '0xa846082fbc95a0440b06edc052110654c7077302'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: at the account, the EIP-712 domain is Rescuerooor, version 1, with the account as verifying contract
  for:
  - notes
- id: disp
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 5f3560e01c80634b28ceed1461004d5780637ecebe001461007557806384b0196e146100b1578063c563da15146100e157610049565b3661004957005b5f5ffd
  says: the dispatcher knows four selectors (rescue_eth, nonces, eip712Domain, rescue_erc20); empty calldata stops
    and other calls revert
  for:
  - notes
- id: cmp
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461072d576040517f8baa579f
  says: the signature check compares the recovered address with ADDRESS and reverts with InvalidSignature otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 61017384848388610632565b5f8673ffffffffffffffffffffffffffffffffffffffff1647604051610198906113e1565b5f6040518083038185875af1
  says: rescue_eth jumps to the signature check, then calls the recipient with the whole ETH balance
  for:
  - notes
- id: ercsig
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 6104bb8585838961063256
  says: rescue_erc20 jumps to the signature check before its token transfer loop
  for:
  - notes
- id: gas
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 5f6001888888886040515f8152602001604052604051610dc79493929190611703565b6020604051602081039080840390855afa
  says: the call to the ecrecover precompile (address 1) is preceded by GAS, forwarding all remaining gas
  for:
  - notes
- id: no1271
  selector: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: own
  call: '0x4b008b22ffaf026d10a1e0deb0883aaee0b4c81c'
  data: '0x4b28ceed000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041447a7a0538bb7dd4590535d729e2e951bab4dba5f51cdb5708c0742f8ac378c819aaeb4c7c401ef49a0093d838b1ae325d169294bb33de6bfbff3c5bfddce1581c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x4b008b22ffaf026d10a1e0deb0883aaee0b4c81c':
      code: '0xef01002f59ff8da69892beb0b5abd6418bb840df9e73bc'
  is: 0x
  says: a test account given the delegation to this logic runs rescue_eth on a message signed by its own key
  for:
  - action
  - evidence-1
  - what
- id: other
  call: '0x4b008b22ffaf026d10a1e0deb0883aaee0b4c81c'
  data: '0x4b28ceed000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004141e154ba6a63e1f0638a9235d6a8b65fece74a43a97dfdc828f75e404b9ecaf258e68af02268cc603000712759a93752bef4d6f7cbb4da7384b8d5daece0f6bf1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x4b008b22ffaf026d10a1e0deb0883aaee0b4c81c':
      code: '0xef01002f59ff8da69892beb0b5abd6418bb840df9e73bc'
  reverts_with: '0x8baa579f'
  says: the same rescue_eth call signed by another key reverts with InvalidSignature()
  for:
  - action
  - evidence-1
  - what
- id: tx
  tx: '0xe7e5d8aea0f5a1aa5663ae554eeeb0da5ec38af5e40f280850d345231fcc06f6'
  to: '0xa846082fbc95a0440b06edc052110654c7077302'
  ok: true
  says: a transaction to this account in block 23,125,693 succeeded
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
  rating: LOW
  pattern: PQ-20
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
  pattern: PQ-20
reviews:
- who: r-a846082f, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account in use (nonce 3, rescue counter 2) delegating to unverified rescue logic 0x2f59ff8d,
    whose row is removed: its two value paths run only after the recovered signer equals the account, with no ERC-1271
    path. INFORMATIONAL PQ-20, liveness (holds nothing). Refuter agrees; card checked and stamped.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, cmp (recovered == ADDRESS, else 0x8baa579f), no1271 and the own/other override calls show this 7702 logic accepts only the account's own key: PQ-20 as stated"
  claims: "b0a338da4631d9edef830f9710644cde77456435b9bf3296077750184dce4711"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "822e4768900adc87528c94982ca4f34903ff2416ee322e184c0f711d324e5ff2"
related: []
---

## What happens

This account runs unverified rescue logic through an EIP-7702 delegation, which keeps working under EIP-8151. Run as a test account's logic, it ran a rescue signed by that account's key and reverted on one signed by another key. Its rescue counter here reads 2, and it holds 0 ETH.

## Evidence

- The [rescue logic](https://etherscan.io/address/0x2f59ff8da69892beb0b5abd6418bb840df9e73bc#code) ran a rescue signed by the account's own key and reverted with InvalidSignature for another key.
- The [account](https://etherscan.io/address/0xa846082fbc95a0440b06edc052110654c7077302) delegates to this logic, has nonce 3, a rescue counter of 2 and holds 0 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x2f59ff8da69892beb0b5abd6418bb840df9e73bc (unverified, 6,057 bytes). Its dispatcher knows four selectors: rescue_eth, nonces, eip712Domain and rescue_erc20; empty calldata stops and other calls revert. The account reports the EIP-712 domain Rescuerooor, version 1, with itself as verifying contract. rescue_eth and rescue_erc20 recover the signer through the ecrecover precompile with all remaining gas, and revert with InvalidSignature (0x8baa579f) unless it equals ADDRESS. Only after that check does rescue_eth send the whole ETH balance to the recipient, and rescue_erc20 run its token transfers. Under the delegation placed at test account 0x4b00...c81c, a rescue_eth to 0x...dEaD signed by that account's key returned, and the same call signed by another key reverted with 0x8baa579f; the two calls differ only in the signature. A transaction to this account in block 23,125,693 succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the logic has no isValidSignature(bytes32,bytes) selector, and the signed check compares the recovered address with ADDRESS.
- Ruled out: direct-path: inside this logic, both value-moving calls follow the signature check, and the dispatcher has no other function.
- Ruled out: breaks-by-itself: the ecrecover call is preceded by GAS, so it forwards all remaining gas.
- Ruled out: unused-implementation: this is the delegating account (nonce 3, rescue counter 2), not the logic.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths.
