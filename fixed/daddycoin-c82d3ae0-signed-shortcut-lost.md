---
id: daddycoin-c82d3ae0-signed-shortcut-lost
format: 2
title: Daddy token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755"
  name: "DaddyCoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755#code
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
  code: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  is: contract
  bytes: 4338
  says: the address runs a contract of 4,338 bytes
  for:
  - notes
- id: token-name
  call: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: name()(string)
  is: 'Daddy'
  says: the token's name on chain is Daddy
  for:
  - what
  - notes
- id: token-symbol
  call: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: symbol()(string)
  is: 'DADDY'
  says: the token's symbol on chain is DADDY
  for:
  - notes
- id: supply
  call: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: the token has a supply of 100 billion DADDY (18 decimals), whose approvals belong to its holders
  for:
  - whose
  - notes
- id: decimals
  call: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - notes
- id: no-mint
  selector: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: owner()
  absent: true
  says: the code has no owner function, so nobody can change anything
  for:
  - notes
- id: no-pause
  selector: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: paused()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: no-impl-slot
  storage: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the code is not behind a proxy
  for:
  - notes
- id: permit-sel
  selector: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: src-name
  source: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  file: src/Daddy.sol
  line: 6
  has: contract DaddyCoin is ERC20Permit
  says: the verified source names the contract and makes it an ERC20Permit token
  for:
  - name
  - what
  - notes
- id: src-permit
  source: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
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
  source: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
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
  call: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  data: '0xd505accf000000000000000000000000bd6ecf0d71a8b0b7d0df878cd3a606b46ac49a7000000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c90c91e69fe7cfc6e21f2206639f492da931edbb8cf1e596687825e269ca421156f876ec10506857212c1ed263b4476575c0a94289201ad1b2a5fc506c26d44da'
  is: 0x
  says: a permit signed by the owner's own key (a throwaway key, owner 0xbd6ecf0d71a8b0b7d0df878cd3a606b46ac49a70) is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '28'
  - '0x90c91e69fe7cfc6e21f2206639f492da931edbb8cf1e596687825e269ca42115'
  - '0x6f876ec10506857212c1ed263b4476575c0a94289201ad1b2a5fc506c26d44da'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: permit compares the recovered address with the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755'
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
  note: "tools/verify_card.py, another model, from --prepare: Daddy.sol is a plain ERC20Permit: permit needs ECDSA.recover == owner (ERC20Permit.sol:64-65), approve is direct, no 1271, no owner/pause/proxy; live, fixed supply."
  claims: "1916661d0d74d288e19fc02df1614ca3de7baeeea4df6a08a723ccc254209bf2"
related:
- simpleerc20-28b43365-signed-shortcut-lost
---

## What happens

Daddy lets a holder approve a spender by a signed permit or by a direct approve call. Permit accepts only an ECDSA signature that recovers the owner named; nothing asks an account with code. A holder whose account takes real code loses permit but keeps approve. The 100 billion supply is fixed.

## Evidence

- In the [verified source](https://etherscan.io/address/0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755#code), permit recovers the signer with ECDSA and requires it to equal the owner; a call accepts the owner's own signature and refuses it for another owner.
- The same [source](https://etherscan.io/address/0xc82d3ae0af6eec6ea40611aaf44e1d1a0c24e755#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Verified OpenZeppelin-style ERC20Permit (checks src-name, src-permit, src-approve, token-name, token-symbol, decimals, supply). permit (permit-sel) recovers the signer with ECDSA and requires it to equal owner (src-permit, permit-wrong-owner); a throwaway key's own permit is accepted (permit-ok). approve sets the caller's allowance with no signature (src-approve, approve-call). Under EIP-8151 recovery fails for an owner with real code, so permit reverts for it while approve still works; an EIP-7702 delegation still recovers. The token is live: the supply is fixed (supply, no-mint), with no owner, pause or proxy (no-owner, no-pause, no-impl-slot).

### Checks

- code, token-name, token-symbol, supply, decimals: header facts read at block 26,438,999.
- no-1271, no-1271-oz: neither 0x1626ba7e nor 0x0b135d3f occurs in the runtime code, so no ERC-1271 path.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, every fact re-read at this address.
- 2026-12-12: #2043: second reading by another reader: every check re-run at block 26438999; text reduced to what the checks show.
