---
id: contract-60f87bf6-rotate-signer-before-migrating
format: 2
title: Gas station master key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop if the master key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60f87bf632db1abef2694659c2a73795e715a957'
  code: bytecode
  code_url: https://etherscan.io/address/0x60f87bf632db1abef2694659c2a73795e715a957#code
  proxy_of: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  copies: 2
  family: e8d20c07dca6c3abc6ba66c1fe4afb7d
  upgradeable: 'yes'
  admin: '0x4074e2b13c6a3474a4b6d588ae1a98b6baf99495'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new master key with setMasterKey before the current key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: msg
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 33600081815260016020908152604080832054905192938493610278939192910160609290921b6bffffffffffffffffffffffff19168252601482015260340190565b6040516020818303038152906040528051906020012090506102d06102ca827f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the code hashes the caller with its nonce from a mapping and adds the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 5b6000546001600160a01b03908116911614939250505056
  says: the recovered address is compared with the address stored in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: sigfail
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 5b61040481610235565b6104605760405162461bcd60e51b815260206004820152602760248201527f47617353746174696f6e3a205349474e41545552455f56414c49444154494f4e
  says: 'the payout function reverts with GasStation: SIGNATURE_VALIDATION_FAILED when the check fails'
  for:
  - what
- id: pay
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 516001600160a01b03166108fc8483815181106104a4576104a4610dda565b60200260200101519081150290604051600060405180830381858888f1
  says: the payout function sends each listed amount of ETH to each listed address with a 2,300-gas transfer
  for:
  - what
- id: pay-sel
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 63916147ad146101a057
  says: the dispatcher routes selector 0x916147ad to the payout function
  for:
  - what
- id: masterkey
  storage: '0x60f87bf632db1abef2694659c2a73795e715a957'
  slot: '0x0'
  is: '0x0000000000000000000000007a6ea762059205d4741ca86e3a29c15e7c3cf927'
  says: slot 0 holds 0x7a6ea762059205d4741ca86e3a29c15e7c3cf927 at the block
  for:
  - evidence-1
  - what
- id: masterkey-call
  call: '0x60f87bf632db1abef2694659c2a73795e715a957'
  fn: masterKey()(address)
  is: '0x7a6eA762059205d4741cA86E3a29c15E7C3cF927'
  says: masterKey() returns 0x7a6ea762059205d4741ca86e3a29c15e7c3cf927
  for:
  - notes
- id: key-eoa
  code: '0x7a6ea762059205d4741ca86e3a29c15e7c3cf927'
  is: empty
  says: the master key account has no code at the block
  for:
  - notes
- id: key-nonce
  nonce: '0x7a6ea762059205d4741ca86e3a29c15e7c3cf927'
  is: 0
  says: the master key account has sent no transaction
  for:
  - notes
- id: junk
  call: '0x60f87bf632db1abef2694659c2a73795e715a957'
  fn: verifyAddressSigner(bytes)(bool)
  args:
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  reverts_with: 'ECDSA: invalid signature'
  says: verifyAddressSigner reverts on a junk 65-byte signature
  for:
  - notes
- id: setter
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 5b6102f06107e9565b600054604080516001600160a01b03928316815291831660208301527ffc735cdc3f219d42ef387b88f541b27687ea2c11ad98bc1085764fb4491665c5910160405180910390a1600080546001600160a01b0319166001600160a01b039290921691909117905556
  says: a function runs the owner check, emits an event with the old and new address and writes a new address to
    slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  bytecode: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  has: 63457dd8b31461011c57
  says: the dispatcher has selector 0x457dd8b3, setMasterKey(address)
  for:
  - action
  - evidence-2
- id: owner
  call: '0x60f87bf632db1abef2694659c2a73795e715a957'
  fn: owner()(address)
  is: '0x44045fD5D3840FeC51b76fB6a87cBCDA735A8629'
  says: owner() returns 0x44045fd5d3840fec51b76fb6a87cbcda735a8629
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x44045fd5d3840fec51b76fb6a87cbcda735a8629'
  is: 461
  says: the owner account has sent 461 transactions
  for:
  - action
- id: rotate-now
  call: '0x60f87bf632db1abef2694659c2a73795e715a957'
  from: '0x44045fd5d3840fec51b76fb6a87cbcda735a8629'
  data: '0x457dd8b30000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: setMasterKey called by the owner does not revert at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0x60f87bf632db1abef2694659c2a73795e715a957'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x457dd8b30000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setMasterKey called by another account reverts with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60f87bf632db1abef2694659c2a73795e715a957'
  is: '24865078308891'
  says: the address holds 0.0000249 ETH
  for:
  - what
- id: used
  tx: '0x6a4b22c3c7900c5a12879c4c540e0f518b91411e639d404dfd94070c6ae0f08b'
  to: '0x60f87bf632db1abef2694659c2a73795e715a957'
  ok: true
  says: a past transaction called this address and succeeded
  for:
  - notes
- id: sender-nonce
  call: '0x60f87bf632db1abef2694659c2a73795e715a957'
  fn: walletNonces(address)(uint256)
  args:
  - '0x39d3f3c2e779d8da49f469f4ec2b5e35f1e2ab3f'
  is: '32'
  says: walletNonces of that transaction's sender is 32
  for:
  - notes
- id: no-1271
  selector: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0xfb96196ce85b51b7f5d8969317d368ec938b6927'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
- id: admin
  storage: '0x60f87bf632db1abef2694659c2a73795e715a957'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004074e2b13c6a3474a4b6d588ae1a98b6baf99495'
  says: the EIP-1967 admin slot holds 0x4074e2b13c6a3474a4b6d588ae1a98b6baf99495
  for:
  - notes
- id: admin-owner
  call: '0x4074e2b13c6a3474a4b6d588ae1a98b6baf99495'
  fn: owner()(address)
  is: '0x6E78b09674f04626Afc6662BC2fb6966Bb03F8F6'
  says: the proxy admin's owner() returns 0x6e78b09674f04626afc6662bc2fb6966bb03f8f6
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60f87bf6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: gas station payouts need one stored master key;
    the owner can replace it with setMasterKey today. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the only FAIL text in the brief is the revert string SIGNATURE_VALIDATION_FAILED inside a passing check. A migration notice at INFORMATIONAL."
  claims: "e42bfc73aa8f8c4229a4e6c240052569f3f629172b3e2b84c1499ff8f2044224"
related: []
---

## What happens

This contract pays its ETH to addresses a caller lists when one stored master key signed for that caller with ECDSA. If that key's account moves to real code, payouts stop until the owner sets a new key; an EIP-7702 delegation keeps working. It holds 0.000025 ETH and had no calls in 90 days.

## Evidence

- The [code](https://etherscan.io/address/0x60f87bf632db1abef2694659c2a73795e715a957#code) checks that master key 0x7a6ea762059205d4741ca86e3a29c15e7c3cf927 signed the caller's address and nonce.
- Owner 0x44045fd5d3840fec51b76fb6a87cbcda735a8629 can replace the master key through setMasterKey in the [code](https://etherscan.io/address/0x60f87bf632db1abef2694659c2a73795e715a957#code).

## Reviewer notes

### Mechanism

Unverified code behind an EIP-1967 proxy (implementation 0xfb96196ce85b51b7f5d8969317d368ec938b6927), read from its disassembly; a decompiler was used only as a lead. Selector 0x916147ad (address[] recipients, uint256[] amounts, bytes signature) requires equal lengths, then verifyAddressSigner: it hashes the caller and walletNonces[caller], adds the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA (the precompile gets all remaining gas) and compares the result with the master key in slot 0, reverting with GasStation: SIGNATURE_VALIDATION_FAILED otherwise. It then sends each amount with a 2,300-gas transfer and increments the caller's nonce. One key gates the path. setMasterKey (0x457dd8b3) checks the caller against the OpenZeppelin Ownable owner (ERC-7201 slot 0x9016d0...9300), emits an event and writes slot 0. At the block the master key 0x7a6ea762059205d4741ca86e3a29c15e7c3cf927 has no code and nonce 0; the owner 0x44045fd5d3840fec51b76fb6a87cbcda735a8629 has no code and nonce 461, and an eth_call of setMasterKey from it succeeds. The proxy admin 0x4074e2b13c6a3474a4b6d588ae1a98b6baf99495 (owner 0x6e78b09674f04626afc6662bc2fb6966bb03f8f6, an account with no code) can also upgrade the code. The owner can withdraw ETH (drainETH) and tokens (drainBalance) directly. Earlier use: transaction 0x6a4b22c3c7900c5a12879c4c540e0f518b91411e639d404dfd94070c6ae0f08b called it, and its sender's nonce here is 32.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the implementation, so the contract neither asks a signer with code nor answers ERC-1271 for anyone; no contract can rely on such an answer from here.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile gets all remaining gas (GAS before STATICCALL).
- Ruled out: an unset key: the master key is set at the block, and a junk 65-byte signature reverts with ECDSA: invalid signature.
- Ruled out: a rated issue under EIP-8151 alone: no replay is listed for this code, and the recovery forwards all gas; the 2,300-gas payouts go to recipients, not to the signer.
- Ruled out: a closed path: the payout function has no pause or owner gate, and the owner can set a new key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
