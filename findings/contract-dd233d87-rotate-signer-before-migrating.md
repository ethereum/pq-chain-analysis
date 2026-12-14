---
id: contract-dd233d87-rotate-signer-before-migrating
format: 2
title: Energy-token mints stop if the signing account takes real code
status: candidate
severity: INFORMATIONAL
justification: Minting stops for every user if the signer's account takes real code, but the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  code: decompiled
  code_url: code/0xb8328e48d98fc946b637b8272ad03b384947250689c7d3dbccd5866dc5d40f04.sol
  copies: 2
  family: 8791bc2c55394dec3a8aa766eb240133
  upgradeable: 'no'
  admin: '0xffeaea321cf9a7a606b33351073fcc92f1eac01a'
value:
  usd: 56
  basis: held
activity:
  txs_90d: 4473
impact: liveness
action: Call changeSigner to install a new signer key before the account holding the current key takes real code.
evidence_level: executed
checks:
- id: signer
  storage: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  slot: '0x01'
  is: '0x000000000000000000000000ee1d4a724db1145b05ddcac1aa29b3b41d6f9a2e'
  says: the address the mint checks signatures against, in storage slot 1 at the block
  for:
  - what
- id: signer-code
  code: '0xee1d4a724db1145b05ddcac1aa29b3b41d6f9a2e'
  is: empty
  bytes: 0
  says: the signer's account holds no code at the block, so its key is presumed live
  for:
  - notes
- id: signer-getter
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  fn: signer()(address)
  is: '0xee1d4a724db1145b05ddcac1aa29b3b41d6f9a2e'
  says: signer() returns that address
  for:
  - notes
- id: owner
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  fn: owner()(address)
  is: '0xffeaea321cf9a7a606b33351073fcc92f1eac01a'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0xffeaea321cf9a7a606b33351073fcc92f1eac01a'
  is: empty
  says: the owner is an account, not a contract
  for:
  - notes
- id: owner-nonce
  nonce: '0xffeaea321cf9a7a606b33351073fcc92f1eac01a'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - notes
- id: rotate-owner
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  data: '0xaad2b7230000000000000000000000001111111111111111111111111111111111111111'
  from: '0xffeaea321cf9a7a606b33351073fcc92f1eac01a'
  is: 0x
  says: the owner can call changeSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-other
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  data: '0xaad2b7230000000000000000000000001111111111111111111111111111111111111111'
  from: '0x76f16bc899c459a8c5be1e2353dbcaf9a25ac9e9'
  reverts_with: 'Ownable: caller is not the owner'
  says: changeSigner from anyone but the owner reverts
  for:
  - evidence-3
- id: hash
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  fn: getMessageHash(address,uint256,uint256,uint256,uint256)(bytes32)
  args:
  - '0x76f16bc899c459a8c5be1e2353dbcaf9a25ac9e9'
  - '0x35'
  - '0x1234567890abcdef1234567890abcdef'
  - 0
  - 1
  is: '0x4d8450db865379ea75a1aa25f4dbfe58583789d039e1253921f0d057a988fa50'
  says: the message hash covers the recipient, token id, nonce, deadline and chain id
  for:
  - what
- id: sig-other
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  data: '0x75e8986b00000000000000000000000076f16bc899c459a8c5be1e2353dbcaf9a25ac9e90000000000000000000000000000000000000000000000000000000000000035000000000000000000000000000000001234567890abcdef1234567890abcdef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041f4cf5f64621a3875077bba55c6bff79dbd84e6b6b81a348c24f282d13e459ebc4297d7e733e943d3f054647fe94135e135cf56b62b3f962e99bd312f746cbf391b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Controller: Not a valid signature'
  says: a mint signed by a key that is not the stored signer is refused
  for:
  - evidence-1
  - what
- id: sig-slot
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  data: '0x75e8986b00000000000000000000000076f16bc899c459a8c5be1e2353dbcaf9a25ac9e90000000000000000000000000000000000000000000000000000000000000035000000000000000000000000000000001234567890abcdef1234567890abcdef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041f4cf5f64621a3875077bba55c6bff79dbd84e6b6b81a348c24f282d13e459ebc4297d7e733e943d3f054647fe94135e135cf56b62b3f962e99bd312f746cbf391b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0x
  says: the same call passes when slot 1 holds the address that signed it
  for:
  - evidence-1
  - what
- id: mint-log
  logs: '0xeeeeeece1b4d9c1bd876b3e7fbe1871947c705cd'
  topic: '0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62'
  from: 26410103
  to: 26410103
  topics:
  - '0x000000000000000000000000dd233d8721f92c80fc29fe683dbd9e326207a6bf'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000076f16bc899c459a8c5be1e2353dbcaf9a25ac9e9'
  count: 1
  has: '0x0000000000000000000000000000000000000000000000000000000000000035'
  says: the real mint transferred token id 53 to the recipient
  for:
  - what
- id: real-tx
  tx: '0x22ff5a31e3c442178840e08c59758826d88ba864a6bfdf001d01c6b60e782fb3'
  to: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  ok: true
  says: the replayed transaction called this contract and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x22ff5a31e3c442178840e08c59758826d88ba864a6bfdf001d01c6b60e782fb3'
  run: today
  ok: true
  says: the recorded run of that mint succeeds today
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0x22ff5a31e3c442178840e08c59758826d88ba864a6bfdf001d01c6b60e782fb3'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the mint fails
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0x22ff5a31e3c442178840e08c59758826d88ba864a6bfdf001d01c6b60e782fb3'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at the signer keeps the mint working
  for:
  - evidence-2
- id: token-getter
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  data: '0x7b7d63d5'
  is: '0x000000000000000000000000eeeeeece1b4d9c1bd876b3e7fbe1871947c705cd'
  says: the address in storage slot 2 is the token it mints through
  for:
  - notes
- id: token-1155
  call: '0xeeeeeece1b4d9c1bd876b3e7fbe1871947c705cd'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0xd9b67a26'
  is: true
  says: the token implements ERC-1155
  for:
  - what
- id: token-uri
  call: '0xeeeeeece1b4d9c1bd876b3e7fbe1871947c705cd'
  fn: BASE_URI()(string)
  is: https://mew-mobile-energy-nft.s3.us-west-1.amazonaws.com
  says: the token's own base URI names the energy NFT
  for:
  - what
- id: token-controller
  call: '0xeeeeeece1b4d9c1bd876b3e7fbe1871947c705cd'
  fn: Controller()(address)
  is: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  says: the token's controller is this contract
  for:
  - what
- id: token-mint-other
  call: '0xeeeeeece1b4d9c1bd876b3e7fbe1871947c705cd'
  data: '0x156e29f600000000000000000000000076f16bc899c459a8c5be1e2353dbcaf9a25ac9e9000000000000000000000000000000000000000000000000000000000000003500000000000000000000000000000000000000000000000000000000000abcde'
  from: '0x76f16bc899c459a8c5be1e2353dbcaf9a25ac9e9'
  reverts_with: 'MEWEnergy: caller is not the controller'
  says: the token refuses a mint from anyone but this contract
  for:
  - what
- id: claimed
  call: '0xeeeeeece1b4d9c1bd876b3e7fbe1871947c705cd'
  fn: claimedNonces(uint256)(uint256)
  args:
  - '0x4146a0f64d25911a3fcdd817cad14b4117'
  is: 1
  says: the nonce of the replayed mint is recorded as claimed
  for:
  - notes
- id: signer-store
  bytecode: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  has: 600160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the changeSigner body reads and writes storage slot 1
  for:
  - action
  - evidence-3
- id: impl-slot
  storage: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the code is not upgradeable
  for:
  - upgradeable
- id: admin-slot
  storage: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: no-1271
  bytecode: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: mint-stub
  call: '0xdd233d8721f92c80fc29fe683dbd9e326207a6bf'
  data: '0x156e29f600000000000000000000000076f16bc899c459a8c5be1e2353dbcaf9a25ac9e9000000000000000000000000000000000000000000000000000000000000003500000000000000000000000000000000000000000000000000000000000abcde'
  from: '0xffeaea321cf9a7a606b33351073fcc92f1eac01a'
  reverts: true
  says: the other mint-like selector reverts for every caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd233d87, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code (7,458 bytes): a mint controller that mints an ERC-1155 energy token (0xeeeeeece…)
    when a signature recovers the one signer kept in storage slot 1 (signer() = 0xee1d4a72…), over a hash of recipient,
    token id, nonce, deadline and chain id; no ERC-1271 selector exists, and 0x156e29f6 reverts for every caller,
    so this is the only mint. changeSigner(address) writes slot 1 and is owner-only; the owner (0xffeaea32…) is
    a codeless account with nonce 9 and the call succeeds from it. The path is live: 4,473 transactions in the 90
    days to the block and a real mint at block 26,410,103 whose only call is this address with selector 0x75e8986b;
    the recorded runs pass today and under EIP-8151, fail with real code at the signer and pass with an EIP-7702
    delegation at it. PQ-17, INFORMATIONAL (re-rated from LOW), a migration notice: the owner must rotate the signer
    key before that account takes real code. Read from the decompilation and re-run as calls with state overrides;
    the reader read the sheet and the refuter agreed with no objection. One open question keeps it a candidate:
    whose money the 56 USDT it holds is (value.whose left empty).'
- who: "reader-56"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint recovers the signer with ECDSA and requires the address in slot 1; its replay fails only with real code at that signer, and the live owner can call changeSigner while any other caller reverts."
  claims: "6537b3da7a26f0ce515ae8c1a79a688ada9ea94295579d4fa9341e2945d34413"
related: []
---

## What happens

This contract mints an ERC-1155 energy token to a recipient on a signature from one stored signer. It recovers that signer with ECDSA and compares it with the stored address; no ERC-1271 path exists. If the signer's account takes real code, every mint is refused until the owner installs a new key.

## Evidence

- The [contract](https://etherscan.io/address/0xdd233d8721f92c80fc29fe683dbd9e326207a6bf#code) refuses a mint signed by another key and accepts the same call once its signer slot holds that key.
- A [real mint](https://etherscan.io/tx/0x22ff5a31e3c442178840e08c59758826d88ba864a6bfdf001d01c6b60e782fb3) works today; it fails with real code at the signer and works with an EIP-7702 delegation.
- The [owner](https://etherscan.io/address/0xffeaea321cf9a7a606b33351073fcc92f1eac01a) can replace the signer with changeSigner; any other caller is refused.

## Reviewer notes

### Mechanism

The mint function at selector 0x75e8986b takes (to, id, nonce, deadline, signature). It hashes abi.encodePacked(to, id, nonce, deadline, chainId), the value its getMessageHash view returns, as an EIP-191 message and recovers the signer with ECDSA; the result must equal signer(), storage slot 1 (0xee1d4a...). It then mints through the ERC-1155 at slot 2 (0xeeeeeece...), whose mint accepts only its Controller(), this address, and an unclaimed nonce. changeSigner(address) reads and writes slot 1 (one SSTORE to that slot) and is owner-only; owner() is 0xffeaea..., an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: the selector 0x1626ba7e is not in the code, so an account with code is never asked for its own signature.
- Ruled out: Not a gas case: the replayed transaction succeeds under EIP-8151 at the same limit when the signer has no code, and fails only with real code at the signer.
- Ruled out: The replay reaches this contract alone: the transaction's only call is to this address with selector 0x75e8986b, and the token it calls never looks at the signer.
- Ruled out: The other mint-like selector 0x156e29f6 reverts for every caller, so the signed function is this contract's only mint.
- Ruled out: The 56 USDT the address holds is not money this card is about; whose it is was not established, so value.whose stays empty.
- Ruled out: The path is live at the block: the header counts 4,473 transactions in the 90 days to it, the last at block 26,438,995, and a real mint by the stored signer succeeded at block 26,410,103 (real-tx).

### Questions

- Whose money is the 56 USDT the contract holds? value.whose is left empty because no check shows whose it is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
