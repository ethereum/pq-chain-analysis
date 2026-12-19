---
id: meowshi-4fa51168-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit compares the recovered address with owner and no ERC-1271 selector is in the code; approve
  is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  name: Meowshi
  code: verified
  code_url: https://etherscan.io/address/0x4fa5116809b8428934d148c2975f366e8920f24b#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  line: 167
  has: contract Meowshi is ERC20, BaseBoringBatchable {
  says: the contract declaration line names Meowshi
  for:
  - name
- id: name
  call: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  fn: name()(string)
  is: Meowshi
  says: name() returns Meowshi
  for:
  - what
- id: permit-head
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  line: 72
  has: function permit(
  says: line 72 declares permit
  for:
  - evidence-1
- id: permit-body
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  lines:
  - 72
  - 87
  has: ecrecover(
  says: the body of permit, lines 72 to 87, calls ecrecover
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  lines:
  - 83
  - 84
  has: 'owner, "ERC20: Invalid Signature");'
  says: lines 83-84 require the ecrecover result to equal owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-guard
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  lines:
  - 81
  - 82
  has: require(block.timestamp < deadline
  says: line 82 requires the block timestamp to be below deadline
  for:
  - notes
- id: permit-act
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  line: 85
  has: allowance[owner][spender] = amount;
  says: line 85 writes allowance[owner][spender]
  for:
  - notes
- id: approve-head
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  line: 61
  has: function approve(
  says: line 61 declares approve
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  file: nyan.sol
  line: 62
  has: allowance[msg.sender][spender] = amount;
  says: line 62 writes allowance[msg.sender][spender]
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector 1626ba7e
  for:
  - justification
  - what
- id: supply
  call: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: direct
  call: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '100'
  from: '0x64525e042465D0615F51aBB2982Ce82B8568Bcc4'
  is: true
  says: approve called from the owner address returns true
  for:
  - what
- id: good-plain
  call: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x64525e042465D0615F51aBB2982Ce82B8568Bcc4'
  - '0x00000000000000000000000000000000000000aa'
  - '100'
  - '4102444800'
  - 27
  - '0x162e321fbc0266a8cbb549ad40efc055d9d99f2ddc78e15328f6feabbd1e9dc6'
  - '0x78ecad8ce459d77fb96ee464abb5536685073b25676f21be520e0d071610477b'
  is: ''
  says: permit with a signature by the owner key does not revert
  for:
  - what
- id: good-stub
  call: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x64525e042465D0615F51aBB2982Ce82B8568Bcc4'
  - '0x00000000000000000000000000000000000000aa'
  - '100'
  - '4102444800'
  - 27
  - '0x162e321fbc0266a8cbb549ad40efc055d9d99f2ddc78e15328f6feabbd1e9dc6'
  - '0x78ecad8ce459d77fb96ee464abb5536685073b25676f21be520e0d071610477b'
  is: ''
  says: the same call does not revert when the owner address holds code that answers the ERC-1271 magic value
  override:
    '0x64525e042465d0615f51abb2982ce82b8568bcc4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: bad-plain
  call: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x64525e042465D0615F51aBB2982Ce82B8568Bcc4'
  - '0x00000000000000000000000000000000000000aa'
  - '100'
  - '4102444800'
  - 28
  - '0x428b429d0d2b3ddfd78fc51197994e80befcb3e1cfc0061aab4ad9c13c1dd461'
  - '0x029468e09f8f2b2705d2d36b2bd8a42ad5b5c2ab83bd5d13cf0c9a83778d99bb'
  says: 'permit with a signature by another key reverts with ERC20: Invalid Signature'
  reverts_with: 'ERC20: Invalid Signature'
  for:
  - what
- id: bad-stub
  call: '0x4fa5116809b8428934d148c2975f366e8920f24b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x64525e042465D0615F51aBB2982Ce82B8568Bcc4'
  - '0x00000000000000000000000000000000000000aa'
  - '100'
  - '4102444800'
  - 28
  - '0x428b429d0d2b3ddfd78fc51197994e80befcb3e1cfc0061aab4ad9c13c1dd461'
  - '0x029468e09f8f2b2705d2d36b2bd8a42ad5b5c2ab83bd5d13cf0c9a83778d99bb'
  says: the same call reverts with the same reason when the owner address holds code that answers the ERC-1271 magic
    value
  override:
    '0x64525e042465d0615f51abb2982ce82b8568bcc4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20: Invalid Signature'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4fa51168, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit compares the recovered address with owner and no ERC-1271 selector
    is in the code; approve is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (nyan.sol:72-87) requires ecrecover(...) == owner with no ERC-1271 selector; approve (61-62) is the direct twin; good/bad differentials with and without ERC-1271 stub ran."
  claims: "481fee5881eefc0a88d5fa60d64b2706b1ecfa135694f3bbe0377ac35ae4b151"
related: []
---

## What happens

Meowshi's permit calls ecrecover and requires the result to equal owner; its code has no ERC-1271 selector. A valid owner signature passes and another key's is refused, also when the owner address holds code answering ERC-1271. Total supply reads 0. Approve is declared as the direct twin.

## Evidence

- [permit](https://etherscan.io/address/0x4fa5116809b8428934d148c2975f366e8920f24b#code) lines 72-87 compare the ecrecover result with owner.
- [approve](https://etherscan.io/address/0x4fa5116809b8428934d148c2975f366e8920f24b#code) at line 61 writes the caller's allowance at line 62.

## Reviewer notes

### Mechanism

permit-body and permit-cmp show the recovery and its comparison with owner; permit-guard the deadline requirement; permit-act the allowance write; approve-head and approve-act the direct twin; no1271 the absent selector; good/bad checks show the call runs for a valid signature and refuses another key's with or without ERC-1271-answering code at the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A second signed function: not looked for beyond permit; the source has one permit (permit-head).
- Ruled out: An ERC-1271 branch: no1271 and bad-stub show none is reached for the owner address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
