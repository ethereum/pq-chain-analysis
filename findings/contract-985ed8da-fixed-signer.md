---
id: contract-985ed8da-fixed-signer
format: 2
title: ENS name pool stops trading if its fixed oracle key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the deposit or purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  code: bytecode
  code_url: https://etherscan.io/address/0x985ed8dad51072edbba17ead71128e2c00f0a5bf#code
  copies: 3
  family: 3cd39e7a452035e27f68ed93613b1bc3
  upgradeable: 'no'
  admin: '0x5756326dea5b548ba92a483169d88681a521a245'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the oracle signing key's account free of real code (an EIP-7702 delegation keeps working) while this
  pool should trade.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 7f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd90449272673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the constant 0x32da57e7…2726 written into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 7f395537e76dcb230984fc10f328a95df716a3205146e2e10a6b1405dc0a670593
  says: the signed message is hashed as Message(bytes32 id,bytes payload,uint256 timestamp)
  for:
  - evidence-1
- id: valid-for
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 7f7c1ecbe490eb193c45cc72391205f204c683ef40d48a962d051208ca01709ff661012c
  says: the message check is called with a fixed id and a validity of 0x12c = 300 seconds
  for:
  - evidence-1
- id: verify-fn
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 5afa
  says: the recovery is a STATICCALL that forwards all gas
  for:
  - what
- id: deposit-fn
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 63ca4ab560
  says: the code has the deposit function 0xca4ab560
  for:
  - what
- id: buy-fn
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 63e33b6d68
  says: the code has the buy function 0xe33b6d68
  for:
  - what
- id: pull-nft
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 6342842e0e
  says: the code moves names with safeTransferFrom(address,address,uint256)
  for:
  - whose
- id: withdraw
  selector: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  fn: withdrawAll()
  says: the code has withdrawAll, which returns deposited names without a signature
  for:
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: ens
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: baseNode()(bytes32)
  is: '0x93cdeb708b7545dc668eb9280176169d1c33cfd8ed6f04690a0bcc88a93fc4ae'
  says: the token the pool trades is the registrar of .eth names (base node namehash('eth'))
  for:
  - what
- id: ens-bal
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: balanceOf(address)(uint256)
  args:
  - '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  is: '0'
  says: the pool holds no ENS names
  for:
  - evidence-3
  - what
- id: last
  call: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  fn: lastUpdatedAt()(uint256)
  is: '1664496827'
  says: the pool was last updated at 2022-09-30 00:13:47 UTC
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the oracle key's account holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  fn: owner()(address)
  is: '0x5756326dea5b548ba92a483169d88681a521a245'
  says: the owner is 0x5756…a245
  for:
  - notes
- id: rescuer
  call: '0x985ed8dad51072edbba17ead71128e2c00f0a5bf'
  fn: rescuer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no rescuer is set
  for:
  - notes
- id: "who-sends"
  tx: "0x6ae73795e9d2103128ced81ebd325b6a11405cf806bb897c22739e059387de1f"
  to: "0x985ed8dad51072edbba17ead71128e2c00f0a5bf"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-985ed8da, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''idle since September 2022'' is not shown: lastUpdatedAt is written only by deposit
    and buy, not by withdrawAll or the listing update; the card should say it has had no deposit or buy since 30
    September 2022 (the card was edited after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ENS-name pool (Reservoir-style oracle messages): deposits and buys need a price message
    signed by an oracle key fixed in the code 0x32da...2726 (an EIP-7702 delegated account), no setter; withdrawals
    need no signature; holds no names. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The refuter''s objection was accepted:
    lastUpdatedAt is written only by deposits and buys, so the card now says ''no deposit or buy since 2022-09-30''
    instead of ''idle''; the 7702 clause was dropped from What happens to fit. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ENS-name pool (Reservoir-style oracle messages): deposits and buys need a price message signed by an oracle key fixed in the code 0x32da...2726 (an EIP-7702 delegated account), no setter..."
  claims: "335eb720ab0432580f65902c634d64d3b7b477b5c6e56bcba723827fba4ebabc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: traders hold the key's signature and lose the deposit or purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "6d4d307b6c9a8a19da0bbef362a7a67c766605e9f6abf70b840685e66b0ebc6f"
related: []
---

## What happens

This pool trades ENS names; deposits and buys need a price message signed by one oracle key fixed in the code. If that key's account takes real code, deposits and buys stop. Traders cannot make it vouch. Withdrawals need no signature. It holds no names; no deposit or buy since 2022-09-30.

## Evidence

- The [deployed code](https://etherscan.io/address/0x985ed8dad51072edbba17ead71128e2c00f0a5bf#code) compares the recovered signer with the constant 0x32da…2726 and takes messages up to 300 seconds old.
- The [oracle key's account](https://etherscan.io/address/0x32da57e736e05f75aa4fae2e9be60fd904492726) holds an EIP-7702 delegation, not real code.
- The pool's [last deposit or buy](https://etherscan.io/address/0x985ed8dad51072edbba17ead71128e2c00f0a5bf#readContract) is 30 September 2022, and it holds no ENS names.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler. Function 0xa007a3f6 decodes a message (id, payload, timestamp, signature), checks the id against a constant and that the timestamp is at most 300 seconds old, hashes it as Message(bytes32 id,bytes payload,uint256 timestamp) under the eth_sign prefix, recovers with ecrecover (STATICCALL to 0x01 with all gas) and compares the result with the constant 0x32da57e736e05f75aa4fae2e9be60fd904492726 (PUSH32 at 0x2132); on mismatch it reverts with InvalidMessage(). The deposit function 0xca4ab560 and the payable buy function 0xe33b6d68 both call 0xa007a3f6 on the pool itself and revert if it fails, then set floorPrice. Deposit pulls the ENS name (contract 0x57f1887a…ea85) from the sender with safeTransferFrom. withdrawAll() returns the sender's deposited names with no signature. The key is a code constant: no storage slot or function sets it. The owner (0x5756…a245, an account without code, nonce 150) can only transfer or renounce ownership and set the rescuer; the rescuer is the zero address, so rescueETH is closed until the owner sets one. Amended text: traders send the key's signature and lose the deposit or purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no isValidSignature selector (0x1626ba7e).
- Ruled out: a fixed gas amount: the only recovery is GAS STATICCALL, which forwards all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a setter for the key: the signer is a PUSH32 constant; the owner functions are transferOwnership, renounceOwnership and updateRescuer only.
- Ruled out: a closed path: the deposit and buy functions have no pause, end or disable; any ENS holder could deposit again with a fresh message from the key holder.
- Ruled out: copies: the dossier lists no copy addresses for this code, so none were read here.

### Questions

- Who holds the oracle key 0x32da57e736e05f75aa4fae2e9be60fd904492726, and does it still sign price messages for this pool? The message format matches Reservoir's oracle library, but nothing on chain names Reservoir as the holder of this key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
