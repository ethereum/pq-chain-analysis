---
id: contract-29b3856e-custody-wallets-fixed-signers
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
  address: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  code: bytecode
  code_url: https://etherscan.io/address/0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 90228
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000bdfeb6a59d2296a934f08304823dba172c28664a00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000038bac8a22581def8b5cb34c473ec41e1c056268faa41ea9582a91a3c2b3e08482fff33d24586d38dfdd29b45bfcd7b04acf3045f294b0f2047744c38225bb6947ef8aba9d927c9c8beabd26a749ee2c7d226ef5ab413940dcc2ef736d4774a27d00000000000000000000000000000000000000000000000000000000000000036f8288939e5520073effb355b732e83b954178c4ca8af4b6c3ca6ed8459c81806eca59810b4c27e1ba80d99860fe3a14b297b1accfad11d52c624f93530a835f11e2a2321dace5d12746ac521341679d5711c7c34ff1982c8246993687b60ab70000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 24384102
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000bdfeb6a59d2296a934f08304823dba172c28664a00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000038bac8a22581def8b5cb34c473ec41e1c056268faa41ea9582a91a3c2b3e08482fff33d24586d38dfdd29b45bfcd7b04acf3045f294b0f2047744c38225bb6947ef8aba9d927c9c8beabd26a749ee2c7d226ef5ab413940dcc2ef736d4774a27d00000000000000000000000000000000000000000000000000000000000000036f8288939e5520073effb355b732e83b954178c4ca8af4b6c3ca6ed8459c81806eca59810b4c27e1ba80d99860fe3a14b297b1accfad11d52c624f93530a835f11e2a2321dace5d12746ac521341679d5711c7c34ff1982c8246993687b60ab70000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 24384102
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-1
  - what
- id: no1271a
  selector: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: threshold
  call: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - justification
  - what
- id: owners
  call: '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  fn: getOwners()(address[])
  is:
  - '0x14033f7172664b6077045b2709b04a641c0dbe78'
  - '0x29dcd5c8f4ecb0a5700132ccfdd9c81239be2297'
  - '0x31bc9bb8109d4c99f53a43592ab8f79a3c82d825'
  - '0x7e6ef215466eeee6a0924f591d7c5fbcfa32c4b0'
  - '0xc7bfaa5ca724f6ed950b01287afddccc197466ff'
  - '0xd1beb931b6be814aa77faa181b0f9327011e97a5'
  - '0xfabd60f4633a2207538b6fdedae226bc4df084d6'
  says: the wallet stores seven owners
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1'
  is: '50000000000000000000'
  says: the wallet holds 50 ETH
  for:
  - what
- id: o1
  code: '0x14033f7172664b6077045b2709b04a641c0dbe78'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x29dcd5c8f4ecb0a5700132ccfdd9c81239be2297'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x31bc9bb8109d4c99f53a43592ab8f79a3c82d825'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x7e6ef215466eeee6a0924f591d7c5fbcfa32c4b0'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xc7bfaa5ca724f6ed950b01287afddccc197466ff'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xd1beb931b6be814aa77faa181b0f9327011e97a5'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xfabd60f4633a2207538b6fdedae226bc4df084d6'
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
  note: "tools/verify_card.py, another model, from --prepare: threshold 3 of 7 stored owners, nonce is the only SSTORE, no ERC-1271 selector; 5 owners with code leaves 2 < 3, matching PQ-17 wallet signer set."
  claims: "69916efa19bcf6b021bb71a71d93a50a9ab54726c5c19c70ed30dcc619b061a6"
related: [contract-29b3856e-wallet-owner-keys]
---

## What happens

This wallet moves its ETH only when three of its seven owners sign with ECDSA. Its owners are fixed: no function replaces one. If five owners move their accounts to real code, the ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1#code) recovers each signature with ECDSA, accepts only listed owners and cannot change them.
- None of the [seven owner accounts](https://etherscan.io/address/0x29b3856eafdb35ec8aaa5d84f0178837e2ce20a1#readContract) has code at the block.

## Reviewer notes

### Mechanism

Unverified code (5,201 bytes, same as the parent card's wallet). execute needs exactly threshold signatures (slot 1), recovers each with precompile 0x01 and requires the address to be a stored owner (mapping at slot 2); it then writes nonce+1, the only SSTORE, and calls the signed destination. No function adds, removes or replaces an owner. An owner with real code is not recovered and neither selector of ERC-1271 is in the code, so it does not count. This card covers the stored owners of this address; the forging of owner keys is the wallet-owner-keys card.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, execute's only write is the nonce.
- Ruled out: an ERC-1271 path: neither selector is present.
- Ruled out: owners already with code: all seven accounts are empty at the block.
- Ruled out: breaks by itself: the recovery gets all remaining gas, so nothing depends on the price change.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
