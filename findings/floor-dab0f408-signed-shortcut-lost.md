---
id: floor-dab0f408-signed-shortcut-lost
format: 2
title: FLOOR permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  name: FLOOR
  code: verified
  code_url: https://etherscan.io/address/0xdab0f4088a149135a4ed71e1500c456ccb6605a5#code
  copies: 2
  family: c322f775ed50bb58f2c1f70ac4a51525
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit
  source: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no FLOOR exists at this address at the block
  for:
  - what
- id: mint
  source: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  file: src/contracts/tokens/Floor.sol
  line: 28
  has: function mint(address to, uint amount) public onlyRole(FLOOR_MANAGER)
  says: a FloorManager role holder can mint new FLOOR
  for:
  - what
- id: registry
  call: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  fn: registry()(address)
  is: '0x601D281E3d68324449141212FB6802fC81d38C2F'
  says: the token asks this registry who holds a role
  for:
  - what
- id: registry-code
  code: '0x601d281e3d68324449141212fb6802fc81d38c2f'
  is: contract
  says: the registry is a deployed contract at the block
  for:
  - what
- id: no-1271
  selector: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
- id: no-proxy
  storage: '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdab0f4088a149135a4ed71e1500c456ccb6605a5'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dab0f408, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FLOOR token: permit (ERC20Permit.sol 64-65) checks the signer with ECDSA only, no ERC-1271; approve
    is direct. A holder whose account takes real code loses permit only. Re-rated LOW to INFORMATIONAL PQ-19. Supply
    0 at the block; a FloorManager role holder in registry 0x601d... can mint, so it stays a candidate with the
    open question of who holds that role and whether this is a retired Floor deployment. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: permit is ECDSA only, approve is direct, supply is 0 with a role-gated mint. Candidate with an open role question; INFORMATIONAL PQ-19 fits."
  claims: "03c0a44e385dbcd3e188d63107cbecbf6c8b5763ea5f5ae7d030701f74666f06"
related: []
---

## What happens

This FLOOR token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. No FLOOR exists here at the block; a FloorManager role holder in its registry can mint.

## Evidence

- [permit](https://etherscan.io/address/0xdab0f4088a149135a4ed71e1500c456ccb6605a5#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xdab0f4088a149135a4ed71e1500c456ccb6605a5#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) checks the deadline, hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 139 calls ecrecover) and requires it to equal owner, then calls _approve. approve (ERC20.sol, lines 136-140) does the same _approve for msg.sender without a signature, so a holder whose account takes real code keeps the act by a direct call. totalSupply is 0 at the block; mint (Floor.sol line 28) is gated by the FloorManager role in the immutable registry, which has code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature(bytes32,bytes) selector and permit has no code-size branch.
- Ruled out: a proxy or implementation: the EIP-1967 implementation slot is empty and the code is a standalone token deployed with its own constructor.
- Ruled out: funds at the address: it holds no ETH at the block.

### Questions

- Which account, if any, holds the FloorManager role in registry 0x601d281e3d68324449141212fb6802fc81d38c2f at the block (only RoleGranted logs show it), and is this token a retired deployment of Floor beside the other address running its code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
