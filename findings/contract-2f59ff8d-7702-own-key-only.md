---
id: contract-2f59ff8d-7702-own-key-only
format: 2
title: Rescue logic moves an account's funds only on the account's own key
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f59ff8da69892beb0b5abd6418bb840df9e73bc#code
  copies: 2
  family: f45da14f6115ce72a7f98c441db71610
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Tell accounts using this logic to keep the EIP-7702 delegation, or move their funds out, before taking real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  is: contract
  says: the address holds real contract code, the rescue logic
  for:
  - notes
- id: seleth
  selector: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  fn: rescue_eth(address,uint256,bytes)
  says: the code has a rescue_eth function
  for:
  - what
- id: selerc
  selector: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  fn: rescue_erc20(address,address[],uint256,bytes)
  says: the code has a rescue_erc20 function
  for:
  - what
- id: disp
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 5f3560e01c80634b28ceed1461004d5780637ecebe001461007557806384b0196e146100b1578063c563da15146100e157610049565b3661004957005b5f5ffd
  says: the dispatcher knows four selectors (rescue_eth, nonces, eip712Domain, rescue_erc20); empty calldata stops
    and any other call reverts
  for:
  - action
  - evidence-2
  - what
- id: cmp
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461072d576040517f8baa579f
  says: the signature check compares the recovered address with ADDRESS, the account the code runs in, and reverts
    with InvalidSignature otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep
  bytecode: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  has: 5f8673ffffffffffffffffffffffffffffffffffffffff1647604051610198906113e1565b5f6040518083038185875af1
  says: after the signature check, rescue_eth calls the recipient with the whole ETH balance (SELFBALANCE) and all
    gas
  for:
  - what
- id: domain
  call: '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Rescuerooor
  - '1'
  - 1
  - '0x2f59ff8da69892beb0b5abd6418bb840df9e73bc'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: signed messages use the EIP-712 domain Rescuerooor, version 1
  for:
  - notes
- id: ethown
  call: '0xb7e9103e46ebafca014aed8662d3a1d410616a4a'
  data: '0x4b28ceed000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041a9238d2931f1bf5347c11dbe92497b9c08bf48389cf1223341da10b862212f316e5320866fde5f282cc137a25856f2295e676a606c7b94ff73d179c9ca0872781b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xb7e9103e46ebafca014aed8662d3a1d410616a4a':
      code: '0xef01002f59ff8da69892beb0b5abd6418bb840df9e73bc'
  is: 0x
  says: an account given the delegation to this logic runs rescue_eth on a message signed by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ethother
  call: '0xb7e9103e46ebafca014aed8662d3a1d410616a4a'
  data: '0x4b28ceed000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041ad16dccd1642bd7ba2d3e1c1ac8a56b4626ae01a5c03a0ebdf1512ae94ecfe767dacc75f2947c74334cc1dfbb9c4d83e49cadbcb4183f2f08e2ca23180d96f0e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xb7e9103e46ebafca014aed8662d3a1d410616a4a':
      code: '0xef01002f59ff8da69892beb0b5abd6418bb840df9e73bc'
  reverts_with: '0x8baa579f'
  says: the same rescue_eth message signed by another key reverts with InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ercown
  call: '0xb7e9103e46ebafca014aed8662d3a1d410616a4a'
  data: '0xc563da15000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004163236b4ef0e8cb02060310eaa8f2a4c2dfed4617a970e035763e3d44f7714c8f1e29ab1803edcd52592d959dc7fb2039d0feff03f211e5c19460bd424a8a53011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xb7e9103e46ebafca014aed8662d3a1d410616a4a':
      code: '0xef01002f59ff8da69892beb0b5abd6418bb840df9e73bc'
  is: 0x
  says: an account given the delegation to this logic runs rescue_erc20 on a message signed by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ercother
  call: '0xb7e9103e46ebafca014aed8662d3a1d410616a4a'
  data: '0xc563da15000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416e0db967b850738c3f04c286e5f469d48ce548985f3b3622ae2a3f2051fd9d197048e7303b13a65f783eb3bcce89c34aaa7343cf42444ac01ef08c40545e788a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xb7e9103e46ebafca014aed8662d3a1d410616a4a':
      code: '0xef01002f59ff8da69892beb0b5abd6418bb840df9e73bc'
  reverts_with: '0x8baa579f'
  says: the same rescue_erc20 message signed by another key reverts with InvalidSignature
  for:
  - action
  - evidence-1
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
reviews:
- who: r-2f59ff8d, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-7702 rescue logic (''Rescuerooor'' EIP-712 domain): rescue_eth and rescue_erc20
    run only on a message signed by the account''s own key (built signatures on a throwaway delegated account; another
    key reverts InvalidSignature); no ERC-1271, no other fund-moving path. INFORMATIONAL PQ-20 migration notice
    on the logic; impact funds-locked as on the antidrain cards, since this logic''s only purpose is to move the
    account''s funds; candidate (bytecode), delegating accounts and publisher open. Refuter agreed.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with ADDRESS, and the override calls show the account's own key runs both rescue functions while another key reverts."
  claims: "082777914f9b73626a54b0be73cbe1c78d224ab04b3d006b86d0a09796f74c8f"
related: []
---

## What happens

This EIP-7702 delegate logic lets a relayer move an account's ETH or tokens to a chosen address with a message signed by the account's own key. Another key is refused, and the logic itself has no other function that moves funds.

## Evidence

- Its [rescue functions](https://etherscan.io/address/0x2f59ff8da69892beb0b5abd6418bb840df9e73bc#code) run on a message signed by the delegating account's key and revert on one signed by another key.
- Its [dispatcher](https://etherscan.io/address/0x2f59ff8da69892beb0b5abd6418bb840df9e73bc#code) knows only two rescue functions and two read functions; any other call reverts.

## Reviewer notes

### Mechanism

Unverified 6,057-byte EIP-7702 delegate logic. rescue_eth(to, deadline, signature) and rescue_erc20(to, tokens, deadline, signature) each increment nonces[address(this)], build an EIP-712 digest (domain Rescuerooor, version 1, chain id, address(this)) that binds msg.sender, the recipient, the deadline and the nonce (rescue_erc20 also the token list), revert after the deadline, recover the signer with OpenZeppelin ECDSA (all gas forwarded to the precompile) and revert with InvalidSignature unless it equals ADDRESS. rescue_eth then sends the whole ETH balance to the recipient; rescue_erc20 transfers each listed token's whole balance. The dispatcher knows four selectors; empty calldata stops, anything else reverts. The state-override calls give a throwaway account the delegation to this logic: its own key's signature runs both functions, another key reverts with InvalidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a second key, owner or ERC-1271 path: the only comparison is with ADDRESS, and the dispatcher has no other function or fallback target.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile, and an EIP-7702 delegation keeps recovering under EIP-8151.
- Ruled out: other copies of this code: the row counts 2 addresses; this card covers this address only.

### Questions

- No account that delegates to this logic (code 0xef0100 followed by this address) is named at block 26,438,999: the dossier has no use leads. Which accounts delegate here, and what do they hold?
- The code is unverified, and no team or project is named on chain. Who publishes this logic?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
