---
id: contract-8730b06b-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; today two owners can still sign funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  code: bytecode
  code_url: https://etherscan.io/address/0x8730b06bf9f73acdd4c18723c58ad978579c1a37#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves to real code, have two owners sign anything the wallet holds out to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  has: '0x6020604051602081039080840390855afa'
  says: execute calls the ecrecover precompile with all remaining gas (GAS STATICCALL)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  bytecode: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  has: '0x826001600160a01b0316816001600160a01b031611801561074657506001600160a01b03811660009081526002602052604090205460ff165b61074f57600080fd'
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2), else
    execute reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  bytecode: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  has: '0x821633148061059457506001600160a01b038216155b61059d57600080fd'
  says: the signed executor must be the sender or zero; the sender is not counted as an owner
  for:
  - action
- id: nonceonly
  bytecode: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  has: '0x5b50600080546001019055'
  says: after the signatures, execute increments the nonce in slot 0, the runtime's only storage write
  for:
  - what
- id: noadd
  selector: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  fn: addOwner(address)
  absent: true
  says: no addOwner function
  for:
  - what
- id: norem
  selector: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  fn: removeOwner(address)
  absent: true
  says: no removeOwner function
  for:
  - what
- id: nothr
  selector: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  fn: changeThreshold(uint256)
  absent: true
  says: no changeThreshold function
  for:
  - what
- id: no1271a
  selector: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through legacy ERC-1271
  for:
  - what
- id: thr
  call: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  fn: getOwners()(address[])
  is:
  - '0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4'
  - '0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4'
  - '0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
  - what
- id: c0
  code: '0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c1
  code: '0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c2
  code: '0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - evidence-2
  - justification
- id: nonce
  storage: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  slot: 0
  is: 1
  says: the wallet has executed one signed call
  for:
  - evidence-2
  - what
- id: nonce10m
  storage: '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  slot: 0
  is: 1
  at: 10000000
  says: that call happened before block 10,000,000
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8730b06bf9f73acdd4c18723c58ad978579c1a37'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-8730b06b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig, 2 of 3 owners, with no owner setter: its only storage write is the
    transaction counter. Recovery forwards all gas and there is no ERC-1271 path, so it locks only once two owners
    move to real code: a migration notice, INFORMATIONAL (was HIGH), PQ-17. It holds no ETH and has made one signed
    call, before block 10M. whose stays empty. The refuter agreed. A candidate on bytecode evidence.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec, owner and thr show 2-of-3 ECDSA owners in increasing order; owners, c0-c2 and nonce match the chain at the block"
  claims: "c19655240137a420ae54c7b2903613e139fd3b7a2f9cc9f06b6215bde7dbceb9"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends execute (the signed executor argument names the sender, or zero for anyone) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet runs a call only when two of its three owners sign it with ECDSA; no function changes the owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, nothing can leave. It holds no ETH and has run one signed call.

## Evidence

- [execute](https://etherscan.io/address/0x8730b06bf9f73acdd4c18723c58ad978579c1a37#code) recovers each signature with ecrecover and requires two owners in increasing order.
- [The wallet](https://etherscan.io/address/0x8730b06bf9f73acdd4c18723c58ad978579c1a37#code) lists three owners, none with code, and a nonce of one.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode (2,635 bytes, solc with bzzr0 metadata); it is a SimpleMultiSig with the EIP-712 execute(sigV, sigR, sigS, destination, value, data, executor, gasLimit). execute first requires executor == msg.sender or executor == 0 (offset 0x57f), so the sender is named in the signed message and never counts as an owner. It builds the EIP-712 hash with the nonce (slot 0) and the domain separator (slot 4), then for threshold (slot 1, 2 at the block) signatures calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x6ef) and requires each recovered address to exceed the previous one and be flagged in the isOwner mapping (slot 2) (0x70e-0x74e), else it reverts. It then increments the nonce (0x759-0x763, the runtime's only SSTORE), requires the destination to have code when data is non-empty (0xa0a, EXTCODESIZE), and calls the destination with value and gasLimit (CALL at 0x7ee). Owners, threshold and the domain separator are written only by the constructor: the runtime has one SSTORE (the nonce), no DELEGATECALL, no SELFDESTRUCT, and no owner or threshold setter. getOwners lists three owners at the block; all three are accounts without code. The fallback accepts ETH and logs a deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code; execute uses only ecrecover.
- Ruled out: a direct path for an owner: the only sender test is executor == msg.sender or executor == 0, which never replaces a signature.
- Ruled out: a way to replace owners or threshold: no addOwner, removeOwner or changeThreshold selector; the only SSTORE in the runtime writes the nonce; no DELEGATECALL or upgrade slot.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL passes GAS, all remaining gas, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: owners already with code: all three owners are empty accounts at the block; two of them have never sent a transaction (nonce 0), one has nonce 36.
- Ruled out: dormancy: storage slot 0 (the nonce) is 1 at block 10,000,000 and at the block, and the address had no code at block 8,000,000, so its one signed call happened before block 10,000,000; the reader's trace lead saw no call from block 15,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
