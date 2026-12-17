---
id: tickets-a2576894-signed-shortcut-lost
format: 2
title: Opulous Ticket holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit checks the holder's ECDSA key only; a holder with real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2576894493e5c2da06dc62df6789d95ecc49581'
  name: Tickets
  code: verified
  code_url: https://etherscan.io/address/0x2eb325f16bb88bf762165bb02ad36d3088529537#code
  proxy_of: '0x2eb325f16bb88bf762165bb02ad36d3088529537'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to use approve instead of permit; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: impl
  storage: '0xa2576894493e5c2da06dc62df6789d95ecc49581'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002eb325f16bb88bf762165bb02ad36d3088529537'
  says: the proxy runs the Tickets implementation 0x2eb325f1 at the block
  for:
  - what
- id: name
  call: '0xa2576894493e5c2da06dc62df6789d95ecc49581'
  fn: name()(string)
  args: []
  is: Opulous Ticket
  says: the token behind the proxy names itself Opulous Ticket
  for:
  - what
- id: supply
  call: '0xa2576894493e5c2da06dc62df6789d95ecc49581'
  fn: totalSupply()(uint256)
  args: []
  is: '1000050000000000000000000'
  says: the token has 1,000,050 OPT in supply at the block
  for:
  - what
- id: permit-ecdsa
  source: '0x2eb325f16bb88bf762165bb02ad36d3088529537'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  call: '0xa2576894493e5c2da06dc62df6789d95ecc49581'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature recovers to another address than the holder reverts, even sent by the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x2eb325f16bb88bf762165bb02ad36d3088529537'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of the caller directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xa2576894493e5c2da06dc62df6789d95ecc49581'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve from an arbitrary account succeeds at the block
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a2576894b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Opulous Tickets proxy (implementation 0x2eb325f1), 1,000,050 OPT: permit accepts only the holder''s
    ECDSA signature, approve stays open, not paused: PQ-19 INFORMATIONAL notice. Its operator-signed claim/buy/bridge/redeem
    paths are a separate PQ-17 issue. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer == owner (ERC20PermitUpgradeable.sol:71-72), reverting with that reason at the block, and a direct approve returns true at the block"
  claims: "9f7bed70f2e4ab5e288683cba4de9b2f012f5c6a31c2686b365937b93e99668d"
related: []
---

## What happens

Opulous Ticket (OPT) is a token with 1,000,050 OPT in supply and an ERC-2612 permit. Permit accepts only an ECDSA signature that recovers to the holder. A holder whose account takes real code loses that gasless approval and keeps approve by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x2eb325f16bb88bf762165bb02ad36d3088529537#code) recovers the signer with ECDSA and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x2eb325f16bb88bf762165bb02ad36d3088529537#code) sets the caller's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to Tickets (EIP-1967 slot). permit in ERC20PermitUpgradeable (lines 56-75) checks the deadline, hashes the request with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71) and requires it to equal owner (line 72) before _approve. There is no ERC-1271 branch. approve (ERC20Upgradeable lines 141-144) sets the allowance of msg.sender directly. permit is not behind whenNotPaused, and paused() is false at the block anyway. A permit whose signature recovers to another address reverts with ERC20Permit: invalid signature; approve called from an arbitrary address returns true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 56-75 of ERC20PermitUpgradeable).
- Ruled out: a separate issue on the same contract: claimTickets, buyTickets, bridgeTickets and redeemBridgedTickets accept a signature from an OPERATION_ROLE holder (Ticket.sol lines 174-330), a stored role a DEFAULT_ADMIN_ROLE holder can change; that is a rotate-signer notice for its own row, not folded here.
- Ruled out: unused address: the proxy is initialized and in use, totalSupply is 1,000,050 OPT and getTrack shows 878,260 minted and 251,331 claimed.
- Ruled out: other copies: review/data/runs.tsv.gz and copies_at_block.tsv.gz list only this proxy as running implementation 0x2eb325f1; the implementation disables its initializers in its constructor.
- Ruled out: breaks by itself: no fixed gas amount; ECDSAUpgradeable uses a plain ecrecover with all gas, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
