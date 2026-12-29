---
id: contract-f0b90ad9-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the ETH.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  code: bytecode
  code_url: https://etherscan.io/address/0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 20032
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000fd81a9e746e4582fc7fdba79a801307b1640258500000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003e738456d3de41aae2062fff3f25578df90a3ce4f8851891750a67bae980c06a11ba943cf676802cd53be2feb174d10977bbc345dcfe7e8e3d5b8ac7651d3cd9e1c3b2047844101e3b675690af817a100e95a305d3b7fb5ef342c5a334a86a8ce00000000000000000000000000000000000000000000000000000000000000034af3b3734dcb4f032bc919193a6a7d3cfef7c3f1fad570403394c615e03745595126617824ebadd77f945824d7d9725afbb8b11d9a953bb498f5570121830ed95f96b67bab47d1bf8784f61cb456055d4e2247682218574008e8a7d28b708dcc0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 24432963
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000fd81a9e746e4582fc7fdba79a801307b1640258500000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003e738456d3de41aae2062fff3f25578df90a3ce4f8851891750a67bae980c06a11ba943cf676802cd53be2feb174d10977bbc345dcfe7e8e3d5b8ac7651d3cd9e1c3b2047844101e3b675690af817a100e95a305d3b7fb5ef342c5a334a86a8ce00000000000000000000000000000000000000000000000000000000000000034af3b3734dcb4f032bc919193a6a7d3cfef7c3f1fad570403394c615e03745595126617824ebadd77f945824d7d9725afbb8b11d9a953bb498f5570121830ed95f96b67bab47d1bf8784f61cb456055d4e2247682218574008e8a7d28b708dcc0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 24432963
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: fallback
  bytecode: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: loop
  bytecode: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must exceed the previous one and be marked in the owner mapping
    at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0
  for:
  - action
  - what
- id: callseg
  bytecode: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: no1271a
  selector: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  fn: getOwners()(address[])
  is:
  - '0x0d16c3de1d11d57b6ed3c49dcffe7d15ed9f52bb'
  - '0x1f8b3bbbe540dc5fbfb3e4cc8e0c4fca2b1b44b7'
  - '0x49011662fdaeded854babb7078b72df8181a11a8'
  - '0x8e81d92a8c69066c998fa8c11089285413fcce25'
  - '0xa65731c4e529c08e41d266002c6a477e5aec1106'
  - '0xb2a947ece56e91aabca617e2dc37cd304dc113d2'
  - '0xe95eade7501855af3be3f8b670e0dae569c8e82a'
  says: the wallet has seven owners
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff'
  is: '11100600000000000000'
  says: the wallet holds 11.1006 ETH
  for:
  - evidence-2
  - what
- id: o1
  code: '0x0d16c3de1d11d57b6ed3c49dcffe7d15ed9f52bb'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x1f8b3bbbe540dc5fbfb3e4cc8e0c4fca2b1b44b7'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x49011662fdaeded854babb7078b72df8181a11a8'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x8e81d92a8c69066c998fa8c11089285413fcce25'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xa65731c4e529c08e41d266002c6a477e5aec1106'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xb2a947ece56e91aabca617e2dc37cd304dc113d2'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xe95eade7501855af3be3f8b670e0dae569c8e82a'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show 3-of-7 ecrecover owners (threshold 3, no ERC-1271, no delegatecall, no setter), 11.1 ETH, all owners codeless; PQ-17 fixed signer set, INFORMATIONAL."
  claims: "cd3dacb45c716c2a3b6d2361ce920c01b57d5448d3e9617cc91a9c0000d2e608"
related: [contract-f0b90ad9-wallet-owner-keys]
---

## What happens

This wallet moves ETH only when three of its seven owners sign with ECDSA; it holds 11.1 ETH. Its owners are fixed: no function replaces one. An owner whose account takes real code stops counting, so if five do, the ETH is locked; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff#code) recovers each signature with ECDSA, accepts only listed owners and needs three of seven.
- None of the seven owner accounts has code today, and [the wallet](https://etherscan.io/address/0xf0b90ad9ff99cb3e2dde691a2c25317ed31bcaff) holds 11.1 ETH.

## Reviewer notes

### Mechanism

execute requires threshold signatures (slot 1), recovers each with the ecrecover precompile with all remaining gas, requires ascending recovered addresses each marked in the owner mapping (slot 2), then writes nonce+1 and calls the signed destination with the signed value and data. Neither ERC-1271 selector is in the code. Eleven selectors: ten getters and execute; no delegatecall. Same code hash as the parent card's wallet (0xde6740cf...), but other owners and 11.1 ETH.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a way to replace owners or upgrade: eleven functions, ten getters; execute writes only the nonce.
- Ruled out: an ERC-1271 path for owners with code: neither selector is present.
- Ruled out: owners already with code: all seven accounts are empty at the block.
- Ruled out: the quantum exposure of the same owner keys is the separate PQ-12 card for this address; not repeated here.
- Ruled out: copies: 621 more addresses run this code; this card is this address alone.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
