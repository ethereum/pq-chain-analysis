---
id: contract-5af7ce7a-rotate-signer-before-migrating
format: 2
title: Plasma operator key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator's account takes real code; the plasma's owner can first add a new operator
  with setOperator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  code: bytecode
  code_url: https://etherscan.io/address/0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7#code
  copies: 3
  family: f2c3dde125bb90b18f12fdd74afc03fc
  upgradeable: 'no'
  admin: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the plasma owner add a new operator and set the old one to status 1 before the old key's account takes
  real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 6001828b600481518110151561149657fe5b906020019060200201518686604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af115
  says: submitBlockHeaders calls the ecrecover precompile (address 1) with the digest, v, r and s, forwarding all
    remaining gas, into a zeroed word
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 19457468657265756d205369676e6564204d6573736167653a0a
  says: headers are hashed as Ethereum signed messages
  for:
  - notes
- id: opgate
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 61152881611845565b151561153357600080fd
  says: the recovered address goes to the operator test and a false answer reverts with no reason
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: isop
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 5b600080600160008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1690506002808111156118a357fe5b8160028111156118af57fe5b14
  says: the operator test reads the operators mapping in slot 1 and requires status 2
  for:
  - evidence-1
  - what
  - whose
- id: zeroop
  call: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: operators(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address has status 0, so a zero recovery fails the operator test
  for:
  - what
- id: onlyowner
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16141515610c4b57600080fd
  says: submitBlockHeaders reverts unless the caller is the owner in slot 0
  for:
  - what
- id: owner
  call: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: owner()(address)
  is: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  says: the owner is the plasma contract
  for:
  - notes
- id: pslot3
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x3'
  is: '0x0000000000000000000000005af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  says: the plasma keeps this address as its block storage in slot 3
  for:
  - what
- id: psubmit
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 5b60008060009054906101000a900460ff16151515612fc757600080fd5b600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16638d92ce46
  says: the plasma's submitBlockHeaders checks only that the flag in slot 0 is unset, then calls submitBlockHeaders
    on the slot-3 contract
  for:
  - what
- id: pflag
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x0'
  is: '0x0'
  says: the plasma's slot-0 flag is unset at the block
  for:
  - what
- id: setgate
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 5b60008060008060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614151561097e57600080fd
  says: setOperator reverts unless the caller is the owner in slot 0
  for:
  - action
- id: setfrom0
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 600060028111156109e857fe5b8260028111156109f457fe5b1415610a635780600160008773ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff02191690836002811115610a5557fe5b021790555060019250
  says: setOperator writes the given status for an address whose status is 0
  for:
  - action
  - justification
- id: setfrom2
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 5b600280811115610b1b57fe5b826002811115610b2757fe5b1415610bbb5760016002811115610b3a57fe5b816002811115610b4657fe5b141515610b5257600080fd
  says: setOperator moves an operator at status 2 only to status 1
  for:
  - action
- id: setsel
  selector: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: setOperator(address,uint256)
  says: setOperator is in the code
  for:
  - notes
- id: psetop
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 5b6000600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161415156129c857600080fd5b600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166377754136
  says: the plasma's setOperator requires the caller to be the owner in its slot 7 and calls setOperator on the
    slot-3 contract
  for:
  - action
  - justification
- id: powner
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x7'
  is: '0x0000000000000000000000000ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  says: the plasma owner
  for:
  - action
  - justification
- id: ownercode
  code: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  is: empty
  says: the plasma owner is a plain account
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  is: 27
  says: the plasma owner has sent 27 transactions
  for:
  - action
  - justification
- id: last
  call: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: lastBlockNumber()(uint256)
  is: 14
  says: 14 headers are stored
  for:
  - what
- id: block14
  call: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  data: '0xf25b3f99000000000000000000000000000000000000000000000000000000000000000e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000005bffdaaa315631384079342f7abe6a7acc2e1206781817a002214c3e8db0330a212e0a7e'
  says: header 14 was stored at timestamp 1,543,494,314 (2018-11-29)
  for:
  - what
- id: log14
  logs: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  topic: '0x2b21e5460f086f577c26c0ac6d9707fd893ade470ca9d6cc9bdc8e07dd2312d8'
  from: 6794304
  to: 6794304
  count: 1
  has: '0x000000000000000000000000000000000000000000000000000000000000000e'
  says: header 14 was stored in block 6,794,304
  for:
  - evidence-2
  - what
- id: tx14
  tx: '0x8c18011306f30f39057d7ae41f3bb3724f14c79ffffedc1c7abc1adc64a569af'
  to: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  ok: true
  says: the plasma call that submitted header 14 succeeded
  for:
  - evidence-2
- id: sig14
  call: '0x0000000000000000000000000000000000000001'
  data: '0xcc43b5aec574a8ddcc7275d979e80818de414b40235d8a8f5a1626e37d1c0df5000000000000000000000000000000000000000000000000000000000000001bb1a08145ffb94e64f56e51b31e52f605d590619be5f84ef814a47eaca55308e312dded96d4b6a44c1e3e27d8c23695caa5f785eddb4bd90fd19359b25fa54478'
  is: '0x00000000000000000000000042ab15b96321d4ea8c0442584d2c94d01f07b5d5'
  says: header 14's signature, over the signed-message hash of its 72-byte body, recovers 0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5
  for:
  - evidence-2
- id: opstate
  call: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: operators(address)(uint8)
  args:
  - '0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5'
  is: 2
  says: header 14's signer still has the active status 2
  for:
  - evidence-2
  - what
  - whose
- id: opcode
  code: '0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5'
  is: empty
  says: the operator is a plain account
  for:
  - evidence-2
- id: opnonce
  nonce: '0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5'
  is: 0
  says: the operator has sent no transaction; its key signs headers off chain
  for:
  - notes
- id: no1271
  selector: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call
  for:
  - notes
- id: no1271old
  selector: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call
  for:
  - notes
- id: r-isop-any
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 5b600080600160008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1690506000600281111561090857fe5b81600281111561091457fe5b141591505091905056
  says: isOperator() returns true for any status other than 0
  for:
  - action
- id: r-status1-isop
  call: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: isOperator(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  override:
    '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7':
      stateDiff:
        '0xb34209a263f6c38fe55f099e9e70f9d67e93982480ff3234a5e0108028ad164d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: an operator moved to status 1 still answers true to isOperator()
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5af7ce7a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: setOperator cannot switch the old operator off. It can only move it from 2 to 1, which
    stops it signing headers. It stays an operator for isOperator(), which the plasma checks on funding transactions,
    and no call returns it to 0. The action should say: ''the plasma owner adds a new operator with setOperator
    and moves the old one to status 1, which stops it signing headers; it stays an operator for funding transactions,
    and no call removes it.'' (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified plasma header store (bytecode, so a candidate) for plasma 0xc71d3638: a new block
    header is accepted only with an ECDSA signature from an operator at status 2; there is no ERC-1271. The plasma
    owner 0x0ee0 (no code, 27 transactions) can rotate operators with the plasma''s setOperator. Live but unused:
    the 14th and last header came in 2018-11; operator 0x42ab is still status 2. LOW -> INFORMATIONAL PQ-17, liveness.
    The refuter objected to the action (an old operator cannot be switched off, only moved to status 1, where isOperator
    still answers true for funding transactions). The reader rewrote the action and the mechanism, adding the refuter''s
    checks r-isop-any and r-status1-isop. The plasma holds 1.0625 ETH.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: brief.md confirms the live header path requires active-operator ECDSA recovery, zero recovery reverts, and the plasma owner can rotate operators; no duplicate is filed."
  claims: "1d14e6a18fab3acb3fe74683ccdd16fd6fc76968f33102ffc5ce61b7357d103b"
related: []
---

## What happens

This contract keeps a plasma's block headers and accepts a new one only if its ECDSA signature recovers an active operator. If that operator's account takes real code, the headers it signs revert; an EIP-7702 delegation keeps working. The path is open; its 14th and last header came in November 2018.

## Evidence

- [The bytecode](https://etherscan.io/address/0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7#code) recovers each header's signer and reverts unless its operator status is active.
- [Header 14](https://etherscan.io/tx/0x8c18011306f30f39057d7ae41f3bb3724f14c79ffffedc1c7abc1adc64a569af) is signed by 0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5, still an active operator.

## Reviewer notes

### Mechanism

The plasma at 0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6 owns this contract and keeps its address in its slot 3. The plasma's submitBlockHeaders (0x8d92ce46) is open to any caller while the flag in its slot 0 is unset, and forwards the headers here. Here submitBlockHeaders accepts calls only from the owner. For each header it hashes the header body as an Ethereum signed message, recovers the signer through the ecrecover precompile with all remaining gas, and reverts with no reason unless operators(signer) is 2, the active status. A zero recovery, which EIP-8151 gives for a signer with real code, reads status 0 for the zero address and reverts the same way. setOperator, owner only, sets any status for an address at status 0 and moves an active operator (2) only to 1. The plasma's setOperator (0x77754136) forwards it after requiring the caller to be the plasma owner in its slot 7, a plain account with 27 transactions. The signer of header 14, the last, recovers to 0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5, which still has status 2 and is a plain account that has sent no transaction. setOperator can move an operator only from status 2 to 1, which ends its header signing; at status 1 isOperator() still answers true, which the plasma reads for funding transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes all remaining gas, so the change breaks nothing unless the operator migrates.
- Ruled out: a way to add headers without an operator signature: the owner functions set the owner and operator statuses only.
- Ruled out: other addresses running this code: the row counts 3 but the dossier names none; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
