---
id: mirrorly-10f5ee2a-signed-shortcut-lost
format: 2
title: Mirrorly holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x10f5ee2a24f169fd202397cd23f2d31eea7fb901"
  name: "Mirrorly"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10f5ee2a24f169fd202397cd23f2d31eea7fb901#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call.
evidence_level: source
checks:
- id: code
  code: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  is: contract
  bytes: 4338
  says: the address runs a contract of 4,338 bytes
  for:
  - notes
- id: token-name
  call: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: name()(string)
  is: 'Mirrorly'
  says: the token's name on chain is Mirrorly
  for:
  - what
  - notes
- id: supply
  call: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply of 1 billion MRL (18 decimals), whose approvals belong to its holders
  for:
  - whose
  - notes
- id: no-mint
  selector: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-pause
  selector: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: paused()
  absent: true
  says: the code has no pause switch, so nothing stops permit from running
  for:
  - what
  - notes
- id: permit-sel
  selector: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: src-name
  source: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  file: Mirrorly.sol
  line: 1869
  has: contract Mirrorly is ERC20, ERC20Permit
  says: the verified source names the contract and makes it an ERC20Permit token
  for:
  - what
  - notes
- id: src-permit
  source: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  file: Mirrorly.sol
  lines:
  - 1820
  - 1821
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  file: Mirrorly.sol
  lines:
  - 1525
  - 1527
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cbab8382297db95bfe0517a6b80aed8c6c5fce2d6d912fd5a1e096222424bfe6e3da3699ab3206326ccc95caaef9df29e44ce4351eb4e936661a3a16035f20cca'
  is: 0x
  says: a permit signed by the owner's own key (a throwaway key, owner 0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a) is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '28'
  - '0xbab8382297db95bfe0517a6b80aed8c6c5fce2d6d912fd5a1e096222424bfe6e'
  - '0x3da3699ab3206326ccc95caaef9df29e44ce4351eb4e936661a3a16035f20cca'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: permit compares the recovered address with the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x10f5ee2a24f169fd202397cd23f2d31eea7fb901'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  says: a holder can approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (Mirrorly.sol:1820-1821, permit-wrong-owner reverts), no 1271, owner or pause; direct approve (1525-1527) stays, so PQ-19 fits"
  claims: "8ad3980933acf4b5614ab9940a2f7ce2ca85e5505b7e0fd60eb472582aca41e2"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (Mirrorly.sol:1820-1821, permit-wrong-owner reverts), no 1271, no owner or pause; direct approve (1525-1527, approve-call) stays."
  claims: "be5e64f3e374d0fc185209546d601007c5b8d6a6e102ec2843ba17a206df6bb5"
related:
- simpleerc20-28b43365-signed-shortcut-lost
---

## What happens

The Mirrorly token lets a holder approve a spender by signed permit or by a direct call. Permit accepts only an ECDSA signature recovering the owner; it has no pause switch and no owner. A holder whose account takes real code loses permit but keeps approve.

## Evidence

- In the [verified source](https://etherscan.io/address/0x10f5ee2a24f169fd202397cd23f2d31eea7fb901#code), permit recovers the signer with ECDSA and requires it to equal the owner.
- The same [source](https://etherscan.io/address/0x10f5ee2a24f169fd202397cd23f2d31eea7fb901#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Verified OpenZeppelin-style ERC20 with ERC20Permit (src-name). permit (permit-sel) recovers the signer with ECDSA.recover and requires it to equal owner (src-permit); permit-ok shows a permit signed by a throwaway key for its own address accepted, permit-wrong-owner shows the same signature refused for another owner. approve sets the caller's allowance with no signature (src-approve, approve-call). Under EIP-8151 the recovery fails for an owner with real code, so permit reverts for it while approve still works; an EIP-7702 delegation still recovers.

### Checks

- code: the runtime code is 4,338 bytes (code); the source is the verified Mirrorly.sol (src-name, src-permit, src-approve).
- state: no-owner, no-mint and no-pause show no owner, mint or pause function; supply shows the token's supply (supply); permit is live.
- no-1271 and no-1271-oz: neither 0x1626ba7e nor 0x0b135d3f occurs in the runtime code, so no ERC-1271 path for owners with code.
- Not read: gas used by the recovery (ECDSA.recover passes the remaining gas in the OpenZeppelin source; no replay was run).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, every fact re-read at this address.
- 2026-12-12: #2043: second reading by another reader: every check re-run at block 26438999; text reduced to what the checks show.
