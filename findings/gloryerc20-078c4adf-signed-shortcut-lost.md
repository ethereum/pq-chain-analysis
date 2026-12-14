---
id: gloryerc20-078c4adf-signed-shortcut-lost
format: 2
title: GLORY permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed permit stops once its account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  name: GloryERC20
  code: verified
  code_url: https://etherscan.io/address/0x078c4adf3fee52eb77f6018d9805dfc69e911d39#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, before moving a holder account to real
  code.
evidence_level: source
checks:
- id: inherit
  source: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  file: contracts/GloryERC20.sol
  line: 13
  has: contract GloryERC20 is ERC20, ERC20Permit, WithPermissions {
  says: the token inherits ERC20Permit and not ERC20Votes
  for:
  - what
- id: recover
  source: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 57
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit checks only the deadline, recovers the signer with ECDSA, requires it to equal the owner and approves
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - what
- id: permitok
  call: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b2df084ec48e0450eae32936e7bba3772de1e39d419b0ad83bad1d87f8b5885592608e475be3682230d281235b11a4c641a67f63120366d614205dc69f7588f50'
  is: 0x
  says: 'a permit signed by a throwaway key for its own address is accepted at the block: the signed path is live'
  for:
  - justification
  - what
- id: permitstub
  call: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001be8781188f6b024f11f0af5d63906102383f3941cba944fa7d93950b5930fcf3d08bcc672b43416d792e10989705a87086b2ac8619481935616f44662f09120e7'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a permit signed by another key is refused even when the owner''s address holds code that answers ERC-1271:
    no ERC-1271 branch'
  for:
  - justification
  - what
- id: no1271
  selector: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: nodelegate
  selector: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no delegateBySig
  for:
  - notes
- id: approve
  call: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x668b4a7c58303e1f5c6c34c47f91e53a3fdb04dc'
  is: true
  says: a holder calls approve directly and it returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  fn: totalSupply()(uint256)
  is: '50000000000000000000000000'
  says: 50,000,000 GLORY are in supply
  for:
  - evidence-2
- id: holder
  call: '0x078c4adf3fee52eb77f6018d9805dfc69e911d39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x668b4a7c58303e1f5c6c34c47f91e53a3fdb04dc'
  is: '45264767196620426946088'
  says: one holder at the block has 45,264.77 GLORY
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-078c4adf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GLORY token: permit accepts only ECDSA, no ERC-1271; a holder whose account takes real code loses
    permit and keeps approve. INFORMATIONAL PQ-19; live (only deadline and nonce guard it, no pause). Refuter agreed;
    no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol:57-67), no 1271 (no1271, permitstub); live per permitok; approve (ERC20.sol:136-140) stays direct"
  claims: "a342ef5d5daa9b285f13db699e33f25c860e01ea75d8944d8e7195545a78ebb0"
related: []
---

## What happens

The GLORY token accepts a permit signed with the holder's ECDSA key; only the signer's deadline and nonce guard it, so the path is live. A holder whose account takes real code loses it: the token never asks it through ERC-1271. An EIP-7702 delegation still works. A direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x078c4adf3fee52eb77f6018d9805dfc69e911d39#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 selector.
- [Token page](https://etherscan.io/token/0x078c4adf3fee52eb77f6018d9805dfc69e911d39): 50,000,000 GLORY are in supply; one holder alone has 45,264.77.

## Reviewer notes

### Mechanism

GloryERC20 inherits ERC20 and OpenZeppelin ERC20Permit (GloryERC20.sol line 13); it does not inherit ERC20Votes, so there is no delegateBySig. permit (ERC20Permit.sol lines 57-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover) and requires signer == owner, then calls _approve. No pause, role or flag guards permit or _approve. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert; approve (ERC20.sol lines 136-140) is the direct path with the same effect.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: a bad signature is refused even when the owner's address holds code returning the ERC-1271 magic value (permitstub), and the selector 0x1626ba7e is absent (no1271).
- Ruled out: a second signed path: delegateBySig is absent from the code (nodelegate).
- Ruled out: a dormant or closed path: permit with a fresh throwaway key succeeds at the block (permitok); no guard beyond the signer's deadline and nonce exists in the source.
- Ruled out: a gas or break-by-itself issue: the dossier lists no replays and no fixed gas amount; OpenZeppelin's ECDSA calls the precompile with all gas.
- Ruled out: holdings: the card makes no claim about what the address holds; value.usd is 0 from the scaffold.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
