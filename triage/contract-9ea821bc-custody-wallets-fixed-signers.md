---
id: contract-9ea821bc-custody-wallets-fixed-signers
format: 2
title: Wallet with seven fixed owners locks its ETH if five move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if five owners move to real code; three owners can first move the ETH out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  code: bytecode
  code_url: https://etherscan.io/address/0x9ea821bc211f902fe82505d67bc8b19c7bcf575c#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 52444
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b9620000000000000000000000000000000000000000000000019351acebff5b80000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003ce7d1734e2e7d850a739b1658afe668f8233e4298dba3c658ed243c42117bdf18fc822005815fd66a918c9db8eec3ebd8b9039a4e1dbecb4326bd060ad2bbe63529e66765b020d9bf8b5a8111e14cf5ac50e5d0a07d90732ec4e4d0b33288b7800000000000000000000000000000000000000000000000000000000000000035ef69cf2edae840efe384c7145f91fcaa8fde21d099a2c59b24b0e7c0112c6893f733fe220febe4bcbc3b57ea0271a691ab3e05025a523c3328fed789f8d066d6a125b1e6d2650c1679dbcbf1ce84baaf76b4fa7af9c442204a9dff40937014f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26493136
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b9620000000000000000000000000000000000000000000000019351acebff5b80000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003ce7d1734e2e7d850a739b1658afe668f8233e4298dba3c658ed243c42117bdf18fc822005815fd66a918c9db8eec3ebd8b9039a4e1dbecb4326bd060ad2bbe63529e66765b020d9bf8b5a8111e14cf5ac50e5d0a07d90732ec4e4d0b33288b7800000000000000000000000000000000000000000000000000000000000000035ef69cf2edae840efe384c7145f91fcaa8fde21d099a2c59b24b0e7c0112c6893f733fe220febe4bcbc3b57ea0271a691ab3e05025a523c3328fed789f8d066d6a125b1e6d2650c1679dbcbf1ce84baaf76b4fa7af9c442204a9dff40937014f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26493136
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - evidence-1
  - what
- id: callseg
  bytecode: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - justification
  - what
- id: selgetowners
  selector: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - what
- id: no1271a
  selector: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  is: '29062200000000002048'
  says: the wallet holds 29.06 ETH
  for:
  - evidence-2
  - what
- id: owners
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: getOwners()(address[])
  is:
  - '0x136649688534d5e751b03c4a453bdccb707a4b74'
  - '0x4312813a10a4ffcdd4501aec67d8a51ddc89e076'
  - '0x4cccfdca68f7a0f24be4f1815ec80f9a46efd044'
  - '0x927d33b81379265383b11a7e008777fd966fffa5'
  - '0xa757a0d33759604618d642db1b076ad8d5423434'
  - '0xb36b34f909e37684d35a397bcfed30c3080ac744'
  - '0xe6cf233743d49e1f59da58b4ce6c59c93ab2b9c0'
  says: the wallet stores seven owners
  for:
  - action
  - justification
  - what
- id: o1
  code: '0x136649688534d5e751b03c4a453bdccb707a4b74'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - justification
- id: o2
  code: '0x4312813a10a4ffcdd4501aec67d8a51ddc89e076'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - justification
- id: o3
  code: '0x4cccfdca68f7a0f24be4f1815ec80f9a46efd044'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - justification
- id: o4
  code: '0x927d33b81379265383b11a7e008777fd966fffa5'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - justification
- id: o5
  code: '0xa757a0d33759604618d642db1b076ad8d5423434'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
  - justification
- id: o6
  code: '0xb36b34f909e37684d35a397bcfed30c3080ac744'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
  - justification
- id: o7
  code: '0xe6cf233743d49e1f59da58b4ce6c59c93ab2b9c0'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
  - justification
- id: nonce-now
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: nonce()(uint256)
  is: 6
  says: six signed calls have run by the block
  for:
  - what
- id: nonce-before
  call: '0x9ea821bc211f902fe82505d67bc8b19c7bcf575c'
  fn: nonce()(uint256)
  is: 5
  at: 26000000
  says: five had run at block 26,000,000, so one ran after it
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
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show execute needs exactly 3 of 7 fixed ecrecover owners, no owner-change function and no ERC-1271, so five owners on real code lock the 29.06 ETH."
  claims: "6f5cd264e481fbd9507be53f8ea75ea2f08e8ac8aacba158366a77893289e201"
related: [contract-9ea821bc-wallet-owner-keys]
---

## What happens

This wallet runs a signed call only when three of its seven owners sign with ECDSA; no function changes the owners. Owners whose accounts take real code stop counting, so if five do, its ETH is locked. It holds ETH and ran one more signed call after block 26,000,000.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x9ea821bc211f902fe82505d67bc8b19c7bcf575c#code) recovers each signature with ECDSA, needs three owners and cannot change them.
- The wallet [holds 29.06 ETH](https://etherscan.io/address/0x9ea821bc211f902fe82505d67bc8b19c7bcf575c) and none of its seven owner accounts has code today.

## Reviewer notes

### Mechanism

execute requires exactly threshold signatures (slot 1, 3 at the block), calls ecrecover with all remaining gas for each, requires each recovered address to rise and be in the owner mapping (slot 2), then writes nonce+1 (slot 0, the only storage write) and calls the signed destination with the signed value and data. No selector adds or replaces owners and neither ERC-1271 selector is present. Same code hash as the family's other wallets; the state here is this address's own: 7 owners, nonce 6, 29.06 ETH.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. Every one of the 7 payments this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: a way to replace owners: the eleven selectors are getters plus execute, whose only storage write is the nonce.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a direct path without signatures: the only caller comparison limits who submits, execute still needs the signatures.
- Ruled out: forged owner keys moving the ETH is the PQ-12 card of this address, not this notice.
- Ruled out: unused address: it holds ETH and its nonce rose from 5 to 6 after block 26,000,000.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
