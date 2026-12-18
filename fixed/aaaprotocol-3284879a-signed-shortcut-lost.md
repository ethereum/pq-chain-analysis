---
id: aaaprotocol-3284879a-signed-shortcut-lost
format: 2
title: AAA Protocol (ARB) holders whose accounts take real code lose permit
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
  address: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  name: AAAProtocol
  code: verified
  code_url: https://etherscan.io/address/0x3284879a0cd1be64d757b8fbf212a457974562e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35dd1f19414241feb3832fc315178d2d955c999b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: function permit(
  says: permit is defined here and sets the allowance after the check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: the token has a supply of 10,000,000,000 tokens at this address
  for:
  - what
  - whose
- id: name
  call: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  fn: name()(string)
  is: AAA Protocol
  says: the token's name is AAA Protocol
  for:
  - what
- id: symbol
  call: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  fn: symbol()(string)
  is: ARB
  says: the token's symbol is ARB
  for:
  - what
- id: owner
  call: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  fn: owner()(address)
  is: '0x35dd1f19414241feb3832fc315178d2d955c999b'
  says: the owner at the block
  for:
  - whose
- id: owner-bal
  call: '0x3284879a0cd1be64d757b8fbf212a457974562e3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35dd1f19414241feb3832fc315178d2d955c999b'
  is: 9999999000000000000000000000
  says: the owner holds 9,999,999,000 of the 10,000,000,000 tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3284879a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AAAProtocol at 0x3284879a (OZ ERC20Permit token, name AAA Protocol, symbol ARB, not upgradeable).
    permit recovers the signer with ECDSA and requires it to equal the holder (ERC20Permit.sol lines 59-60). It
    has no isValidSignature path; neither ERC-1271 selector is in the bytecode. A direct approve gives the same
    allowance, so a holder that moves to real code loses only the signed shortcut. Nobody can change this: the owner
    functions are only Ownable''s. Live at block 26438999: totalSupply is 1e28 and no guard sits in front of permit.
    The owner 0x35dd1f19 holds 9,999,999,000 of the 10,000,000,000 tokens. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit checks ECDSA against the holder with only a per-signature deadline; direct approve survives. Pinned checks confirm token facts, and no duplicate is listed."
  claims: "8b7df2faaf8b065ba1f9a0dc23a2f4a270873d6751eba62bb4500b4b91763c0c"
related: []
---

## What happens

The AAA Protocol token (symbol ARB) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3284879a0cd1be64d757b8fbf212a457974562e3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3284879a0cd1be64d757b8fbf212a457974562e3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 42) builds its digest and recovers the signer on line 59; the recovered address must equal the holder (line 60) before the allowance is set on line 64. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 120) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. The owner at the block holds 9,999,999,000 of the 10,000,000,000 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
