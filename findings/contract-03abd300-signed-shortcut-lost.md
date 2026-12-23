---
id: contract-03abd300-signed-shortcut-lost
format: 2
title: Owner of this smart account loses signed operations if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed way, and only by moving its own account to real code; a direct call still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x03abd300003773baf64026528e082c70f61bb79d"
  name: FortuneFiProxy
  project:
  label:
  code: decompiled
  code_url: code/d030894649755495aaaa6e5bdfc9f88e5fe22f92279e24ed3a3bfeb57d6e2ab9.sol
  proxy_of: "0x10c14bf223735f7a3f7a257bf20a51555e2c81fe"
  copies: 11
  family: "0xd030894649755495aaaa6e5bdfc9f88e5fe22f92279e24ed3a3bfeb57d6e2ab9"
  upgradeable: "yes"
  admin: "0xaa4724e7f3f46f0dc954d8d67a1f5da91b8dd00a"
value:
  usd: 40
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Call execute directly, or upgrade to logic with another owner, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: name
  source: "0x03abd300003773baf64026528e082c70f61bb79d"
  file: "contracts/proxy/FortuneFiProxy.sol"
  line: 6
  has: "contract FortuneFiProxy is ERC1967Proxy {"
  says: the proxy's own verified source names it FortuneFiProxy
  for:
  - evidence-1
  - evidence-3
  - name
- id: owner
  call: "0x03abd300003773baf64026528e082c70f61bb79d"
  fn: owner()(address)
  is: "0xaa4724e7f3f46f0dc954d8d67a1f5da91b8dd00a"
  says: the account's owner
  for:
  - admin
  - justification
  - what
  - whose
- id: owner-code
  code: "0xaa4724e7f3f46f0dc954d8d67a1f5da91b8dd00a"
  is: empty
  says: the owner has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0xaa4724e7f3f46f0dc954d8d67a1f5da91b8dd00a"
  is: 1
  says: the owner has sent one transaction
  for:
  - notes
- id: entrypoint
  call: "0x03abd300003773baf64026528e082c70f61bb79d"
  fn: entryPoint()(address)
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: the account trusts EntryPoint v0.6
  for:
  - what
- id: no-1271
  bytecode: "0x10c14bf223735f7a3f7a257bf20a51555e2c81fe"
  has: "1626ba7e"
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: execute-str
  bytecode: "0x10c14bf223735f7a3f7a257bf20a51555e2c81fe"
  has: "6163636f756e743a206e6f74204f776e6572206f7220456e747279506f696e74"
  says: the runtime code holds the revert text of execute's caller check
  for:
  - evidence-2
  - what
- id: exec-owner
  call: "0x03abd300003773baf64026528e082c70f61bb79d"
  data: "0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xaa4724e7f3f46f0dc954d8d67a1f5da91b8dd00a"
  is: 0x
  says: the owner can call execute directly and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: "0x03abd300003773baf64026528e082c70f61bb79d"
  data: "0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "account: not Owner or EntryPoint"
  says: another address cannot call execute
  for:
  - evidence-2
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x03abd300003773baf64026528e082c70f61bb79d"
  is: "26748336813939681"
  says: the account holds 0.0267 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; direct calls are unaffected
  for:
  - action
  - justification
  - what
- id: validate-sel
  bytecode: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount clone: validateUserOp recovers the owner by ECDSA with no ERC-1271 selector; execute passes for the owner and reverts for others on chain."
  claims: "16443e058e3147f0e14385b19e38d104e50c51b9bba8ed7d5f38aadd76b0f646"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "d76e2a7cc589b8897220aec46021c4c5fd6126f579af82bebc8f51221f9ce541"
related: []
---

## What happens

This account (FortuneFiProxy by its source) runs user operations signed by its owner with ECDSA, but the owner can also call execute directly. If the owner's account takes real code, signed operations stop; the direct call keeps moving funds, and no vouch can be set in the bundler's validation.

## Evidence

- No ERC-1271 selector exists anywhere in the [implementation](code/d030894649755495aaaa6e5bdfc9f88e5fe22f92279e24ed3a3bfeb57d6e2ab9.sol), so a signer with code is never asked to answer for itself.
- [execute](code/d030894649755495aaaa6e5bdfc9f88e5fe22f92279e24ed3a3bfeb57d6e2ab9.sol) accepts a direct call from the owner, confirmed on chain; another address cannot call it.
- The account's own [FortuneFiProxy source](https://etherscan.io/address/0x03abd300003773baf64026528e082c70f61bb79d#code) names the account itself; it holds 0.0267 ETH.

## Reviewer notes

### Mechanism

The address is a 133-byte ERC-1967 proxy named FortuneFiProxy, of an unverified implementation (0x10c1...81fe), decompiled with a disassembler, whose embedded strings match the eth-infinitism SimpleAccount library exactly ("account: not Owner or EntryPoint", "account: not from EntryPoint", ECDSA error strings). validateUserOp accepts only the EntryPoint (0x5ff1...2789) as caller and rejects a user operation unless ECDSA recovers the stored owner; no ERC-1271 call exists on that path. execute and executeBatch each revert with "account: not Owner or EntryPoint" for any other caller, which on chain passes for the owner itself and reverts for an unrelated address: the owner can move the account's funds with a plain transaction, with no signature at all. The owner has no code and one transaction. initialize sets the owner once; the only way to change it is an owner-gated upgrade to new logic, which itself needs the owner to act (directly, as shown).

### Checks

- Header facts: this address alone, at block 26,590,000; 11 addresses run this code, each its own account with its own owner, sharing this same implementation.
- Ruled out: an ERC-1271 or code-first path for an owner with code: no such selector exists in the implementation.
- Ruled out: a stored-key notice with no direct call (PQ-17): execute accepts the owner's plain call, confirmed on chain for this account; the signed path is a lost shortcut, not the only way in.
- Ruled out: an own-key reading (PQ-20): the compared value is a separately stored owner address, not the address the code runs at.
- Ruled out: per-account variance: execute's caller check is part of the shared implementation, identical for every account of this family; only the stored owner address differs per account.

### History

- 2026-12-09: scaffolded and judged from a disassembly of the unverified implementation and on-chain calls.
- 2026-12-18: rewritten for the amended EIP-8151.
