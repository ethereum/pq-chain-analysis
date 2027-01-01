---
id: contract-1a9e0ed0-custody-wallets-fixed-signers
format: 2
title: Wallet with seven fixed owners locks its ETH if five move accounts to real code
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
  address: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 2526384
  basis: held
activity: {}
impact: funds-locked
action: Before five owners move their accounts to real code, have three owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b96200000000000000000000000000000000000000000000002086ac3510526000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000339b9857a524746799983676f620356f808055eaf315f7bfca756ee89427366361223c17b257e31ad1ac59aabfea7ea879a9a17c904e4b5bf9d7c542ad576c6d3a6ae937a1c66011003796484d91e7da9c6e3c55ec289813673920b3b22c5457e000000000000000000000000000000000000000000000000000000000000000345e86d2c686407da192b14a0bd91d6503b9cb3292d8d58f70d54a05758101efb28533faf7400dfe37bf22bf7de164743f371f5c7af16678b43021c9c47dc8a110a3c35fab824f33021fac9d9d8cef524de905d617533e1e224c9f0012884fe680000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26577841
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b96200000000000000000000000000000000000000000000002086ac3510526000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000339b9857a524746799983676f620356f808055eaf315f7bfca756ee89427366361223c17b257e31ad1ac59aabfea7ea879a9a17c904e4b5bf9d7c542ad576c6d3a6ae937a1c66011003796484d91e7da9c6e3c55ec289813673920b3b22c5457e000000000000000000000000000000000000000000000000000000000000000345e86d2c686407da192b14a0bd91d6503b9cb3292d8d58f70d54a05758101efb28533faf7400dfe37bf22bf7de164743f371f5c7af16678b43021c9c47dc8a110a3c35fab824f33021fac9d9d8cef524de905d617533e1e224c9f0012884fe680000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26577841
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: lencheck
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - notes
- id: loop
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - what
- id: callseg
  bytecode: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: selgetowners
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - what
- id: selisowner
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - notes
- id: no1271a
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-2
  - what
- id: no1271b
  selector: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed at this address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: getOwners()(address[])
  is:
  - '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  - '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  - '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  - '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  - '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  - '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  - '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  says: the wallet stores seven owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-early
  call: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  fn: nonce()(uint256)
  at: 25790000
  is: 1
  says: the count was already one before the last 90 days, so no execute ran in them
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  is: '1399999867683246800000'
  says: the wallet holds 1,400 ETH
  for:
  - what
- id: balance-early
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  at: 26000000
  is: '1399999867683246800000'
  says: the same 1,400 ETH sat in it at an earlier block
  for:
  - notes
- id: o1
  code: '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  is: empty
  says: owner 1 has no real code
  for:
  - evidence-3
- id: n1
  nonce: '0x0ac437bc2bff86434225b5cff4bc6f85222f0b2e'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - evidence-3
- id: o2
  code: '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  is: empty
  says: owner 2 has no real code
  for:
  - evidence-3
- id: n2
  nonce: '0x104504f245d4dbc18124b99b27ae9fd8b75a31fa'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - evidence-3
- id: o3
  code: '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  is: empty
  says: owner 3 has no real code
  for:
  - evidence-3
- id: n3
  nonce: '0x5f9770ed53880378c3ecbba8e4625d6aa6c983a6'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - evidence-3
- id: o4
  code: '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  is: empty
  says: owner 4 has no real code
  for:
  - evidence-3
- id: n4
  nonce: '0x6587fe4100f1386d8daed01301f3adf2a16a43fc'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - evidence-3
- id: o5
  code: '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  is: empty
  says: owner 5 has no real code
  for:
  - evidence-3
- id: n5
  nonce: '0x70543410a69dd9ed94e2b6f7955a6ac333897568'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - evidence-3
- id: o6
  code: '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  is: empty
  says: owner 6 has no real code
  for:
  - evidence-3
- id: n6
  nonce: '0xab1b4d2f8c6c6cf3b263c8a54c8ece16dff8bdcf'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - evidence-3
- id: o7
  code: '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  is: empty
  says: owner 7 has no real code
  for:
  - evidence-3
- id: n7
  nonce: '0xe230a1f9e9ed1988c69ef4ebb76ffcaf25f510d3'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - evidence-3
- id: codehash
  code: '0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e'
  is: contract
  bytes: 5201
  says: the address holds 5,201 bytes of code, the size of the filed wallet's code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The owners can name an executor or allow any sender. The executor can call the three signing wallets to vouch before execute in the same transaction. The code check concerns the destination, not the owners."
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief checks show 3-of-7 ECDSA owners fixed in storage, no owner change or ERC-1271 path, only nonce written, owners without code; fits PQ-17 and differs from the PQ-12 card."
  claims: "6a0d3641ed85cd1ff870fcdb7dd9b4f0640cf064c5a188286b3eb18f8c35d718"
related: [contract-1a9e0ed0-wallet-owner-keys]
---

## What happens

This wallet moves its 1,400 ETH only when three of its seven fixed owners sign with ECDSA. No function replaces an owner. If five owners move their accounts to real code, the ETH is locked; an EIP-7702 delegation keeps working. One execute has ever run, none in the last 90 days.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code) recovers each signature with ECDSA, accepts only stored owners and needs three of seven.
- [The same code](https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#code) never asks an owner's account through ERC-1271, and only the nonce is ever written.
- [The seven owner accounts](https://etherscan.io/address/0x1a9e0ed039cd9f2f2fc972a714325e42b12d9c8e#readContract) have no code and have sent no transaction at the block.

## Reviewer notes

### Mechanism

execute takes exactly threshold signatures (slot 1), recovers each with precompile 0x01 and requires each recovered address, increasing, to be marked in the owner mapping (slot 2). The only SSTORE writes nonce+1, then it calls the signed destination with the signed value. No owner change, upgrade or ERC-1271 path, so owners whose accounts hold real code stop recovering and, with five of seven gone, fewer than three signatures remain possible. Bytecode only; decompiler not used.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. Both payments this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner-change or upgrade path: eleven selectors, execute writes only the nonce.
- Ruled out: a check of an owner's account through ERC-1271: neither selector is in the code.
- Ruled out: owners already with real code: all seven accounts are empty with nonce 0 at the block (presumed live).
- Ruled out: forging owner keys with a quantum computer: the separate PQ-12 card of this address covers it, not this notice.
- Ruled out: other copies (621 more addresses) are their own cards; this one has its own seven owners and 1,400 ETH.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
