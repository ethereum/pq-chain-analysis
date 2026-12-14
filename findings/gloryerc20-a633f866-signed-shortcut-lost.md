---
id: gloryerc20-a633f866-signed-shortcut-lost
format: 2
title: GLORY holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  name: GloryERC20
  code: verified
  code_url: https://etherscan.io/address/0xa633f866074e8465148d8f568a039dc913be9c4b#code
  copies: 2
  family: 81adc0ef8da971ceff2229101be1f028
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 40
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 131
  - 132
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-3
- id: guard-permit-none
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 40
  - 59
  has: function permit
  says: 'guard: only the deadline between the entry and the recovery'
  for:
  - notes
- id: bysig-fn
  selector: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 143
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 152
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 159
  has: return _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 136
  - 137
  has: return _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes
  for:
  - action
  - evidence-3
- id: guard-vote-none
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 143
  - 160
  has: function delegateBySig
  says: 'guard: only the expiry between the entry and the recovery'
  for:
  - notes
- id: zero-reverts
  source: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, so recover reverts
  for:
  - what
- id: supply
  call: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  fn: totalSupply()(uint256)
  is: 50000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xa633f866074e8465148d8f568a039dc913be9c4b'
  fn: symbol()(string)
  is: GLORY
  says: the token's symbol is GLORY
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
- who: r-a633f866, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GloryERC20 (GLORY) at 0xa633f866, not a proxy, verified source, no owner. OpenZeppelin 4.x ERC20Permit
    and ERC20Votes: permit and delegateBySig recover the signer with ECDSA (a zero recovery reverts) and act for
    that address only. Neither ERC-1271 selector is in the bytecode. Direct approve and delegate do the same act
    without a signature. totalSupply is 50,000,000e18 at block 26438999, all minted to the deployer in the constructor.
    Both signed paths are open: the only check before the recovery is the signature''s own deadline. Rated INFORMATIONAL
    as a migration notice (signed-shortcut-lost): a holder whose account takes real code loses only the signed shortcut,
    while an EIP-7702 delegation still recovers. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live ECDSA-only permit and delegateBySig paths alongside direct approve and delegate, matching PQ-19; no duplicate is filed."
  claims: "08eb03062b395a4386de47d3041bcb325a2547255e880fc35f83d700d5c46476"
related: []
---

## What happens

The GLORY token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa633f866074e8465148d8f568a039dc913be9c4b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xa633f866074e8465148d8f568a039dc913be9c4b#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0xa633f866074e8465148d8f568a039dc913be9c4b#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, line 40) builds its digest and recovers the signer on line 55; the recovered address must equal the holder (line 56) before the allowance is set on line 58. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 131) sets the caller's own allowance. delegateBySig (@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol, line 143) recovers the signer on line 152 and delegates that signer's votes on line 159. delegate (same file, line 136) delegates the caller's own votes. The ECDSA library reverts when the recovery returns the zero address (ECDSA.sol, line 171), so under EIP-8151 a holder with real code gets a revert from both signed functions; an EIP-7702 delegated account still recovers. Nothing in the code calls the holder's account: neither isValidSignature selector is present. GloryERC20 (contracts/GloryERC20.sol) adds only maxSupply and burn, and mints the whole supply to the deployer in its constructor.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 50,000,000,000,000,000,000,000,000 base units.
- Ruled out: The signed paths through permit and delegateBySig are open at the block: only the signature's own deadline stands between the entry and the recovery; the contract has no owner, pause or other stored guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
