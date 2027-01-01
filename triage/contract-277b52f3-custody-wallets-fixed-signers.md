---
id: contract-277b52f3-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the ETH out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  code: bytecode
  code_url: https://etherscan.io/address/0x277b52f37b83c329b55c583a24dd96c693c5d119#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 88426
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003b6fee8597348cd8d78c546b2d175a3fe77c3101243de0d735c808e7eba40332807faf2659c685bd503f2c1c943f0096039308ae02eef29adb1c907ccecf700eb28efb37bd71a2c7506866a0181d4cbd10e2a86f4ba2f4f7206533cc36bf68ff30000000000000000000000000000000000000000000000000000000000000003375b7d58b81c9e9f506e40a3042f3df464157b24e88f8cdac738e108130e60a346e17b746fd21ba3785295b6efa08fecefc329966ebfaa2efbe30493c352fabb0dbbcdf88762a4961b11df9c047dcdcda482952874711606384da1a0e5e3d6540000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26385598
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000000000051dac207a0000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003b6fee8597348cd8d78c546b2d175a3fe77c3101243de0d735c808e7eba40332807faf2659c685bd503f2c1c943f0096039308ae02eef29adb1c907ccecf700eb28efb37bd71a2c7506866a0181d4cbd10e2a86f4ba2f4f7206533cc36bf68ff30000000000000000000000000000000000000000000000000000000000000003375b7d58b81c9e9f506e40a3042f3df464157b24e88f8cdac738e108130e60a346e17b746fd21ba3785295b6efa08fecefc329966ebfaa2efbe30493c352fabb0dbbcdf88762a4961b11df9c047dcdcda482952874711606384da1a0e5e3d6540000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26385598
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: loop
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each recovered address must be above the previous one and marked in the owner mapping, else revert
  for:
  - evidence-1
  - justification
  - what
- id: callseg
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute calls the signed destination with the signed value and data
  for:
  - action
  - justification
- id: sstore
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0
  for:
  - what
- id: no1271a
  selector: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: getOwners()(address[])
  is:
  - '0x82b80ad6e5f84aff868855d87a1f2f235ab2d69d'
  - '0x8f680cb7df30c5fd0d87725d44076b7b9225a523'
  - '0x999c74caa95fa2aa97aef335f9222c14adddeb68'
  - '0x9ec593d5c9e3f259394e7974b4898e44e64fc0b3'
  - '0xa7b4e6daa18c9d2ac7e2d173771c4f1cf5ef18da'
  - '0xa84fe5eb1400126e7c3faa417ce5ad7b5a43ebbf'
  - '0xca3f4edf259e4a7252c58a2c50f8f4e714da4fd7'
  says: the wallet has seven owners
  for:
  - evidence-1
  - what
- id: nonce-now
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - evidence-3
  - what
- id: nonce-before
  call: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  fn: nonce()(uint256)
  at: 25790999
  is: 0
  says: none had run 90 days before the block
  for:
  - evidence-3
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  is: '49001339637151000446'
  says: the wallet holds 49.00 ETH
  for:
  - what
- id: o1
  code: '0x82b80ad6e5f84aff868855d87a1f2f235ab2d69d'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x8f680cb7df30c5fd0d87725d44076b7b9225a523'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x999c74caa95fa2aa97aef335f9222c14adddeb68'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0x9ec593d5c9e3f259394e7974b4898e44e64fc0b3'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xa7b4e6daa18c9d2ac7e2d173771c4f1cf5ef18da'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xa84fe5eb1400126e7c3faa417ce5ad7b5a43ebbf'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xca3f4edf259e4a7252c58a2c50f8f4e714da4fd7'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
- id: dispatch
  bytecode: '0x277b52f37b83c329b55c583a24dd96c693c5d119'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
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
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3-of-7 ecrecover owner set (loop, recover, threshold, owners checks), no ERC-1271 or owner change, all owners codeless; PQ-17 fits; the PQ-12 card is a different issue."
  claims: "df34a3d1572ae3f8f76f35c63a8a50f09f54c1f9a9fbb786b4f734cdcdb4232d"
related: [contract-277b52f3-wallet-owner-keys]
---

## What happens

This wallet acts only when three of its seven fixed owners sign with ECDSA. No function replaces an owner, and owners with real code are not asked. If five owners move to real code, three signatures are out of reach; EIP-7702 delegations keep working. It holds 49 ETH and has run one call.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x277b52f37b83c329b55c583a24dd96c693c5d119#code) recovers each signature with ECDSA and accepts only stored owners, three of seven.
- [All seven owner accounts](https://etherscan.io/address/0x277b52f37b83c329b55c583a24dd96c693c5d119#readContract) have no code at the block.
- [Its signed call counter](https://etherscan.io/address/0x277b52f37b83c329b55c583a24dd96c693c5d119#readContract) moved from 0 to 1 in the last 90 days.

## Reviewer notes

### Mechanism

Same runtime code as findings/contract-40f9f920-custody-wallets-fixed-signers (equal code hash 0xde6740cf...a16, read here). execute takes exactly threshold signatures, recovers each with ecrecover, requires ascending addresses that are marked in the owner mapping (slot 2), then writes nonce+1 and calls the signed destination. Own state here: 3 of 7 owners, 49 ETH, nonce 1; the parent holds 20,205 ETH.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. The one payment this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: ERC-1271 for owners with code: neither selector is in the code.
- Ruled out: a function that replaces owners or upgrades: execute writes only the nonce (slot 0).
- Ruled out: three forged owner keys (PQ-12) is a separate card.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
