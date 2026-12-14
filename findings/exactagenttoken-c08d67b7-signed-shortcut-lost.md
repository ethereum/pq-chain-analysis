---
id: exactagenttoken-c08d67b7-signed-shortcut-lost
format: 2
title: EXACT holders whose accounts take real code lose permit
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
  address: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  name: ExactAgentToken
  code: verified
  code_url: https://etherscan.io/address/0xc08d67b76f8df9a3a45b66862d2dfb243336ad86#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc06dc3b89457dd07ba05c1493e1d79e49dc53e1d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 67
  has: function permit(
  says: permit checks the deadline, builds the digest, recovers the signer and sets the allowance
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  fn: symbol()(string)
  is: EXACT
  says: the token's symbol is EXACT
  for:
  - what
- id: trading
  call: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  fn: trading()(bool)
  is: false
  says: trading is not enabled at the block
  for:
  - what
- id: update-gate
  source: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  file: contracts/production/ExactAgentToken.sol
  lines:
  - 91
  - 96
  has: whitelist[from] || whitelist[to],
  says: while trading is off, a transfer needs a whitelisted sender or receiver
  for:
  - what
- id: enable
  source: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  file: contracts/production/ExactAgentToken.sol
  lines:
  - 49
  - 53
  has: function enableTrading() external onlyOwner {
  says: the owner can enable trading
  for:
  - what
- id: owner
  call: '0xc08d67b76f8df9a3a45b66862d2dfb243336ad86'
  fn: owner()(address)
  is: '0xc06dc3b89457dd07ba05c1493e1d79e49dc53e1d'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xc06dc3b89457dd07ba05c1493e1d79e49dc53e1d'
  is: empty
  says: the owner is an account without code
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
- who: r-c08d67b7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ExactAgentToken (EXACT) 0xc08d67b7, verified source, not upgradeable. OpenZeppelin 5.1 ERC20Permit.permit
    uses ECDSA to recover the signer and requires it to equal the holder. It never asks the holder''s account through
    ERC-1271 (neither selector is in the code). A direct approve still works, so a holder whose account takes real
    code loses only permit. An EIP-7702 delegation keeps working. At block 26438999 the supply is 1e27 base units,
    trading() is false, and _update lets a transfer through only when the sender or receiver is whitelisted. The
    owner 0xc06dc3b8 is an account without code (nonce 7) and can call enableTrading. Neither permit nor approve
    depends on the trading switch. Rated INFORMATIONAL under PQ-19 (signed-shortcut-lost) as a migration notice.
    The dossier was refreshed because the source is now verified. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks establish live ECDSA-only permit beside direct approve, unaffected by the trading gate; PQ-19 fits and no duplicate is filed."
  claims: "b5f3be25f14097c8fc4f2dc96b27832c5687a1f4444ed95002e3aa3b99b2ab7a"
related: []
---

## What happens

The EXACT token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Trading is off: tokens move only to or from whitelisted addresses until the owner enables it.

## Evidence

- [permit](https://etherscan.io/address/0xc08d67b76f8df9a3a45b66862d2dfb243336ad86#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc08d67b76f8df9a3a45b66862d2dfb243336ad86#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, lines 44-67, OpenZeppelin 5.1) builds the EIP-712 digest, recovers the signer with ECDSA on line 61 and requires it to equal the holder on line 62 before setting the allowance. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 126) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so the comparison with the holder fails and permit reverts; a delegated account still recovers. ExactAgentToken._update (lines 80-99) lets a transfer between two addresses through only when trading is on or one side is whitelisted; trading() is false at the block and enableTrading (lines 49-53) is owner-only, owner() being an account without code. Neither permit nor approve is gated by that switch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit through the ECDSA library.
- Ruled out: an unused contract: totalSupply() at this address is 1,000,000,000 EXACT (10^27 base units).
- Ruled out: a guard on the signed path: permit checks only the deadline, the nonce and the signer; the trading switch sits in _update, which permit does not reach.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
