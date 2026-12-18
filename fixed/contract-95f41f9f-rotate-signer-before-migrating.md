---
id: contract-95f41f9f-rotate-signer-before-migrating
format: 2
title: Signed operations stop if the signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the listed signer moves its account to real code; the owner can add a new signer key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  code: bytecode
  code_url: https://etherscan.io/address/0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028#code
  proxy_of: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  copies: 1
  upgradeable: 'yes'
  admin: '0x98043f27ceee44e675830220dbf9741aa69307a8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with the owner's role setter before the owner's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 61170392505050565b9050610b2b8161172f565b610b4c5760405163797f5de960e01b8152611394600482015260240161044956
  says: the signed batch entry recovers the signer (0x1703) and reverts with error 5012 unless the role check (0x172f)
    is true
  for:
  - evidence-1
  - justification
  - what
- id: roleslot
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b6000806000806117138686612d59565b9250925092506117238282612da6565b50909150505b92915050565b6001600160a01b031660009081527f870253054e3d98b71abec8fff9ebf8a15d167f15909091a800d4acaab9266d2b602052604090205460ff169056
  says: recover is ECDSA tryRecover with a revert on error; the role check reads role 7 of the slot-0 mapping, keccak256(7,
    0)
  for:
  - evidence-1
  - what
- id: precompile
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b6005546001600160a01b03163314610e225760405163797f5de960e01b81526103e8600482015260240161044956
  says: the role setter 0xe57a7212 reverts with error 1000 unless the caller is the owner stored in slot 5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: settrue
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b8151811015610efe576001600080868681518110610e9657610e966149e7565b60200260200101516000015181526020019081526020016000206000848481518110610ec457610ec46149e7565b6020908102919091018101516001600160a01b03168252810191909152604001600020805460ff1916911515919091179055600101610e7656
  says: the setter's loop stores true in the role mapping for each address it is given
  for:
  - action
  - evidence-2
  - justification
  - what
- id: member
  call: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  data: '0xd3bb111100000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000098043f27ceee44e675830220dbf9741aa69307a8'
  says: entry 0 of the role-7 list is the owner's address
  for:
  - evidence-2
  - justification
  - what
- id: member1
  call: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  data: '0xd3bb111100000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: 'the role-7 list has no entry 1: it holds one address'
  for:
  - evidence-2
  - what
- id: rolestored
  storage: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  slot: '0x9bc2fc0875a295174b6e160597dc6a16689901acf57f599937f9442ecc66a2bf'
  is: 1
  says: the role-7 mapping entry the signature check reads is true for the owner's address
  for:
  - evidence-2
  - what
- id: ownerslot
  storage: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  slot: 5
  is: '0x98043f27ceee44e675830220dbf9741aa69307a8'
  says: slot 5 holds the owner, with the reentrancy flag clear
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x98043f27ceee44e675830220dbf9741aa69307a8'
  is: empty
  says: the owner and listed signer is an account without code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x98043f27ceee44e675830220dbf9741aa69307a8'
  min: 377
  says: 'the owner''s account has sent 377 transactions: a live key'
  for:
  - justification
- id: no1271
  selector: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271old
  selector: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - notes
- id: impl
  storage: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  says: the proxy runs the implementation 0x3da4ff55
  for:
  - notes
- id: disp23
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b805160021901610d0f57610cd88160e00151600081518110610d0157610d016149e7565b6020026020010151856122b4565b805160031901610d4157610cd8816101000151600081518110610d3457610d346149e7565b60200260200101516127aa56
  says: after the checks, an operation of type 2 runs the step at 0x22b4 and one of type 3 the step at 0x27aa
  for:
  - evidence-3
  - what
- id: disp4
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b805160041901610d9b57610d9b816101200151600081518110610d6657610d666149e7565b602002602001015160000151826101200151600081518110610d8a57610d8a6149e7565b60200260200101516020015161297756
  says: an operation of type 4 runs the step at 0x2977
  for:
  - evidence-3
  - what
- id: receive
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b6000612983600261091c565b90506000816001600160a01b03166357ecfd2885856040518363ffffffff1660e01b81526004016129b59291906157f3565b6020604051808303816000875af11580156129d4573d6000803e3d6000fd
  says: the type-4 step calls receiveMessage(bytes,bytes) on the address stored as role 2
  for:
  - evidence-3
  - what
- id: burn
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b60008061378b600161091c565b90506000613799600361091c565b90506137af6001600160a01b0382168388613e1a565b6040516337e9a82760e11b81526004810187905263ffffffff85166024820152604481018690526001600160a01b0382811660648301528391600091831690636fd3504e906084016020604051808303816000875af1158015613816573d6000803e3d6000fd
  says: the burn step approves the role-3 token to the role-1 address and calls depositForBurn (0x6fd3504e) on it
  for:
  - evidence-3
  - what
- id: ownerpull
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b6020808401516101400151600090815260039182905260408120805460ff191660011790559061237b9061091c565b90506123b061238a600661091c565b855160208701516060015161239f9190615769565b6001600160a01b0384169190612b0056
  says: the type-2 step pulls the role-3 token from the role-6 address into the contract (0x2b00)
  for:
  - evidence-3
- id: pullcall
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b9050612b846001600160a01b038616853086613abd56
  says: the pull routine 0x2b00 calls the transfer-from helper with this contract as receiver
  for:
  - evidence-3
  - what
- id: tf
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 6323b872dd90608401
  says: the transfer-from helper encodes transferFrom(address,address,uint256)
  for:
  - evidence-3
  - what
- id: weth
  bytecode: '0x3da4ff5567d55650c2609249b42a2c6472f99574'
  has: 5b6000611978600061091c565b9050806001600160a01b031663d0e30db087604001516040518263ffffffff1660e01b81526004016000604051808303818588803b1580156119b957600080fd
  says: an order paid in ETH calls deposit() with that value on the address stored as role 0
  for:
  - what
- id: role0
  call: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  data: '0xb93f9b0a0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: role 0 is WETH
  for:
  - what
- id: role1
  call: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  data: '0xb93f9b0a0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000bd3fa81b58ba92a82136038b25adec7066af3155'
  says: role 1, the depositForBurn target, is 0xbd3fa81b
  for:
  - evidence-3
  - what
- id: role2
  call: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  data: '0xb93f9b0a0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000000a992d191deec32afe36203ad87d7d289a738f81'
  says: role 2, the receiveMessage target, is 0x0a992d19
  for:
  - evidence-3
  - what
- id: role3
  call: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  data: '0xb93f9b0a0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: role 3, the token burned and pulled, is USDC's address
  for:
  - evidence-3
  - what
- id: role6
  call: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  data: '0xb93f9b0a0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x00000000000000000000000098043f27ceee44e675830220dbf9741aa69307a8'
  says: role 6, the account the type-2 step pulls from, is the owner
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the role-3 token is USDC
  for:
  - what
- id: tmlink
  call: '0xbd3fa81b58ba92a82136038b25adec7066af3155'
  fn: localMessageTransmitter()(address)
  is: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  says: the role-1 contract is a CCTP TokenMessenger whose message transmitter is the role-2 contract
  for:
  - evidence-3
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  is: 0
  says: the proxy holds no USDC
  for:
  - what
- id: wethbal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  is: 0
  says: the proxy holds no WETH
  for:
  - what
- id: init
  storage: '0x95f41f9fcf2dead1a7d2efde6f8a5d8ad3a96028'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized (version 1)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy (EIP-1967, unverified UUPS implementation 0x3da4ff55) whose two signed entry points accept
    an operation only when a key flagged in its role-7 mapping signs it with ECDSA; the one listed signer is the
    owner''s account, which has no code. The operations fill orders, pay out USDC pulled from the role-6 account,
    and burn or receive USDC over CCTP; the proxy holds no ETH, USDC or WETH at the block. Re-rated from HIGH to
    INFORMATIONAL PQ-17 on the same root issue: signed operations stop only if the signer''s account takes real
    code, and the owner adds a new key by a direct call that needs no signature. The refuter was unsure on two points,
    resolved by a correction its author made at my request: the card now says what a signed operation does and whose
    funds are in play (none held), and that the setter only adds keys and never revokes one, so a key added earlier
    stays trusted. Which keys the role-7 mapping holds stays an open question.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok at 26438999: ECDSA recovery gated by role-7 mapping (recover, roleslot), owner-only setter 0xe57a7212 only sets true, owner is sole listed signer without code (member, ownercode)"
  claims: "df07f204d97755558588101cbcae5affe8575498e7f176d0c1a9d1e9bb952d27"
related: []
---

## What happens

This proxy runs operations signed by a trusted ECDSA key: they pull in tokens or wrap ETH, and burn or receive USDC via CCTP. It holds nothing; its one listed signer is the owner. If that account takes real code (a 7702 delegation still works), operations stop until the owner adds a key.

## Evidence

- The [contract code](https://etherscan.io/address/0x3da4ff5567d55650c2609249b42a2c6472f99574#code) recovers each operation's signer with ECDSA and reverts unless that signer holds the stored signer role.
- The [owner](https://etherscan.io/address/0x98043f27ceee44e675830220dbf9741aa69307a8) is the one listed signer and alone adds keys; its setter never revokes one, so a key added earlier stays trusted.
- Signed steps call depositForBurn and receiveMessage on the stored [CCTP contracts](https://etherscan.io/address/0xbd3fa81b58ba92a82136038b25adec7066af3155), pull tokens in with transferFrom, and take USDC from the owner's account.

## Reviewer notes

### Mechanism

Unverified UUPS code behind an EIP-1967 proxy. Entry points 0xd6472eee and 0xf56cbfe3 hash each operation with keccak256, recover the signer with the ECDSA library (all gas to the precompile) and require the role-7 entry of the slot-0 mapping(uint256 => mapping(address => bool)) for it, else error 5012. The operation must then name this chain, an unused id, a live deadline and this contract. Its type picks a step: 1 fills an order (input pulled with transferFrom or Permit2, or ETH wrapped by the role-0 WETH), 2 pulls USDC (role 3) from the role-6 account (the owner) and pays it out, 3 approves USDC to the role-1 TokenMessenger and calls depositForBurn, 4 calls receiveMessage on the role-2 MessageTransmitter. Selector 0xe57a7212 (caller == owner in slot 5) sets the mapping to true for each address given and overwrites the role list at slot 1 (read by 0xd3bb1111); it never sets an entry to false. At the block the role-7 list holds one entry, the owner, an account without code (nonce 377), whose mapping entry is true. Upgrades are gated by the same owner check. Under EIP-8151 a signer with real code recovers to nothing, the library reverts, and operations stop until the owner, by a direct call, adds another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code test for the signer: neither isValidSignature selector is in the code, and no EXTCODESIZE lies in the recovery or role-check routines (offsets 0x1703-0x176c, 0x2d59-0x2d9f, 0x3bec-0x3cb7).
- Ruled out: a fixed gas amount to the precompile: the call passes GAS, all remaining gas.
- Ruled out: a signature another party holds and relies on later: each signed operation is checked in the same call that runs it.
- Ruled out: an unused implementation: this is the proxy, initialized (version 1 in the Initializable slot) with its owner set; the implementation 0x3da4ff55 is the code it runs.
- Ruled out: token permits on the order path (0x54a4dda3) are checked by the tokens and Permit2, not by this contract; they belong to those contracts' cards.
- Ruled out: no replay is available: the dossier holds no scan or use leads for this address.

### Questions

- Does the role-7 mapping trust any address besides the one the role list names? The setter overwrites the list without clearing old mapping entries and emits no event, so only the transactions that called selector 0xe57a7212 or the initializer show which keys were ever added.
- Whose tokens an order step (type 1) pulls in, the order's maker or another party, and which account a USDC burn step (type 3) pulls from, are not settled from the bytecode; the card says only that the steps pull tokens in.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
