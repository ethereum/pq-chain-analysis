---
id: contract-876f0778-signed-shortcut-lost
format: 2
title: Sellers whose accounts take real code lose this signed-order NFT sale
status: candidate
severity: INFORMATIONAL
justification: Nothing of the seller's is held here and the code asks the recovery precompile alone, so a migration
  only ends the sale.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x876f07781018af5984cdc97554e7a331febb18b5'
  code: bytecode
  code_url: https://etherscan.io/address/0x876f07781018af5984cdc97554e7a331febb18b5#code
  copies: 1
  admin: '0xb02618a5b1054feb4cddf77216be11ec2a87c0a6'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sell or move the token by direct transfer before the selling account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: sale-selector
  bytecode: '0x876f07781018af5984cdc97554e7a331febb18b5'
  has: '0x6324154b2d'
  says: the sale function's selector from the example transaction is dispatched in this code
  for:
  - what
- id: signed-prefix
  bytecode: '0x876f07781018af5984cdc97554e7a331febb18b5'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the code builds Ethereum's signed-message hash for the order
  for:
  - evidence-1
  - what
- id: staticcall-bubble
  bytecode: '0x876f07781018af5984cdc97554e7a331febb18b5'
  has: '0x5afa158015611534573d6000803e3d6000fd'
  says: 'one static call forwards all remaining gas and bubbles its revert: the recovery precompile call'
  for:
  - evidence-1
  - what
- id: value-string
  bytecode: '0x876f07781018af5984cdc97554e7a331febb18b5'
  has: '0x4e6f742070726f7065722076616c75652073656e64'
  says: the payment sent with the order must equal the order's price
  for:
  - notes
- id: role-string
  bytecode: '0x876f07781018af5984cdc97554e7a331febb18b5'
  has: '0x5369676e6572526f6c653a2063616c6c657220646f6573206e6f74206861766520746865205369676e657220726f6c65'
  says: submitting an order is gated to accounts holding the signer role
  for:
  - notes
- id: no-erc1271
  selector: '0x876f07781018af5984cdc97554e7a331febb18b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no standard interface to ask a signer whose account has code
  for:
  - action
  - justification
  - what
- id: sale-roles
  call: '0x876f07781018af5984cdc97554e7a331febb18b5'
  data: '0x24154b2d000000000000000000000000876f07781018af5984cdc97554e7a331febb18b5000000000000000000000000b02618a5b1054feb4cddf77216be11ec2a87c0a6000000000000000000000000dceaf1652a131f32a821468dc03a92df0edd86ea00000000000000000000000000000000000000000000000000000000009cb56c000000000000000000000000000000000000000000000000000898fa285b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003876465f000000000000000000000000000000000000000000000000000000000000001bf6352bce46535aa5363e3c3b53d89d5da0bf3b98c2ee468633eb803331ccb67f7165266dc6110e7db81c85258da3cca0bb65e96143dda9bfeeeb4f8a95da344e'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'SignerRole: caller does not have the Signer role'
  says: submitting the example order from an account without the signer role reverts
  for:
  - what
- id: sale-value
  call: '0x876f07781018af5984cdc97554e7a331febb18b5'
  data: '0x24154b2d000000000000000000000000876f07781018af5984cdc97554e7a331febb18b5000000000000000000000000b02618a5b1054feb4cddf77216be11ec2a87c0a6000000000000000000000000dceaf1652a131f32a821468dc03a92df0edd86ea00000000000000000000000000000000000000000000000000000000009cb56c000000000000000000000000000000000000000000000000000898fa285b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003876465f000000000000000000000000000000000000000000000000000000000000001bf6352bce46535aa5363e3c3b53d89d5da0bf3b98c2ee468633eb803331ccb67f7165266dc6110e7db81c85258da3cca0bb65e96143dda9bfeeeb4f8a95da344e'
  from: '0xb02618a5b1054feb4cddf77216be11ec2a87c0a6'
  reverts_with: Not proper value send
  says: with the role but without the exact payment the order reverts
  for:
  - what
- id: order-tx
  tx: '0x29c9ab4da478fee0b847069eda51a7afd1af3874e2e0bcccca11eb7fade7e2c5'
  to: '0x876f07781018af5984cdc97554e7a331febb18b5'
  ok: false
  says: the example order submission failed
  for:
  - evidence-2
  - what
- id: no-sale-event
  logs: '0x876f07781018af5984cdc97554e7a331febb18b5'
  topic: '0xaa70a33440acab05ab6bf074292df12e5ec05ab3cbe537cf1dc25a6c4fd5bef6'
  from: 26437000
  to: 26438999
  count: 0
  says: no sale has completed in the contract's last 2,000 blocks
  for:
  - evidence-2
- id: owner-call
  call: '0x876f07781018af5984cdc97554e7a331febb18b5'
  fn: owner()(address)
  is: '0xb02618a5b1054feb4cddf77216be11ec2a87c0a6'
  says: the account that administers the contract
  for:
  - notes
- id: owner-is-signer
  call: '0x876f07781018af5984cdc97554e7a331febb18b5'
  fn: isSigner(address)(bool)
  args:
  - '0xb02618a5b1054feb4cddf77216be11ec2a87c0a6'
  is: true
  says: the admin's account holds the signer role
  for:
  - notes
- id: withdraw-gate
  call: '0x876f07781018af5984cdc97554e7a331febb18b5'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'SignerRole: caller does not have the Signer role'
  says: withdrawing the held ETH needs the signer role
  for:
  - notes
- id: owner-withdraw
  call: '0x876f07781018af5984cdc97554e7a331febb18b5'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb02618a5b1054feb4cddf77216be11ec2a87c0a6'
  is: ''
  says: a role-holding account's withdrawal call completes
  for:
  - notes
- id: held-eth
  call: '0x876f07781018af5984cdc97554e7a331febb18b5'
  fn: getContractBalance()(uint256)
  is: 50000000000000000
  says: the contract holds 0.05 ETH
  for:
  - notes
- id: owner-of-token
  call: '0xdceaf1652a131f32a821468dc03a92df0edd86ea'
  fn: ownerOf(uint256)(address)
  args:
  - 10270060
  is: '0xb02618a5b1054feb4cddf77216be11ec2a87c0a6'
  says: the example order's token is still the seller's
  for:
  - action
  - evidence-3
- id: contract-holds-no-token
  call: '0xdceaf1652a131f32a821468dc03a92df0edd86ea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x876f07781018af5984cdc97554e7a331febb18b5'
  is: 0
  says: the contract holds none of the collection
  for:
  - evidence-3
  - justification
- id: token-name
  call: '0xdceaf1652a131f32a821468dc03a92df0edd86ea'
  fn: name()(string)
  is: MyCryptoHeroes:Extension
  says: the collection the order sells from
  for:
  - evidence-3
- id: seller-key-empty
  code: '0xb02618a5b1054feb4cddf77216be11ec2a87c0a6'
  is: empty
  says: the seller's account is still a plain key at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-876f0778, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The contract is a signed-order NFT sale escrow, not the row''s old template story (Injective Peggy
    validator set): the sale function (selector 0x24154b2d, the example tx''s) requires the Signer role and the
    exact payment, builds the EIP-19 hash and recovers once with all-gas, comparing the result with the order''s
    own maker field - an argument, nothing stored to rotate. The card moves to signed-shortcut-lost (PQ-19, INFORMATIONAL):
    a seller whose account takes real code loses the signed sale; nothing of the seller''s is held here (balanceOf
    0, the token still the admin''s, a fresh order completes end to end at the block) and direct transfer still
    works. Unverified bytecode, candidate; two open questions kept (why the 2020 submissions failed; who else holds
    the Signer role). Moved from rotate-signer-before-migrating. Card check accepted (verify.json); refuter agreed.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md settles every claim: the sale recovers once with all-gas against the order's own maker field, no ERC-1271 selector exists, and the role and value reverts reproduce at the block."
  claims: "0d4f9b21ed2132380fd7d7392e1bc6054f8de71463c0aa316b7464de261f267f"
related: []
---

## What happens

The contract sells a non-fungible token by signed order: a caller with the signer role submits the seller's order with the payment. An order counts only when the recovered signature is the seller it names. If the seller's account takes real code, no signature matches and the signed sale stops.

## Evidence

- Its [bytecode](https://etherscan.io/address/0x876f07781018af5984cdc97554e7a331febb18b5) builds Ethereum's signed-message hash and makes one all-gas call to the signature-recovery precompile.
- [The January 2020 submission](https://etherscan.io/tx/0x29c9ab4da478fee0b847069eda51a7afd1af3874e2e0bcccca11eb7fade7e2c5) failed, and no sale event has been emitted in its last 2,000 blocks.
- [MyCryptoHeroes:Extension #10270060](https://etherscan.io/token/0xdceaf1652a131f32a821468dc03a92df0edd86ea) still belongs to the account that administers the contract, which holds none of it.

## Reviewer notes

### Mechanism

The reading is from the disassembly of the unverified 6,650-byte runtime, against the family's published source. The sale function (selector 0x24154b2d, the example transaction's) takes the order as three addresses (this contract, the maker, the token contract), four numbers (token id, price, nonce, salt) and (v, r, s). It requires the caller to hold the signer role and the sent value to equal the order's price; both reverts carry their strings in the code. It builds the order hash with Ethereum's signed-message prefix and static-calls the recovery precompile with all remaining gas; the returned word, masked to 20 bytes, must equal the order's maker field — an argument, not stored state. The stored nonce for maker, collection and token (slot 4) is read on the path. On success it moves the token from the maker, pays the maker with a 2,300-gas transfer, and logs the sale event (topic0 0xaa70a334...). withdraw(uint256) pays the caller behind the same role gate; unknown selectors hit an empty payable fallback. Under EIP-8151 the precompile returns nothing for an account with real code, so such a seller can no longer pass; an EIP-7702 delegation still recovers. The row's original claim (a replaceable stored signer key) does not fit: nothing is stored to rotate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a seller with code: the isValidSignature(bytes32,bytes) selector (0x1626ba7e) and the legacy magic (0x20c13b0b) are absent; the code's one static call goes to the recovery precompile.
- Ruled out: A replaceable stored signer key (the row's claim): the recovered address is compared with the order's own maker field; storage holds the owner, the roles, the limit, the minimum balance and the nonce mapping.
- Ruled out: Something of the seller's being locked: the order's token is still owned by its seller at the block, and the contract holds none of the collection.
- Ruled out: The signed path being closed for good: it has no pause, the admin's account holds the signer role, and the same order reverts today with the role and payment messages; it is unused (no transaction in 90 days, the example submission failed).
- Ruled out: A fixed gas amount on the recovery: the static call forwards all remaining gas, so nothing fails until a seller's account takes real code.
- Ruled out: Simulating the sale end to end: with the role and the exact payment the example order still reverts empty; no card check rests on a full simulation.

### Questions

- Why the January 2020 submissions failed is not settled here; the example receipt shows only the failure.
- Which accounts held the signer role besides the admin cannot be read without event logs; only the admin's account is shown today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
