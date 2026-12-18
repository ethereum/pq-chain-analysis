---
id: wrappedoct-4647e1fe-signed-shortcut-lost
format: 2
title: Wrapped OCT permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  name: WrappedOCT
  code: verified
  code_url: https://etherscan.io/address/0x4647e1fe715c9e23959022c2416c71867f5a6e80#code
  copies: 2
  family: 578f5da5ecf914d51d4fd04a21995cd0
  upgradeable: 'no'
value:
  usd: 702
  basis: held
activity:
  txs_90d: 10945
impact: liveness
action: Tell wOCT holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: name
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: name()(string)
  is: Wrapped OCT
  says: the token is Wrapped OCT
  for:
  - what
- id: supply
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: totalSupply()(uint256)
  is: '210215760514557'
  says: 210,215,760.5 wOCT are outstanding at the block
  for:
  - what
- id: permit-recover
  source: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: zero-reverts
  source: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an error, so it never matches
  for:
  - what
- id: approve-direct
  source: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-pause-approve
  source: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  file: src/wOCT.sol
  line: 32
  has: function bridgeMint(address to, uint256 amount) external onlyRole(BRIDGE_ROLE) whenNotPaused {
  says: the pause guards only the bridge's mint and burn, not approve or permit
  for:
  - notes
- id: not-paused
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: no-1271
  bytecode: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  is: '702431086'
  says: the token's own address holds 702.4 USDT, sent to it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4647e1fe, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedOCT (2 addresses): OZ5 permit ECDSA only (no ERC-1271) beside approve; pause guards only
    bridge mint/burn; the $702 is USDT stuck at the token address (whose unset). LOW -> INFORMATIONAL PQ-19, liveness.
    Refuter agreed with no objection.'
related: []
---

## What happens

Wrapped OCT lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x4647e1fe715c9e23959022c2416c71867f5a6e80#code) reverts unless ECDSA.recover returns the owner named in the call; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

WrappedOCT is OpenZeppelin 5 ERC20 with ERC20Permit, AccessControl and Pausable. permit (ERC20Permit.sol lines 42-65) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA.recover (line 59; an empty recovery is an error, ECDSA.sol 190-193) and reverts unless it equals the owner named in the call (60-62), then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20.sol 120-124) sets the caller's own allowance with no signature, so the same act stays open by a direct call. The pause guards only bridgeMint and bridgeBurn, and the token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses Solidity's ecrecover, which sets no fixed gas amount.
- Ruled out: citing replay 0x754ff9a56df18c585b623b8cb6d7f0e83ed4a5c5993fc6ac3accab9a83ba917a: it is a solver call into the CoW settlement 0x9008d19f, whose order checks may recover the same signer, so its revert with code at the signer does not isolate this token; evidence stays at source.
- Ruled out: a pause closing approve or permit: neither is paused, and paused() is false at the block.
- Ruled out: whose: what the address holds is 702.4 USDT at the token's own address, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
