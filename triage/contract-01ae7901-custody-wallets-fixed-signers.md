---
id: contract-01ae7901-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the ETH to a
  new wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  code: bytecode
  code_url: https://etherscan.io/address/0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 3067752
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000037b7c436f5e377a13db11971b0cd945e044929e73799cf40f074967939e494321b2946c8dd8ab451bc8928efb3423381641a068662bd12f1cc88bc1791b4ede98e1f5b231f280828e1c0da56c6b1f3aa8e4f516cb7a8fda27306bc861573d803200000000000000000000000000000000000000000000000000000000000000036072732b99382359b6353069f196c586afbbafec20650a212aa58e3ba0ffa637429748be5f0d8c4c1be3c33bc49d17016c96bcc8231388456c722b5f8458f57042de1eadcb95c6dc7e37a29a106ea41e108cfad369870ab2310187e6f94c53b00000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 24991824
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000037b7c436f5e377a13db11971b0cd945e044929e73799cf40f074967939e494321b2946c8dd8ab451bc8928efb3423381641a068662bd12f1cc88bc1791b4ede98e1f5b231f280828e1c0da56c6b1f3aa8e4f516cb7a8fda27306bc861573d803200000000000000000000000000000000000000000000000000000000000000036072732b99382359b6353069f196c586afbbafec20650a212aa58e3ba0ffa637429748be5f0d8c4c1be3c33bc49d17016c96bcc8231388456c722b5f8458f57042de1eadcb95c6dc7e37a29a106ea41e108cfad369870ab2310187e6f94c53b00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 24991824
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors, ten of them getters, and sends anything else to the fallback
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must be above the previous one and listed in the owner mapping,
    else revert
  for:
  - evidence-1
  - justification
  - what
- id: lencheck
  bytecode: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - what
- id: callseg
  bytecode: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: sstore
  bytecode: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0
  for:
  - what
- id: noadd
  selector: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: addOwner(address)
  absent: true
  says: no function adds an owner
  for:
  - action
  - evidence-1
  - what
- id: nothr
  selector: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: changeThreshold(uint256)
  absent: true
  says: no function changes the threshold
  for:
  - what
- id: no1271a
  selector: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: getOwners()(address[])
  is:
  - '0x17d51dd12de9efcf07cbef5624905de207efdc67'
  - '0x31852946c265249bcd81da00e630b2a66c63ca2c'
  - '0x44f61b87917dff43735733f2522d9dc007dd3c20'
  - '0x7e7a2854f9e412fc2e8f338704dfd8e955ab9526'
  - '0xc4e43a41a5fad7698e4f893eb11379b2a2edb29f'
  - '0xcb6d334325885771c4a8dcf2790a8e57c322024d'
  - '0xcf78226837e89a88dcd62940aa06ad3e08d80cb2'
  says: the wallet has seven owners
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  is: '1700000000000000000000'
  says: the wallet holds 1,700 ETH
  for:
  - what
- id: nonce-now
  call: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: nonce()(uint256)
  is: 1
  says: the wallet's signed-transfer counter is 1
  for:
  - what
- id: nonce-25m
  call: '0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4'
  fn: nonce()(uint256)
  at: 25000000
  is: 1
  says: the counter was already 1 at block 25,000,000
  for:
  - what
- id: o1
  code: '0x17d51dd12de9efcf07cbef5624905de207efdc67'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x31852946c265249bcd81da00e630b2a66c63ca2c'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x44f61b87917dff43735733f2522d9dc007dd3c20'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x7e7a2854f9e412fc2e8f338704dfd8e955ab9526'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xc4e43a41a5fad7698e4f893eb11379b2a2edb29f'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xcb6d334325885771c4a8dcf2790a8e57c322024d'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xcf78226837e89a88dcd62940aa06ad3e08d80cb2'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show seven fixed ecrecover owners, threshold 3, no owner-changing function or ERC-1271; five migrating leaves two (<3), locking 1,700 ETH; fits PQ-17 INFORMATIONAL."
  claims: "a542eefe51866426255558bdacc6cbb30732009e10eea5a153ba19cd7501c28b"
related: [contract-01ae7901-wallet-owner-keys]
---

## What happens

This wallet moves its ETH only when three of its seven owners sign with ECDSA. No function changes the owners. If five owners move to real code, its 1,700 ETH is locked; an EIP-7702 delegation keeps working. Its counter is 1 at blocks 25,000,000 and 26,438,999.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4#code) recovers each signature with ECDSA, accepts only listed owners, needs three of seven and cannot change them.
- [Its owners](https://etherscan.io/address/0x01ae79014ae6a79b692cb47173d4f8b9d84de7c4#readContract) are all accounts without code at the block.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (slot 1) and hashes the call under the stored domain separator with the nonce (slot 0). Each signature goes to the ecrecover precompile with all gas; the recovered address must exceed the previous one and be marked in the owner mapping (slot 2), else revert. Then the nonce is written and the signed destination is called with the signed value and data. The runtime has eleven selectors, ten getters; nothing writes owners or threshold. Same code hash as the parent card's wallet (0xde6740cf...); this address has its own owners, 1,700 ETH and a counter of 1.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a way to replace owners or upgrade: no add or threshold setter, no delegatecall.
- Ruled out: a direct path: execute needs the signatures whoever calls it.
- Ruled out: owners already with code: all seven accounts are empty at the block.
- Ruled out: forged owner keys by a quantum computer: a separate PQ-12 matter, not claimed here.
- Ruled out: not in use: it holds 1,700 ETH and has run one signed transfer; whether it was called in the last 90 days is not read here.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
