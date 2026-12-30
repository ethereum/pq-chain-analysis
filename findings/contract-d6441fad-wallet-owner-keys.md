---
id: contract-d6441fad-wallet-owner-keys
format: 2
title: 'Wallet with seven fixed ECDSA owners: forging three keys moves its tokens'
status: candidate
severity: CRITICAL
justification: Three of seven forged owner keys take everything; nothing changes the owners, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  code: bytecode
  code_url: https://etherscan.io/address/0xd6441fad180d2f939be0389275deaa23e5037ffe#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 277762
  basis: held
activity: {}
impact: funds-loss
action: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then
  stop using this one.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors and sends anything else to the fallback
  for:
  - evidence-2
  - what
- id: fallback
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd
  says: a call without data only logs a deposit; any other unknown call reverts
  for:
  - notes
- id: executor
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760
  says: 'the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on
    to the recovery'
  for:
  - notes
- id: lencheck
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - evidence-1
- id: loop
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
- id: recover
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callseg
  bytecode: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  has: 5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1
  says: execute then calls the signed destination with the signed value and data
  for:
  - action
- id: selgetowners
  selector: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: getOwners()
  says: one of the eleven selectors lists the owners
  for:
  - evidence-2
- id: selisowner
  selector: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: isOwner(address)
  says: one of the eleven selectors is the owner lookup
  for:
  - evidence-2
- id: selthreshold
  selector: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: threshold()
  says: one of the eleven selectors is the threshold getter
  for:
  - evidence-2
- id: no1271a
  selector: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: getOwners()(address[])
  is:
  - '0x14c0c2d25b7e59d64d2ef8661da6d10c3c05a2fa'
  - '0x4c26f315866ebfd260a4f3ff0ded3a988129fcfb'
  - '0x6a32eb58e199e66c3b529a22ad3677efe27906cc'
  - '0x6bf227fbb779733f9f280a39828ee9906e7a7a8d'
  - '0xbc475b3c20ffa6207224c9f084a0fdb476e9fdc7'
  - '0xce5cff5b19c88bee4fbb524440df3c6ffee44da1'
  - '0xf76d401d8fad36d5f3f237e1632f6c5aeab8fed7'
  says: the wallet stores seven owners
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - notes
- id: nonce-before
  call: '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  fn: nonce()(uint256)
  at: 25500000
  is: 0
  says: no signed execute had run by block 25,500,000
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  is: '2500000000000000000000'
  says: the wallet holds 2,500 AAVE
  for:
  - evidence-3
  - what
- id: aave-before
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6441fad180d2f939be0389275deaa23e5037ffe'
  at: 25500000
  is: '0'
  says: it held none at block 25,500,000
  for:
  - notes
- id: o1
  code: '0x14c0c2d25b7e59d64d2ef8661da6d10c3c05a2fa'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
- id: n1
  nonce: '0x14c0c2d25b7e59d64d2ef8661da6d10c3c05a2fa'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - notes
- id: o2
  code: '0x4c26f315866ebfd260a4f3ff0ded3a988129fcfb'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
- id: n2
  nonce: '0x4c26f315866ebfd260a4f3ff0ded3a988129fcfb'
  is: 0
  says: owner 2 has sent no transaction
  for:
  - notes
- id: o3
  code: '0x6a32eb58e199e66c3b529a22ad3677efe27906cc'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
- id: n3
  nonce: '0x6a32eb58e199e66c3b529a22ad3677efe27906cc'
  is: 0
  says: owner 3 has sent no transaction
  for:
  - notes
- id: o4
  code: '0x6bf227fbb779733f9f280a39828ee9906e7a7a8d'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-3
- id: n4
  nonce: '0x6bf227fbb779733f9f280a39828ee9906e7a7a8d'
  is: 0
  says: owner 4 has sent no transaction
  for:
  - notes
- id: o5
  code: '0xbc475b3c20ffa6207224c9f084a0fdb476e9fdc7'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-3
- id: n5
  nonce: '0xbc475b3c20ffa6207224c9f084a0fdb476e9fdc7'
  is: 0
  says: owner 5 has sent no transaction
  for:
  - notes
- id: o6
  code: '0xce5cff5b19c88bee4fbb524440df3c6ffee44da1'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-3
- id: n6
  nonce: '0xce5cff5b19c88bee4fbb524440df3c6ffee44da1'
  is: 0
  says: owner 6 has sent no transaction
  for:
  - notes
- id: o7
  code: '0xf76d401d8fad36d5f3f237e1632f6c5aeab8fed7'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-3
- id: n7
  nonce: '0xf76d401d8fad36d5f3f237e1632f6c5aeab8fed7'
  is: 0
  says: owner 7 has sent no transaction
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: threshold 3 of 7 ECDSA owners, only SSTORE is the nonce, no isValidSignature selector, owners have no code; fits PQ-12 (wallet owner keys, fixed signer set)."
  claims: "444522e68735313c6035614293ab7b19a4905318bf825a86dfe6cae2f993e944"
related: []
---

## What happens

This wallet pays or calls anything once three of its seven owners sign with ECDSA; it holds 2,500 AAVE and no ETH. No function changes the owners or the code, so forging three owner keys takes the tokens. An owner that upgrades its own account stays forgeable: the wallet never asks it.

## Evidence

- [Its code](https://etherscan.io/address/0xd6441fad180d2f939be0389275deaa23e5037ffe#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0xd6441fad180d2f939be0389275deaa23e5037ffe#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner.
- [Its AAVE balance](https://etherscan.io/token/0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9?a=0xd6441fad180d2f939be0389275deaa23e5037ffe) is 2,500 tokens; none of the seven owners has real code.

## Reviewer notes

### Mechanism

Unverified code, same code hash as the filed wallet 0x40f9f920 (checked by the parent's byte patterns re-run here). execute requires exactly threshold signatures (slot 1), the executor argument to be the caller or zero, then recovers each signature with precompile 0x01; each recovered address must exceed the previous and be marked in the owner mapping (slot 2). It then writes nonce+1 (the only SSTORE) and calls the signed destination with the signed value and data. No selector or opcode changes owners, upgrades, or asks an owner's account.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an owner change or upgrade: eleven selectors, ten getters; execute writes only the nonce.
- Ruled out: a check of an owner's account (ERC-1271): neither selector is in the code, so an owner that upgrades in place stays forgeable.
- Ruled out: owners who already moved: all seven accounts are empty with nonce 0 at the block (keys used only to sign), presumed live.
- Ruled out: the EIP-8151 effect: a migration notice covers it elsewhere; this card is the quantum exposure alone.
- Ruled out: idle state: nonce was 0 and the AAVE balance 0 at block 25,500,000, so the tokens arrived and one execute ran since; who owns the tokens is not shown, so whose is empty.
- Ruled out: copies: this card is this address alone; its owners, 2,500 AAVE and no ETH differ from 0x40f9f920's seven other owners and 20,205.93 ETH.

### Questions

- Whose money is it: the owners' own, or others' deposits? No read shows it. The owners' own makes the card MEDIUM; others' keeps it CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
