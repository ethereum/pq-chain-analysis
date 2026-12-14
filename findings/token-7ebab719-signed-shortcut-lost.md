---
id: token-7ebab719-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder's own move to real code loses the gasless approval; a direct approve stays open, so
  this is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x7ebab7190d3d574ce82d29f2fa1422f18e29969c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 370
impact: liveness
action: Warn holders that permit stops once their account takes real code, and that a direct approve from the account
  still works.
evidence_level: source
checks:
- id: supply
  call: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: 10,000,000 SQUILL are issued at the block, so holders rely on the token
  for:
  - what
- id: permit-fn
  selector: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token carries the permit function
  for:
  - action
  - evidence-1
  - what
- id: permit-works
  call: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x600ca40ef59deaa182c57d9bb66fc67b12b6e6ed'
  - '0x0000000000000000000000000000000000000003'
  - 1
  - 2000000000
  - 28
  - '0x725fb42f22fba006d038ff24b9ebc0b4ab02126b7fc1db6c24eebc6dcc1e5290'
  - '0x6ee5fb39d14d24a7915ed52792a34020bbd91ddcf970456f78069678f673d234'
  is: null
  says: a valid signature for an account with no code sets an allowance through permit
  for:
  - what
- id: permit-delegated
  call: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - '0x0000000000000000000000000000000000000003'
  - 1
  - 2000000000
  - 27
  - '0xcd31b681c7eb912b511d73ea15ac2869ec1b88168d2f487b0cec1d9ed26706ca'
  - '0x7e4f15ef943dfd648f2c874e8f15adff93ace6ec35728bc2202561bc09233314'
  is: null
  says: the same call succeeds for an owner whose account holds an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: permit-live
  call: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'erc20: expired deadline'
  says: permit runs at this address and stops at its deadline check
  for:
  - notes
- id: recover
  source: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  file: contracts/imports/ecdsa.vy
  line: 135
  has: 'signer: address = ecrecover(hash, v, r, s)'
  says: the signature is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty-revert
  source: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  file: contracts/imports/ecdsa.vy
  line: 136
  has: 'assert signer != empty(address), "ecdsa: invalid signature"'
  says: a recovery that returns no address makes permit revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  file: contracts/Token.vy
  line: 394
  has: 'assert signer == owner, "erc20: invalid signature"'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare-call
  call: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000009'
  - '0x0000000000000000000000000000000000000003'
  - 1
  - 2000000000
  - 28
  - '0x725fb42f22fba006d038ff24b9ebc0b4ab02126b7fc1db6c24eebc6dcc1e5290'
  - '0x6ee5fb39d14d24a7915ed52792a34020bbd91ddcf970456f78069678f673d234'
  reverts_with: 'erc20: invalid signature'
  says: a valid signature naming another owner is rejected by the comparison
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  file: contracts/Token.vy
  line: 233
  has: 'def approve(spender: address, amount: uint256) -> bool:'
  says: the same allowance can be set by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msg-sender
  source: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  file: contracts/Token.vy
  line: 258
  has: self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance, with no signature and no code test
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-write
  source: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  file: contracts/Token.vy
  line: 570
  has: self.allowance[owner][spender] = amount
  says: permit and approve write the same allowance entry
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector either
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  has: 0b135d3f
  absent: true
  says: nor the shifted selector form OpenZeppelin compiles
  for:
  - evidence-1
  - what
- id: no-fixed-gas
  bytecode: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  has: 60015afa
  says: the precompile call is made with GAS, not a fixed amount
  for:
  - notes
- id: approve-code-caller
  call: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000003'
  - 1
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: a caller with real code sets its own allowance through approve
  for:
  - action
  - evidence-2
  - what
- id: code-caller
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the caller in the check above holds real code
  for:
  - action
  - evidence-2
  - what
- id: delegation
  code: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: delegation
  bytes: 23
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: this account holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: owner-zero
  call: '0x7ebab7190d3d574ce82d29f2fa1422f18e29969c'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner remains, so no admin can pause or replace the token
  for:
  - notes
- id: eip-7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change still returns an address that holds only a delegation indicator
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ebab719, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Squill (SQUILL), a Vyper token at 0x7ebab719, verified, not a proxy, owner() zero. permit (Token.vy
    350-396) recovers through snekmate ecdsa._recover_vrs (ecdsa.vy 135-136: ecrecover, then assert signer != empty,
    so EIP-8151''s empty answer reverts) and requires the recovered address to equal the owner named in the call
    (394); approve (233/258) writes msg.sender''s allowance with no signature and no code test. A holder whose account
    takes real code loses the gasless approval and keeps approve; an EIP-7702 delegation still recovers (the evidence
    account is a 23-byte delegation and its permit succeeded at the block). PQ-19, INFORMATIONAL, liveness; nothing
    is held here and the 10,000,000 SQUILL supply is the holders'' own. The path is live: a valid permit succeeds,
    an expired one reverts on the deadline, and no pause exists. No replay is cited (the dossier lists none), so
    evidence_level is source. Refuter re-read the permit, the recovery, approve, the absent ERC-1271 selectors (including
    OpenZeppelin''s shifted 0b135d3f form) and the zero owner, and agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers through the precompile, reverts on an empty answer and requires the recovered address to equal the owner (Token.vy 394), the runtime has no ERC-1271 selector, and approve from the account stays open (Token.vy 233), so only a holder's own migration loses the gasless approval."
  claims: "94c8f6f0101a1a07429a09ffda2a6c440a6e3dcae609aed372c904525558163c"
related: []
---

## What happens

This token has 10,000,000 SQUILL issued; permit approves a spender by signature, not a transaction. The recovered address must equal the owner named in the call; no contract signature is asked. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation works.

## Evidence

- [permit](https://etherscan.io/address/0x7ebab7190d3d574ce82d29f2fa1422f18e29969c#code) recovers the signer with the precompile and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x7ebab7190d3d574ce82d29f2fa1422f18e29969c#code) sets the caller's own allowance without a signature, and a caller with real code succeeds.
- [This account](https://etherscan.io/address/0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266#code) holds 23 bytes of delegation code, and its permit call succeeds at the block.

## Reviewer notes

### Mechanism

permit (contracts/Token.vy lines 350-396) checks the deadline, takes the owner's nonce, builds the EIP-712 digest and calls ecdsa._recover_vrs (line 391). That reaches ecdsa._try_recover_vrs (contracts/imports/ecdsa.vy lines 116-138), whose recovery is Vyper's ecrecover builtin (line 135); line 136 reverts when it returns the zero address. Token.vy line 394 then reverts unless the recovered address equals the owner named in the call, and _approve writes allowance[owner][spender] (line 570). The runtime code has one call to address 0x01 (at byte 0x152b: PUSH1 1, GAS, STATICCALL), so it forwards all gas and the change's higher price fails nothing here. Neither isValidSignature selector (0x1626ba7e, legacy 0x20c13b0b, or the 0x0b135d3f form) is in the runtime code and the source has no such branch, so a signer with real code is not asked. approve (line 233) sets the caller's own allowance (line 258) with no signature and no test on the caller's code; a call from a contract returns true. permit has no owner gate and owner() is the zero address, so no admin can pause or replace the token: the signed path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (0x1626ba7e, 0x20c13b0b and the 0x0b135d3f form are absent) and the source has no such branch, so a signer with real code is not asked another way.
- Ruled out: A fixed gas amount: the only call to the precompile forwards GAS (PUSH1 1, GAS, STATICCALL at byte 0x152b), so the change's higher price fails nothing by itself; the study's scan records no constant gas for this code.
- Ruled out: A signature another party holds and acts on later: permit checks and uses the signature in the same call, so nothing is re-checked on chain afterwards (PQ-15 does not apply).
- Ruled out: A closed or dormant path: a call with an expired deadline reverts on that deadline alone, a valid permit for an account with no code succeeds at the block, and owner() is the zero address, so no admin can pause or replace the token.
- Ruled out: A direct call that a holder with real code cannot make: approve is public, has no test on the caller's code, and a call from a contract address returns true.
- Ruled out: Another signed function: the source has one ecrecover call (ecdsa.vy line 135) and permit is the only function that reaches it.
- Ruled out: A copy in use elsewhere: this address runs the code alone (copies 1) and is in use (370 transactions in the 90 days before the block).
- Ruled out: A first-study permit card: the row is the migration notice for a permit beside a direct approve, so only the signed shortcut is lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
