---
id: contract-412a579d-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its LINK if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the LINK to a
  new wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x412a579d2a25ebf21cb2337dd20286644e1f66bc#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 412709
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000033dfc2f7064b801b5404fa44eb312c8eb70171da0328d1e47a9bd5025bddad7545de99d6663567eef789a662e6594145bf3a805a466c05f1d404b3ad7004238671e83f910522d9a76aad7c6f68f4146bb49c6b6dbdb44cdb22ccdc4bdf1b66fae000000000000000000000000000000000000000000000000000000000000000329b5c9345f0c5541577daac39e630df1307be7b33087d44940b15ad6bfcd005b6fe7c5761b29957a4003ba6e221c8bfc57ae9424899ae3ca8410061532f8a77911bbb06622d7fade38b61ae6911431caed72ab064da5e556fbe76d6f035d9f000000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000048c27395000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 23919578
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000033dfc2f7064b801b5404fa44eb312c8eb70171da0328d1e47a9bd5025bddad7545de99d6663567eef789a662e6594145bf3a805a466c05f1d404b3ad7004238671e83f910522d9a76aad7c6f68f4146bb49c6b6dbdb44cdb22ccdc4bdf1b66fae000000000000000000000000000000000000000000000000000000000000000329b5c9345f0c5541577daac39e630df1307be7b33087d44940b15ad6bfcd005b6fe7c5761b29957a4003ba6e221c8bfc57ae9424899ae3ca8410061532f8a77911bbb06622d7fade38b61ae6911431caed72ab064da5e556fbe76d6f035d9f000000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000048c27395000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 23919578
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - what
- id: recover
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - justification
  - what
- id: callseg
  bytecode: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
- id: threshold
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: getOwners()(address[])
  is:
  - '0x39395224263e37663f0674075addbc732ca4b8f1'
  - '0x3cfab2fc78ad6cc5583f1bf94aa652d2da95a5cd'
  - '0x3f5757237370e3ad07465406c426b4bc5376a832'
  - '0x635d1a5c9f4562970e17b2c9ccf95df90f0ebe60'
  - '0x66785da59f415f6e2db28c044e49066858eeb23f'
  - '0x6f6c4d9376eea0bcad19b1055f7a0a5c41b6f940'
  - '0x8eee6cc720b466f8193b2c1d7ba3ea5a556f4906'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  is: '45000001600000000000000'
  says: the wallet holds 45,000 LINK
  for:
  - what
- id: no1271a
  selector: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: o1
  code: '0x39395224263e37663f0674075addbc732ca4b8f1'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x3cfab2fc78ad6cc5583f1bf94aa652d2da95a5cd'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x3f5757237370e3ad07465406c426b4bc5376a832'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x635d1a5c9f4562970e17b2c9ccf95df90f0ebe60'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0x66785da59f415f6e2db28c044e49066858eeb23f'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0x6f6c4d9376eea0bcad19b1055f7a0a5c41b6f940'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0x8eee6cc720b466f8193b2c1d7ba3ea5a556f4906'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
- id: nonce
  call: '0x412a579d2a25ebf21cb2337dd20286644e1f66bc'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owners fixed (only storage write is nonce), ecrecover-only with no ERC-1271 selector, threshold 3 of 7 owners without code; fits PQ-17 and the PQ-12 sibling is a different issue."
  claims: "468849805ebdcedb999eb81776afed052ada96ddc043033357fbfe1e73dd7ccd"
related: [contract-412a579d-wallet-owner-keys]
---

## What happens

This wallet moves its LINK only when three of its seven owners sign with ECDSA. Its owners are fixed: no function changes them. If five owners move their accounts to real code, the funds are locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x412a579d2a25ebf21cb2337dd20286644e1f66bc#code) recovers each signature with ECDSA, accepts only listed owners and needs three of seven.
- [The wallet's owner list](https://etherscan.io/address/0x412a579d2a25ebf21cb2337dd20286644e1f66bc#readContract) names seven accounts, and none has code at the block.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (3), recovers each with the ecrecover precompile, requires each recovered address above the previous and listed in the owner mapping (slot 2), then writes nonce+1 and calls the signed destination. Same code as the wallet's PQ-12 sibling card; this card covers only owners who move to real code: ecrecover then returns nothing for them and no ERC-1271 path exists, so with five of seven gone fewer than three signatures remain possible.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: ERC-1271 path for owners with code: neither isValidSignature selector is present.
- Ruled out: a way to replace owners: eleven selectors, only getters and execute; execute writes only the nonce.
- Ruled out: forging owner keys with a quantum computer: filed as the wallet's own quantum-exposure card, not repeated here.
- Ruled out: no ETH held: the funds at risk are the LINK balance read above.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
