---
id: contract-e99127b5-custody-wallets-fixed-signers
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
  address: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  code: bytecode
  code_url: https://etherscan.io/address/0xe99127b5f02e4840c02688d3bba4cb051bcdd47d#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 176631
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a9f41599b25a07f3296a617e4d085061575cd706000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003f9fff80e3ae715157371a649349083ae2d4b81d403bfcb87a2f506671a181366baabadb939a7a59e0803e22ea483eeabad0c3040fe604b4ef1dfed3223c8988b38cb22b2c5e0a4dd2f9d7bb242a09c7500722db53117ba9ee993049ba4142ed100000000000000000000000000000000000000000000000000000000000000033e9b62b51d07257922abee13a4d5e44f3f684e0580e7055bc20c11ca78aa0b5b36c34567eb330ac02cda56c7c6642d0fc091e90ce9b19df708bed39a25adc7ea4c92d3b39d163fbae3934508229f6cab41d888cd9e94506fe4dcae406cbc6d3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 23918206
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a9f41599b25a07f3296a617e4d085061575cd706000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003f9fff80e3ae715157371a649349083ae2d4b81d403bfcb87a2f506671a181366baabadb939a7a59e0803e22ea483eeabad0c3040fe604b4ef1dfed3223c8988b38cb22b2c5e0a4dd2f9d7bb242a09c7500722db53117ba9ee993049ba4142ed100000000000000000000000000000000000000000000000000000000000000033e9b62b51d07257922abee13a4d5e44f3f684e0580e7055bc20c11ca78aa0b5b36c34567eb330ac02cda56c7c6642d0fc091e90ce9b19df708bed39a25adc7ea4c92d3b39d163fbae3934508229f6cab41d888cd9e94506fe4dcae406cbc6d3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 23918206
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: loop
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must exceed the previous one and be marked in the owner mapping
    at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0
  for:
  - action
  - justification
  - what
- id: callseg
  bytecode: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
- id: no1271a
  selector: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - justification
  - what
- id: owners
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: getOwners()(address[])
  is:
  - '0x142aca3ce212d0748bd173140bb1ecfb5be5f488'
  - '0x4809878a723c530a64e94e2b125edce84bd384e0'
  - '0x6d14a0e6774e50f62ac1b52004c09b741c491f0e'
  - '0x84ee66e11c48f6a8a5640689bb6f2be76df0791d'
  - '0xb43797b54e8c468d09a60e81062552c4e201abdf'
  - '0xb511a0c3d5c0a92caf62e936c98d72036899e17f'
  - '0xf42e41f73d97f43965bf3b568d323192c5194d01'
  says: the wallet has seven owners
  for:
  - evidence-2
  - what
- id: nonce
  call: '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  fn: nonce()(uint256)
  is: 1
  says: the wallet has executed one signed transfer
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe99127b5f02e4840c02688d3bba4cb051bcdd47d'
  is: '97880300000000000000'
  says: the wallet holds 97.88 ETH
  for:
  - what
- id: o1
  code: '0x142aca3ce212d0748bd173140bb1ecfb5be5f488'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x4809878a723c530a64e94e2b125edce84bd384e0'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x6d14a0e6774e50f62ac1b52004c09b741c491f0e'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x84ee66e11c48f6a8a5640689bb6f2be76df0791d'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xb43797b54e8c468d09a60e81062552c4e201abdf'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xb511a0c3d5c0a92caf62e936c98d72036899e17f'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xf42e41f73d97f43965bf3b568d323192c5194d01'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show threshold 3 of 7 ECDSA owners with no code, no ERC-1271 and only a nonce write, so five owners taking code locks the 97.88 ETH; PQ-17 fits a fixed wallet owner set."
  claims: "e26047b74f09d7853583d352b18c40ee59fea91f6a2c324d9fb17c798a982775"
related: [contract-e99127b5-wallet-owner-keys]
---

## What happens

This wallet holds 97.88 ETH and moves it only when three of its seven owners sign with ECDSA. No function changes the owners. If five owners move to real code, the ETH is locked; a delegation keeps working.

## Evidence

- The wallet's [code](https://etherscan.io/address/0xe99127b5f02e4840c02688d3bba4cb051bcdd47d#code) recovers each signature with ECDSA and accepts only listed owners.
- Its [owner list](https://etherscan.io/address/0xe99127b5f02e4840c02688d3bba4cb051bcdd47d#readContract) shows seven accounts, none with code today.

## Reviewer notes

### Mechanism

execute requires threshold signatures (3 at the block), recovers each with the ecrecover precompile with all gas, requires each recovered address to be above the previous and listed as owner, then writes nonce+1 and calls the signed destination. The only storage write is the nonce; no delegatecall; no ERC-1271 selector. Same runtime code hash as the filed card's wallet (0xde6740cf...); owners, holdings and nonce here are this address's own.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: owner or code replacement: the dispatcher has no setter and the only write is the nonce.
- Ruled out: ERC-1271 path: neither selector is in the code.
- Ruled out: owners already with code: all seven are empty at the block.
- Ruled out: forged owner keys by a quantum attacker (PQ-12): a separate issue, not this card.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
