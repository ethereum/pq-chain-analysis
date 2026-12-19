---
id: htc-64af4aff-signed-shortcut-lost
format: 2
title: HTC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  name: HTC
  code: verified
  code_url: https://etherscan.io/address/0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts move to real code to set allowances with approve; permit cannot ask an account's
  code.
evidence_level: source
checks:
- id: inherits
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: Contracts/HTC.sol
  line: 11
  has: contract HTC is ERC20, Ownable, ERC20Permit, ERC20FlashMint {
  says: HTC is an ERC-20 with Ownable, permit and flash mint; no pause module
  for:
  - what
- id: deadline
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 51
  - 55
  has: if (block.timestamp > deadline) {
  says: permit's only guards are the signature's own deadline and the holder's nonce
  for:
  - what
- id: recover
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: '@openzeppelin/contracts@5.7.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: no-1271
  bytecode: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  has: 0b135d3f
  absent: true
  says: the code holds no ERC-1271 selector in its shifted form either
  for:
  - action
  - evidence-1
  - what
- id: code
  code: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  is: contract
  says: the token's code is deployed at the block
  for:
  - what
- id: supply
  call: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no HTC exist at the block
  for:
  - what
- id: owner
  call: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  fn: owner()(address)
  args: []
  is: '0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc'
  says: the owner, who alone can mint, is set at the block
  for:
  - what
- id: mint
  source: '0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380'
  file: Contracts/HTC.sol
  lines:
  - 18
  - 19
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: only the owner can create tokens
  for:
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
- who: r-64af4aff, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): HTC''s permit checks ECDSA only; approve
    sets the same allowance. Dormant: no supply at the block, and only its owner can mint. The refuter agreed; the
    card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20Permit.sol:59-62), no 1271 in code; approve (ERC20.sol:120-124) sets the same allowance directly"
  claims: "99acafe1366aaf8b2f227e3aebee59863957522c50d1c1fc1528dd9de92f17fc"
related: []
---

## What happens

HTC's permit sets an allowance when the holder signs with ECDSA; the recovered address must equal the holder. Permit has no pause, but no HTC exist at the block; the owner can mint them. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380#code) recovers the signer with ECDSA and reverts unless it equals the holder; no ERC-1271 check.
- [approve](https://etherscan.io/address/0x64af4aff7fdf81cc5123f91c012bc9d43cbb3380#code) sets the same allowance for the calling holder without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) reverts after the deadline, hashes the EIP-712 Permit with the holder's next nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 202, ecrecover at line 190), reverts unless it equals the holder, then calls _approve. approve (ERC20.sol, lines 120-124) sets the same allowance for msg.sender. HTC (HTC.sol line 11) adds Ownable and ERC20FlashMint, no pause; the owner's function on this path is none; mint (HTC.sol lines 18-20) is owner-only. At the block totalSupply is 0 and the owner is 0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc, so permit runs but no allowance can move tokens until the owner mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address only (ERC20Permit.sol lines 59-62), and neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a rated issue: the recovery forwards all gas through ECDSA.recover; no fixed gas amount, and no other party relies on a signature checked later.
- Ruled out: a guard that could make the path dormant: permit checks only the signature's deadline and the holder's nonce; the contract has no pause.
- Ruled out: a removal as not in use: HTC is a standalone token, not a proxy or implementation; with no supply it is dormant, and its set owner can mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
