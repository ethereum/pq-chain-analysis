---
id: contract-846aec1b-custody-wallets-fixed-signers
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
  address: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  code: bytecode
  code_url: https://etherscan.io/address/0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 39070
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the LINK to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000346278ea4c325263d0861e3c85a80faec2d26badffb20c9c85f1fa752efa855a9e5eb6ad871d7aa70ad0eb9bad07d8ff77c75ca1d2aa4753dce24a19efe772e2a7daa1e63df75c96a23a676fecf8b048f7ebd9a5c8962d0c9ed5a899f0060e51a000000000000000000000000000000000000000000000000000000000000000333dd66582db6f2cd8efe7d579f304f714f811cb4825db7ddb2fcbeb86b0c00807d8fd01fb2bc3615cbe7ef5c8850f2dac58f96cd537fca49d6dd07ab63ee7cca0b46f2eaec3ff92862acfc96a239841bf6d542e88562fd7985e72f6f3d80ca9a0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a00000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26385606
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000346278ea4c325263d0861e3c85a80faec2d26badffb20c9c85f1fa752efa855a9e5eb6ad871d7aa70ad0eb9bad07d8ff77c75ca1d2aa4753dce24a19efe772e2a7daa1e63df75c96a23a676fecf8b048f7ebd9a5c8962d0c9ed5a899f0060e51a000000000000000000000000000000000000000000000000000000000000000333dd66582db6f2cd8efe7d579f304f714f811cb4825db7ddb2fcbeb86b0c00807d8fd01fb2bc3615cbe7ef5c8850f2dac58f96cd537fca49d6dd07ab63ee7cca0b46f2eaec3ff92862acfc96a239841bf6d542e88562fd7985e72f6f3d80ca9a0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a00000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26385606
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: recover
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - evidence-2
  - what
- id: callseg
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: no1271a
  selector: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: getOwners()(address[])
  is:
  - '0x5e9b53872f8c57ca5dbf1bb229f9e7209022444b'
  - '0x61990941d22953b18bec194019dc500a1b95c6c5'
  - '0x700259d4f5b18ec37400348a6ef8551fe1ba8c8a'
  - '0x733c60fc3f8b0cc3e3f4af352692560aa957605b'
  - '0x82eb6f8e8515c0c774b585e3824ac53db04ee470'
  - '0xde1b08958a72782cfa3a677e38ffbfe01b39c246'
  - '0xf7a4a874231fdfc6b1585a1f453a6c15fe40cdab'
  says: the wallet stores seven owners
  for:
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  is: '4260000000000000000000'
  says: the wallet holds 4,260 LINK
  for:
  - action
  - what
- id: o1
  code: '0x5e9b53872f8c57ca5dbf1bb229f9e7209022444b'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x61990941d22953b18bec194019dc500a1b95c6c5'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x700259d4f5b18ec37400348a6ef8551fe1ba8c8a'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x733c60fc3f8b0cc3e3f4af352692560aa957605b'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0x82eb6f8e8515c0c774b585e3824ac53db04ee470'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xde1b08958a72782cfa3a677e38ffbfe01b39c246'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xf7a4a874231fdfc6b1585a1f453a6c15fe40cdab'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show ecrecover-only execute against 7 fixed stored owners, threshold 3, no ERC-1271, nonce the only write; 5 of 7 migrating leaves 2 signers, fitting PQ-17."
  claims: "5e320301b5fd470dfc5dacf5fe63aa09178d205aad936ac874fc5ef544b66494"
related: [contract-846aec1b-wallet-owner-keys]
---

## What happens

This wallet makes a call once three of its seven stored owners sign with ECDSA; no function changes the owners. An owner whose account takes real code stops counting, so if five do, its 4,260 LINK is locked; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b#code) recovers each signature with ECDSA, accepts only stored owners, needs three and never asks an owner's account.
- [The same code](https://etherscan.io/address/0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b#code) writes only the nonce, so owners stay fixed; none of the seven owners has real code today.

## Reviewer notes

### Mechanism

execute requires threshold signatures (slot 1, 3 at the block), recovers each with ecrecover, requires the recovered address to rise and to be marked in the owner mapping (slot 2), then writes nonce + 1 (the only storage write) and calls the signed destination. Under EIP-8151 an owner whose account has real code recovers nothing, so execute reverts once fewer than three working owners remain, i.e. when five of seven have moved. No ERC-1271 path. The forged-key risk of the same wallet is the PQ-12 card.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a way to replace owners or upgrade: execute is the only state write, and it writes the nonce only.
- Ruled out: the sibling card of this address on forged owner keys (PQ-12) is a separate finding.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
