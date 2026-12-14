---
id: bogdan-c3a195f5-signed-shortcut-lost
format: 2
title: BOGDAN holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xc3a195f5ad5753307f228553da73177e44095b88"
  name: "Bogdan"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc3a195f5ad5753307f228553da73177e44095b88#code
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
  code: '0xc3a195f5ad5753307f228553da73177e44095b88'
  is: contract
  bytes: 4338
  says: the address runs a contract of 4,338 bytes
  for:
  - notes
- id: token-name
  call: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: name()(string)
  is: 'BOGDAN'
  says: the token's name on chain is BOGDAN
  for:
  - what
  - notes
- id: supply
  call: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: totalSupply()(uint256)
  is: '420690000000000000000000000000000'
  says: the token has a nonzero supply (420.69 trillion whole tokens at 18 decimals), whose approvals belong to its holders
  for:
  - whose
  - notes
- id: no-mint
  selector: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-pause
  selector: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: paused()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: permit-sel
  selector: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xc3a195f5ad5753307f228553da73177e44095b88'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0xc3a195f5ad5753307f228553da73177e44095b88'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: src-name
  source: '0xc3a195f5ad5753307f228553da73177e44095b88'
  file: Bogdan.sol
  line: 7
  has: contract Bogdan is ERC20, ERC20Permit
  says: the verified source names the contract and makes it an ERC20Permit token
  for:
  - what
  - notes
- id: src-permit
  source: '0xc3a195f5ad5753307f228553da73177e44095b88'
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
  source: '0xc3a195f5ad5753307f228553da73177e44095b88'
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
  call: '0xc3a195f5ad5753307f228553da73177e44095b88'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c93b22460c7933c63a3e769e4daeaac6a03a6c63f6e444f5348fdbd0727d49abc78f4e6a0ac00e9fdfcc89616d47227ff13c3f9709407261f3d8169d18b0fa661'
  is: 0x
  says: a permit signed by the owner's own key (a throwaway key, owner 0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a) is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xc3a195f5ad5753307f228553da73177e44095b88'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '28'
  - '0x93b22460c7933c63a3e769e4daeaac6a03a6c63f6e444f5348fdbd0727d49abc'
  - '0x78f4e6a0ac00e9fdfcc89616d47227ff13c3f9709407261f3d8169d18b0fa661'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: permit compares the recovered address with the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xc3a195f5ad5753307f228553da73177e44095b88'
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (ERC20Permit.sol:64-65), direct approve exists (ERC20.sol:136-138), no 1271 path, token live; all 17 checks ok"
  claims: "a131ec77ca8486ad06725197e9583f7a7f9178c51f6390bdd77a39ec25b135a0"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (ERC20Permit.sol:64-65), no ERC-1271 path, and direct approve (ERC20.sol:136-138) stays; token live, no pause/owner; all 17 checks ok."
  claims: "018deb637f2b46135a927200cac3f465613f2e820b4d3e97df0cb2b31061aa40"
related:
- simpleerc20-28b43365-signed-shortcut-lost
---

## What happens

The BOGDAN token lets a holder approve a spender by a signed permit or by a direct approve call. Permit accepts only an ECDSA signature that recovers the owner named in the call; it never asks an account with code. A holder whose account takes real code loses permit but keeps approve.

## Evidence

- In the [verified source](https://etherscan.io/address/0xc3a195f5ad5753307f228553da73177e44095b88#code), permit recovers the signer with ECDSA and requires it to equal the owner; a call accepts the owner's own signature and refuses it for another owner.
- The same [source](https://etherscan.io/address/0xc3a195f5ad5753307f228553da73177e44095b88#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Verified ERC20 with ERC20Permit (Bogdan.sol:7). permit (0xd505accf) recovers the signer with ECDSA.recover and requires it to equal owner, else reverts 'ERC20Permit: invalid signature' (ERC20Permit.sol:64-65). approve sets the caller's allowance with no signature (ERC20.sol:136-138). Under EIP-8151 the recovery fails for an owner with real code, so permit reverts for it while approve still works; an EIP-7702 delegation still recovers. Liveness: the token is live, with a nonzero supply and no pause function.

### Checks

- code, token-name, supply: a 4,338-byte contract named BOGDAN with a nonzero supply.
- permit-sel, src-permit, permit-ok, permit-wrong-owner: permit exists, recovers by ECDSA, accepts the owner's own signature and refuses it for another owner.
- no-1271, no-1271-oz: neither ERC-1271 selector form is in the runtime code, so a signer with code is never asked.
- approve-sel, src-approve, approve-call: a direct approve with no signature works.
- no-owner, no-mint, no-pause: no owner, mint or pause selector in the code.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, every fact re-read at this address.
- 2026-12-12: #2043: second reading by another reader: every check re-run at block 26438999; text reduced to what the checks show.
