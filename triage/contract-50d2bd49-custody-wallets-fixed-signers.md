---
id: contract-50d2bd49-custody-wallets-fixed-signers
format: 2
title: Idle wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; owners can first send the ETH out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  code: bytecode
  code_url: https://etherscan.io/address/0x50d2bd494c929bb255fcc9942e806e5c8c92edad#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 4562482
  basis: held
activity: {}
impact: funds-locked
action: Before enough owners move their accounts to real code, have three owners sign a transfer of the ETH to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000342e31e4e929e9714cc9633cfd82f2ccff21b6244b4ed53cca52f308396e7d897a257f8471c4c3639430f1da5aa1d59929fe6eed7aa3df5cf48e17197794459bc0b577e14d1a48113bac8f74b42474c5a5eae161894ca4d2bcb60a19467a11d4900000000000000000000000000000000000000000000000000000000000000034d91b9f4e0d0732e858b6d2bd912cb672bc6c24eb73b6d0b8dad0ecd6a633f805a41930b90dcbe5dae12d59a06a9cd113b827b2878ac80ecff958b888c22599142d8f05473a24a9c1d059dc05ef2a4879191cdc2bef9161109460bf4a8eecbc80000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26442558
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000342e31e4e929e9714cc9633cfd82f2ccff21b6244b4ed53cca52f308396e7d897a257f8471c4c3639430f1da5aa1d59929fe6eed7aa3df5cf48e17197794459bc0b577e14d1a48113bac8f74b42474c5a5eae161894ca4d2bcb60a19467a11d4900000000000000000000000000000000000000000000000000000000000000034d91b9f4e0d0732e858b6d2bd912cb672bc6c24eb73b6d0b8dad0ecd6a633f805a41930b90dcbe5dae12d59a06a9cd113b827b2878ac80ecff958b888c22599142d8f05473a24a9c1d059dc05ef2a4879191cdc2bef9161109460bf4a8eecbc80000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26442558
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: recover
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must exceed the previous one and be marked in the owner mapping
    at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: loop
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: sstore
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0
  for:
  - action
- id: callseg
  bytecode: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: no1271a
  selector: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: code
  code: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  is: contract
  bytes: 5201
  says: the address runs 5,201 bytes of code, the size of the parent wallet's code
  for:
  - notes
- id: threshold
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - justification
  - what
- id: owners
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: getOwners()(address[])
  is:
  - '0x1b47351748df9b549b505d9f4d50f7dacc448bed'
  - '0x33f3cf8462a2e6743787d25576af7f3934ac2ea6'
  - '0x359813876cf9b7f31445ee942419fb9113c8fb40'
  - '0x72f4c3ff49ed6ae438a58cce6c1f475210dbed3b'
  - '0x8685450ebce184d25d9a832d5de8a49449e27143'
  - '0x8c68f4806e8c468cf15d7ee41c46e4b6650825f9'
  - '0xb55ed78c097e43b3eef42376d0184d83887d2e8f'
  says: the wallet has seven owners
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  is: '2528306999999999770624'
  says: the wallet holds 2,528.31 ETH
  for:
  - evidence-2
  - what
- id: nonce-now
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: nonce()(uint256)
  is: 2
  says: the wallet has executed two signed calls
  for:
  - evidence-2
  - what
- id: nonce-old
  call: '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  fn: nonce()(uint256)
  is: 2
  at: 25790000
  says: still two at block 25,790,000, so none in the 90 days before the block
  for:
  - evidence-2
  - what
- id: balance-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50d2bd494c929bb255fcc9942e806e5c8c92edad'
  is: '2528306999999999770624'
  at: 25790000
  says: the same balance at block 25,790,000
  for:
  - evidence-2
  - what
- id: o1
  code: '0x1b47351748df9b549b505d9f4d50f7dacc448bed'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - what
- id: o2
  code: '0x33f3cf8462a2e6743787d25576af7f3934ac2ea6'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x359813876cf9b7f31445ee942419fb9113c8fb40'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0x72f4c3ff49ed6ae438a58cce6c1f475210dbed3b'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: o5
  code: '0x8685450ebce184d25d9a832d5de8a49449e27143'
  is: empty
  says: owner 5 has no code
  for:
  - what
- id: o6
  code: '0x8c68f4806e8c468cf15d7ee41c46e4b6650825f9'
  is: empty
  says: owner 6 has no code
  for:
  - what
- id: o7
  code: '0xb55ed78c097e43b3eef42376d0184d83887d2e8f'
  is: empty
  says: owner 7 has no code
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: ecrecover loop against owner mapping (slot 2), threshold 3, no ERC-1271 selectors, no owner-change function, 2,528 ETH only exits via execute; fits PQ-17 wallet owners."
  claims: "a2d34b02ba89ca897d645dc88dd936c0e6883b13d5aaa619448689ac57599414"
related: [contract-50d2bd49-wallet-owner-keys]
---

## What happens

This wallet pays out only when three of its seven owners sign with ECDSA; no function changes them. It holds 2,528.31 ETH and has run two signed calls, none since block 25,790,000. An owner whose account takes real code stops counting, which can lock the ETH; an EIP-7702 delegation still works.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x50d2bd494c929bb255fcc9942e806e5c8c92edad) recovers each signature with ECDSA, accepts only stored owners and has no ERC-1271 path.
- [Its ETH balance](https://etherscan.io/address/0x50d2bd494c929bb255fcc9942e806e5c8c92edad) and the call count are unchanged since block 25,790,000; no owner has code today.

## Reviewer notes

### Mechanism

Same code as the parent wallet. execute requires threshold (slot 1) signatures, recovers each with ecrecover, and needs the recovered address above the previous one and set in the owner mapping at slot 2; it then writes nonce+1 and calls the signed destination. The dispatcher has no function that changes owners or the threshold, no delegatecall, and neither ERC-1271 selector. The only ETH exit is execute.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. Every one of the 3 payments this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a direct path for an owner: the dispatcher has no function other than execute and getters.
- Ruled out: an ERC-1271 or code-size path for owners with code: neither selector is present.
- Ruled out: owners already with code: all seven are empty at the block.
- Ruled out: breaks by itself: ecrecover gets all remaining gas, no fixed amount.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
