---
id: contract-846aec1b-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three of their keys moves its LINK'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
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
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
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
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
  - what
- id: selgetowners
  selector: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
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
- id: code
  code: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  is: contract
  bytes: 5201
  says: this address runs 5,201 bytes of code, the length of the code the parent card reads
  for:
  - notes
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
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b'
  is: '0'
  says: the wallet holds no ETH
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
  - what
- id: o1
  code: '0x5e9b53872f8c57ca5dbf1bb229f9e7209022444b'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x5e9b53872f8c57ca5dbf1bb229f9e7209022444b'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - evidence-3
- id: o2
  code: '0x61990941d22953b18bec194019dc500a1b95c6c5'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x61990941d22953b18bec194019dc500a1b95c6c5'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - evidence-3
- id: o3
  code: '0x700259d4f5b18ec37400348a6ef8551fe1ba8c8a'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x700259d4f5b18ec37400348a6ef8551fe1ba8c8a'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - evidence-3
- id: o4
  code: '0x733c60fc3f8b0cc3e3f4af352692560aa957605b'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x733c60fc3f8b0cc3e3f4af352692560aa957605b'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - evidence-3
- id: o5
  code: '0x82eb6f8e8515c0c774b585e3824ac53db04ee470'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0x82eb6f8e8515c0c774b585e3824ac53db04ee470'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - evidence-3
- id: o6
  code: '0xde1b08958a72782cfa3a677e38ffbfe01b39c246'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xde1b08958a72782cfa3a677e38ffbfe01b39c246'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - evidence-3
- id: o7
  code: '0xf7a4a874231fdfc6b1585a1f453a6c15fe40cdab'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xf7a4a874231fdfc6b1585a1f453a6c15fe40cdab'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show a 3-of-7 stored-owner ecrecover wallet, nonce-only SSTORE, no ERC-1271, 4,260 LINK held; fits PQ-12 (fixed owner set, rated as one wallet)."
  claims: "bcc9990f21354f9f653d60cff11d34d33f7c7907e47126570759f0d84318f106"
related: []
---

## What happens

This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 4,260 LINK and no ETH. No function changes the owners or the code, so forging three owner keys takes everything. One signed execute has run.

## Evidence

- [Its code](https://etherscan.io/address/0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner, and nothing upgrades it.
- [None of the seven owners](https://etherscan.io/address/0x846aec1b2ebe6f05d61ae9bf91fc127c9918ea4b#code) has real code, and none has sent a transaction.

## Reviewer notes

### Mechanism

Unverified, same code as the parent card (this address runs 5,201 bytes, one of 622 copies). execute takes exactly threshold signatures (slot 1, 3 here), requires the executor argument to be the caller or zero, recovers each signature with precompile 0x01, needs each recovered address above the previous one and marked in the owner mapping (slot 2), then writes nonce + 1 (slot 0, the only SSTORE) and calls the signed destination with the signed value and data. No branch skips a recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, ten are getters; execute writes only the nonce.
- Ruled out: a check of an owner's account (ERC-1271): neither selector is in the code.
- Ruled out: owners who already moved: all seven accounts are empty with nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: a separate migration notice carries it; this card is the quantum exposure alone.
- Ruled out: copies: 621 more addresses run this code; this card is this address alone, with its own owners and holdings.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
