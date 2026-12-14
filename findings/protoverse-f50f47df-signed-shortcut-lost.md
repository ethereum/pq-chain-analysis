---
id: protoverse-f50f47df-signed-shortcut-lost
format: 2
title: ProtoVerse token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb"
  name: "ProtoVerse"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb#code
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
  code: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  is: contract
  bytes: 4338
  says: the address runs a contract of 4,338 bytes
  for:
  - notes
- id: token-name
  call: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: name()(string)
  is: 'ProtoVerse'
  says: the token's name on chain is ProtoVerse
  for:
  - what
  - notes
- id: token-symbol
  call: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: symbol()(string)
  is: 'PVR'
  says: the token's symbol on chain is PVR
  for:
  - notes
- id: supply
  call: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: totalSupply()(uint256)
  is: '1500000000000000000000000000'
  says: the token has a supply of 1.5 billion PVR (18 decimals), whose approvals belong to its holders
  for:
  - whose
  - notes
- id: decimals
  call: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - notes
- id: no-mint
  selector: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-paused
  selector: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: paused()
  absent: true
  says: the code has no pause switch, so permit and approve cannot be switched off
  for:
  - notes
- id: permit-sel
  selector: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: src-name
  source: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  file: contracts/PVR.sol
  line: 57
  has: contract ProtoVerse is ERC20, ERC20Permit
  says: the verified source names the contract and makes it an ERC20Permit token
  for:
  - name
  - what
  - notes
- id: src-permit
  source: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  file: ERC20Permit.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  file: ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  data: '0xd505accf00000000000000000000000026615214c2f91dacf9c1d6d3b8aff5732471fece00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cfab4f5fd37d4d5f0654d59f37a50936928db0627f91e375a02e947644f45837671f8bbed04f209ec827bd03ffb83fd3d4a173db172ba7a637a83dd8839d0137c'
  is: 0x
  says: a permit signed by the owner's own key (a throwaway key, owner 0x26615214c2f91dacf9c1d6d3b8aff5732471fece) is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '28'
  - '0xfab4f5fd37d4d5f0654d59f37a50936928db0627f91e375a02e947644f458376'
  - '0x71f8bbed04f209ec827bd03ffb83fd3d4a173db172ba7a637a83dd8839d0137c'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: permit compares the recovered address with the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb'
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20Permit.sol:64-65), no 1271 selector in bytecode; direct approve works; supply exists and no pause switch, so live"
  claims: "a2b6be18c20204d92b0574cbe859d5da264403355b90a835f5fbc3e7207d7763"
related:
- simpleerc20-28b43365-signed-shortcut-lost
---

## What happens

The ProtoVerse token lets a holder approve a spender by a signed permit or by a direct approve call. Permit accepts only an ECDSA signature that recovers the owner named in the call; it never asks an account with code. A holder whose account takes real code loses permit but keeps approve.

## Evidence

- In the [verified source](https://etherscan.io/address/0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb#code), permit recovers the signer with ECDSA and requires it to equal the owner; a call accepts the owner's own signature and refuses it for another owner.
- The same [source](https://etherscan.io/address/0xf50f47dfd27c53ca607735b89e4eed6043bdf3cb#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The verified source is an ERC20 with ERC20Permit (checks `src-name`, `src-permit`, `src-approve`). `permit` (0xd505accf, `permit-sel`) recovers the signer with ECDSA.recover and requires it to equal owner (`src-permit`): `permit-ok` accepts a throwaway key's own signature, `permit-wrong-owner` refuses the same signature for another owner. `approve` sets the caller's allowance with no signature (`src-approve`, `approve-call`). Under EIP-8151 the recovery fails for an owner with real code, so permit reverts for it while approve still works; an EIP-7702 delegation still recovers. State is live: the whole supply exists (`supply`) and there is no pause switch (`no-paused`).

### Checks

- `code`, `token-name`, `token-symbol`, `decimals`, `supply`: the contract and its token facts at block 26,438,999.
- `no-1271`, `no-1271-oz`: neither 0x1626ba7e nor 0x0b135d3f occurs in the runtime code, so no ERC-1271 path for owners with code.
- `no-owner`, `no-mint`, `no-paused`: the runtime code has no owner, mint or pause selector.
- Not established: gas used by the recovery (no check reads it); holdings (no check).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, every fact re-read at this address.
- 2026-12-12: #2043: second reading by another reader: every check re-run at block 26438999; text reduced to what the checks show.
