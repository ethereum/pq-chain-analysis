---
id: imsdv2blp-028db7a9-signed-shortcut-lost
format: 2
title: dForce iMxETH permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signed approval is lost, and approve stays open to the holder; no iMxETH exists today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x028db7a9d133301bd49f27b5e41f83f56ab0faa6'
  name: iMSDV2BLP
  project: dforce
  code: verified
  code_url: https://etherscan.io/address/0x2d0a8fecfac746fde77f984c7e191790d486b2b3#code
  proxy_of: '0x2d0a8fecfac746fde77f984c7e191790d486b2b3'
  copies: 5
  family: 2610e4a0f4373cdf3f55a48d16549106
  upgradeable: 'yes'
  admin: '0x4ff0455bcfbb5886607c078e0f43efb5de34def4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve themselves; permit no longer accepts their signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d0a8fecfac746fde77f984c7e191790d486b2b3'
  file: src/TokenBase/Base.sol
  lines:
  - 578
  - 584
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ecrecover, requires it to equal the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x2d0a8fecfac746fde77f984c7e191790d486b2b3'
  file: src/library/ERC20.sol
  lines:
  - 101
  - 106
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x028db7a9d133301bd49f27b5e41f83f56ab0faa6'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no iMxETH exists at the block
  for:
  - justification
  - what
- id: no-mint
  selector: '0x2d0a8fecfac746fde77f984c7e191790d486b2b3'
  fn: mint(address,uint256)
  absent: true
  says: the implementation has no mint(address,uint256)
  for:
  - what
- id: no-mint2
  selector: '0x2d0a8fecfac746fde77f984c7e191790d486b2b3'
  fn: mint(uint256)
  absent: true
  says: the implementation has no mint(uint256)
  for:
  - what
- id: team
  source: '0x2d0a8fecfac746fde77f984c7e191790d486b2b3'
  file: src/msd/iMSDV2BLP.sol
  line: 15
  has: '@author dForce Team.'
  says: the verified source names dForce as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-028db7a9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dForce iMxETH (proxy of iMSDV2BLP): permit checks ecrecover against the owner only, beside a direct
    approve: PQ-19, INFORMATIONAL. Zero supply and no mint path at the block, but the proxy can be upgraded, so
    dormant rather than closed. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner with no ERC-1271 or pause (Base.sol:549-584), approve stays direct (ERC20.sol:101-106); totalSupply and totalBorrows read 0"
  claims: "b5bcb33861710b452d2c1e9f9cb568e5279a3025790ca87ed7dae557d3bcc5e4"
related: []
---

## What happens

dForce's iMxETH debt token lets a holder grant an allowance by an ECDSA permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its supply is zero at the block and this code has no mint function.

## Evidence

- [permit](https://etherscan.io/address/0x2d0a8fecfac746fde77f984c7e191790d486b2b3#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x2d0a8fecfac746fde77f984c7e191790d486b2b3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs iMSDV2BLP, an iMSD debt token of dForce named dForce ETH (iMxETH). permit (Base) builds an EIP-712 digest over owner, spender, chain id, value, nonce and deadline, recovers it with ecrecover, requires the result to be non-zero and equal to the owner, bumps the nonce and calls _approve. approve (ERC20) calls _approve for msg.sender with no signature, so the same allowance stays open by a direct call. There is no ERC-1271 branch. iMSD exposes borrow, repay and liquidation of the MSD underlying; it has no external mint and seize reverts, so iMxETH balances cannot arise under this code, and totalSupply and totalBorrows are both zero at the block. The proxy admin can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (Base lines 578-584).
- Ruled out: a fixed gas amount for the recovery: permit uses the plain ecrecover builtin, which forwards all gas.
- Ruled out: a rated issue from the allowance: no iMxETH exists at the block (totalSupply 0) and no mint selector is in the code, so a lost permit moves nothing today.
- Ruled out: the MSD underlying's own permit: it belongs to the MSD token contract, a separate address, not to this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
