---
id: pneth-77120026-signed-shortcut-lost
format: 2
title: pnETH permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x771200261c99ff4e0a072b0484b76c56c826229d'
  name: pnETH
  code: verified
  code_url: https://etherscan.io/address/0x771200261c99ff4e0a072b0484b76c56c826229d#code
  copies: 4
  family: 22a7d50f786d10fa26c1d207da29e410
  upgradeable: 'no'
  admin: '0xc53cced6332d06972a7eaedc64fdf6d4af5220b8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x771200261c99ff4e0a072b0484b76c56c826229d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x771200261c99ff4e0a072b0484b76c56c826229d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x771200261c99ff4e0a072b0484b76c56c826229d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 131
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x771200261c99ff4e0a072b0484b76c56c826229d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pnETH is in circulation at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77120026, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: pnETH (OZ ERC20Permit): permit recovers only the holder, approve stays open; INFORMATIONAL PQ-19.
    No supply at the block; owner-added minters can mint. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20Permit.permit recovers with ECDSA and reverts unless signer == owner; approve sets the caller's allowance with no signature"
  claims: "469a874e3b3563d25f0191f731975f47711136e11c1ac975daa4eef9c6e372a6"
related: []
---

## What happens

pnETH lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No pnETH is in circulation at this block.

## Evidence

- [permit](https://etherscan.io/address/0x771200261c99ff4e0a072b0484b76c56c826229d#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

pnETH inherits MintableBurnableToken, which inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 148) and reverts unless it equals owner; then it sets the allowance. There is no ERC-1271 branch. ERC20.approve (lines 127-131) sets the same allowance for msg.sender with no signature, so a holder whose account takes real code keeps the act by a direct call. permit carries no tripwire modifier. totalSupply is 0 at the block, so nobody holds pnETH now; minters set by the owner can mint later.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: ERC20Permit and ECDSA call only ecrecover; no isValidSignature in the sources.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, and nothing rechecks a signature someone else already acted on.
- Ruled out: upgradeability: the contract is not a proxy and has no upgrade function; the owner only manages minters.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
