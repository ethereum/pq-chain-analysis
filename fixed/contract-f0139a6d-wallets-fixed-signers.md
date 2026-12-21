---
id: contract-f0139a6d-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if two owners move to real code; until then two owners can sign out any ETH it gets.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  code: bytecode
  code_url: https://etherscan.io/address/0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Send nothing more to this wallet, and have two owners sign out any ETH it receives before two of them move
  to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 806301173672146100de5780631398a5f61461021457806385b2566a1461023f578063a0e67e2b14610355578063c26e69ca146103c1578063c6a2a9f1146104f7578063d74f8edd14610522
  says: the dispatcher lists eight functions; none sets owners or the required count
  for:
  - what
- id: ecrec
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 6020810390808403906000865af1158015
  says: each signature is recovered by a call to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: validate
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 600080858481518110151561120e57fe5b9060200190602002015173ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16151561126b57600080fd
  says: each recovered address must be flagged as a stored owner, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 73ffffffffffffffffffffffffffffffffffffffff1684838151811015156112b457fe5b9060200190602002015173ffffffffffffffffffffffffffffffffffffffff1614156112df57600080fd
  says: two equal recovered addresses make the call revert
  for:
  - evidence-1
- id: counts
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 600180549050875111151515610f6a57600080fd5b600254875110151515610f7c57600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: nowrite
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: '6001600354016003819055'
  says: the spend increments the nonce in slot 3, the pattern of every storage write in the runtime
  for:
  - action
  - what
- id: no1271a
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: mint
  selector: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  fn: mint(uint256)
  says: the code calls mint on a target
  for:
  - what
- id: redeem
  selector: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  fn: redeem(uint256)
  says: the code calls redeem on a target
  for:
  - what
- id: approve
  selector: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  fn: approve(address,uint256)
  says: the code calls approve on a target
  for:
  - what
- id: owners
  call: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  fn: getOwners()(address[])
  is:
  - '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  - '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  says: the wallet has three owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: required
  call: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spendnonce
  call: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  fn: getSpendNonce()(uint256)
  is: 0
  says: 'the spend nonce is 0: no signed action has gone through'
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  is: 100000
  says: the wallet holds 0.1 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  is: 0
  says: the wallet holds no ETH
  for:
  - action
- id: c0
  code: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: empty
  says: owner 1 has no code
  for:
  - justification
- id: c1
  code: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: empty
  says: owner 2 has no code
  for:
  - justification
- id: c2
  code: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: empty
  says: owner 3 has no code
  for:
  - justification
- id: n0
  nonce: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - notes
- id: n1
  nonce: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: 0
  says: owner 2 has never sent a transaction
  for:
  - notes
- id: n2
  nonce: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: 2
  says: owner 3 has sent two transactions
  for:
  - notes
- id: transfer-needs-32
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 5af11580156106b2573d6000803e3d6000fd5b505050506040513d60208110156106c857600080fd
  says: after the token transfer call in spendERC20 the wallet reverts when the call returns under 32 bytes
  for:
  - what
- id: usdt-transfer-empty
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb000000000000000000000000b7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f00000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  is: 0x
  says: USDT's transfer from this wallet succeeds but returns no data
  for:
  - what
- id: approve-needs-32
  bytecode: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  has: 5af1158015610d08573d6000803e3d6000fd5b505050506040513d6020811015610d1e57600080fd
  says: after the approve call in compoundAction the wallet reverts when the call returns under 32 bytes
  for:
  - what
- id: usdt-approve-empty
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0x095ea7b3000000000000000000000000b7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f00000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3'
  is: 0x
  says: USDT's approve from this wallet returns no data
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
- who: r-f0139a6d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: two owners cannot sign the USDT out even today; spendERC20 and approve revert
    because USDT returns no data and the wallet requires 32 bytes; action: a signed USDT transfer reverts in this
    wallet; the USDT is already locked, so the card should give no USDT exit (at most: send nothing more here before
    owners migrate) (the card was edited after this answer)'
- who: reader-11, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit-style 2-of-3 wallet (disassembly): every signed path needs two distinct fixed
    owners'' ECDSA signatures recovered with all gas; only the nonce is ever written; no ERC-1271. Migration notice
    PQ-17 INFORMATIONAL, re-rated from HIGH. Refuter disagreed on two parts and was right: spendERC20 and compoundAction
    revert unless the token returns 32 bytes and USDT returns none, so the 0.1 USDT cannot leave even today. I rewrote
    justification, action (send nothing more; sign out any ETH it gets) and the holdings sentence, added the refuter''s
    four checks, and resubmitted.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: 2-of-3 fixed owners via ecrecover with all gas, only nonce written; USDT stuck checks re-run"
  claims: "cc3b7b427a67899496a5d6b543981ad10163689c977ab398ee08ae28b2f5675d"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three fixed owners lose; an owner sends spend (open to any caller) and first calls each migrated owner's wallet so it vouches; the 2,300-gas transfer goes to the destination the owners sign, so they can name an address without code."
related: []
---

## What happens

This wallet spends or calls mint, redeem or approve only on ECDSA signatures of two of its three owners, which nothing can change. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Its 0.1 USDT cannot leave even today, and it has never spent.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xf0139a6d9e704036ebfa4e14b82fa7e828af30c3#code) recovers each signature with ecrecover and needs two distinct stored owners out of three.

## Reviewer notes

### Mechanism

Unverified older Ownbit-style code (Compound action variant), read from the disassembly; heimdall's decompile was a lead. spend (0x85b2566a), spendERC20 (0x01173672) and compoundAction (0xc26e69ca, which calls mint(), mint(uint256), redeem(uint256) or approve on a target) build the signed hash, then a shared check (offset 0xf42) requires equal v/r/s lengths, a signature count at most the owner count (slot 1) and at least the required count (slot 2, 2 at the block). Each signature is recovered by a CALL to precompile 1 forwarding all remaining gas (offset 0xfcb-0x1078); the validator (offset 0x11d7) requires every recovered address to be flagged in the owner mapping (slot 0) and all recovered addresses to differ. All six SSTOREs in the runtime write only the nonce slot 3; there is no DELEGATECALL, SELFDESTRUCT or CALLER opcode. getOwners returns three EOAs and getRequired 2, so once two owners take real code no spend can pass. spendERC20 and compoundAction revert unless the token call returns at least 32 bytes, and USDT's transfer and approve return no data, so the 0.1 USDT cannot leave by any path today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither the final nor the legacy ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the disassembly has no CALLER opcode, so no function checks the caller.
- Ruled out: a way to replace owners or the required count: all six SSTOREs write the nonce slot 3; no DELEGATECALL or SELFDESTRUCT.
- Ruled out: owners already with code: all three owners are empty accounts at the block; two have never sent a transaction, the third has sent two.
- Ruled out: a fixed gas amount for the recovery: the CALL to the precompile forwards all remaining gas.
- Ruled out: other wallets with the same owners: 0x5fc5f72abf73abd13c125b7fb233af2555c48b14 shares two of these owners but is its own card; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
