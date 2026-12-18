---
id: ticket-4647e1a7-signed-shortcut-lost
format: 2
title: Ticket permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the gasless permit path by moving the account to real code; the direct approve call
  needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  name: Ticket
  project: archiprize
  code: verified
  code_url: https://etherscan.io/address/0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc#code
  proxy_of: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  copies: 4
  family: a09990e5d30e17c8466afaba84e09f87
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call approve directly to set an allowance when the holder's account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: executed
checks:
- id: clone
  code: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal proxy contract
  for:
  - notes
- id: clone-impl
  bytecode: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  has: 80ae1e94eaeaead1604f2c9005423a11ed0fa7bc
  says: the proxy's code names 0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc as its delegate target
  for:
  - notes
- id: permit-sel
  selector: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit function is in the code the proxy runs
  for:
  - action
  - what
- id: approve-sel
  selector: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  fn: approve(address,uint256)
  says: the direct approve function is in the code the proxy runs
  for:
  - what
- id: no-1271
  selector: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check beside ecrecover in the code the proxy runs
  for:
  - notes
- id: permit-recover
  source: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  file: contracts/ERC20PermitUpgradeable.sol
  line: 65
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signature with ecrecover
  for:
  - evidence-1
- id: permit-owner
  source: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  file: contracts/ERC20PermitUpgradeable.sol
  line: 66
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-direct
  source: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  file: contracts/ERC20Upgradeable.sol
  lines:
  - 139
  - 140
  has: function approve(address spender, uint256 amount) public virtual override returns (bool)
  says: approve sets the message sender's allowance by direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: permit-domain
  source: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  file: contracts/ControlledToken.sol
  line: 24
  has: __ERC20Permit_init("ArchiPrize ControlledToken")
  says: the permit domain is initialized with a fixed name and version
  for:
  - notes
- id: tree-key
  source: '0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc'
  file: contracts/Ticket.sol
  line: 14
  has: keccak256("ArchiPrize/Ticket")
  says: the token's source names ArchiPrize
  for:
  - project
- id: domain
  call: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x08b22d2834f78c25bc0fbea7f088283326bef8eac702b293a97e4211db9676b9'
  says: the permit domain separator is set at the block
  for:
  - notes
- id: permit-runs
  call: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  data: '0xd505accf000000000000000000000000fc2aa6d8020d8acf3069ce9febe3d2346fe08d15000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b25e4fc784291efa5a9e46b07dde3a2542416ac19f9dc4cc1a6fa873625323e437a1b06e3a5d8401e33b28ad5f5d109e8f7ce63c9366ce6de1a556a17054df2e3'
  is: ''
  says: a permit with a valid signature runs through the proxy at the block without reverting
  for:
  - what
- id: supply
  call: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  fn: totalSupply()(uint256)
  is: 2964089385293612398199
  says: about 2,964.09 tickets are outstanding at the block
  for:
  - what
  - whose
- id: controller
  call: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  fn: controller()(address)
  is: '0xF18b6F6c6271E263eb31343332EEFdeeBb6E5b8e'
  says: the controller that mints and burns the tickets is the pool at 0xF18b6F6c6271E263eb31343332EEFdeeBb6E5b8e
  for:
  - notes
- id: name-call
  call: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  fn: name()(string)
  is: ArchiPrize abARCD Ticket V3
  says: the ticket's name on chain names ArchiPrize
  for:
  - project
- id: typehash-slot
  storage: '0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135'
  slot: '0x9a'
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the stored permit typehash is the standard EIP-2612 one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4647e1a7, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-152, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: a check cannot settle it.'
- who: "reader-152"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone runs the cited implementation, permit recovers a plain ECDSA signature matched to the holder with no ERC-1271 path, a live permit call succeeded at the block, and the supply checks re-ran ok"
  claims: "4750724eba699257e71138391d2c933049b345918649ef18e78b0a4a7e531299"
related: []
---

## What happens

A holder of this ticket sets a spender allowance by a permit signature or by a direct approve call. Under EIP-8151 a holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps working. About 2,964.09 tickets are outstanding, so holders rely on it.

## Evidence

- [permit](https://etherscan.io/address/0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc#code) recovers each signature and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc#code) sets the message sender's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

Ticket 0x4647e1a7a6e5bfd231d9de7be81a5c55699f2135 is a 45-byte EIP-1167 clone; every call delegates to the implementation 0x80ae1e94eaeaead1604f2c9005423a11ed0fa7bc. Its initialize set the permit domain (name "ArchiPrize ControlledToken", version "1") and the controller, the pool that mints on deposit and burns on withdrawal. permit (ERC20PermitUpgradeable.sol lines 43-70) hashes the permit struct with the stored typehash (slot 0x9a, the standard EIP-2612 value) and the domain separator, recovers with ECDSAUpgradeable.recover (line 65) and requires the signer to equal the owner named in the call (line 66), then sets that owner's allowance. approve (ERC20Upgradeable.sol lines 139-142) sets the message sender's allowance with no signature; increaseAllowance and decreaseAllowance are direct too. No ERC-1271 branch sits beside the recover (the final selector is absent from the deployed code), so a holder whose account takes real code is never asked through its wallet. At the block the clone held no ETH or priced tokens, about 2,964.09 tickets were outstanding, and a simulated permit with a valid signature ran through the proxy without reverting.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: permit is not already dead: a permit signed with a fresh key runs through the proxy at the block without reverting (permit-runs), under a domain separator recomputed from the stored name and version hashes and matching the on-chain value (domain).
- Ruled out: no ERC-1271 ask beside ecrecover: the final ERC-1271 selector is absent from the implementation's code (no-1271), so a migrated holder's wallet is not asked through the token.
- Ruled out: the direct paths approve, increaseAllowance and decreaseAllowance take no signature, and the controller's burn-from only lowers a holder's allowance (read in the verified token source).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
