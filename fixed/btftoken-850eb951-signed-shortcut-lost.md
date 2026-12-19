---
id: btftoken-850eb951-signed-shortcut-lost
format: 2
title: BTF holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation stops, and only for a holder that moves to real code; direct delegate stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x850eb951594f8df82413bbb3915d7ca2e394eef3'
  name: BTFToken
  code: verified
  code_url: https://etherscan.io/address/0x850eb951594f8df82413bbb3915d7ca2e394eef3#code
  copies: 10
  family: c7ecc4484dfaeade6d272b0d1aaf7cb2
  upgradeable: 'no'
  admin: '0xf713d5a4ece5c943e6dd82b7e6297abd4d476d37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate by calling delegate from their own account once it takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x850eb951594f8df82413bbb3915d7ca2e394eef3'
  file: BTFToken.sol
  line: 913
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x850eb951594f8df82413bbb3915d7ca2e394eef3'
  file: BTFToken.sol
  lines:
  - 864
  - 866
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x850eb951594f8df82413bbb3915d7ca2e394eef3'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no BTF exists at the block
  for:
  - evidence-2
  - what
- id: mint
  source: '0x850eb951594f8df82413bbb3915d7ca2e394eef3'
  file: BTFToken.sol
  line: 807
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: only the owner can mint BTF
  for:
  - evidence-2
- id: owner-code
  code: '0xf713d5a4ece5c943e6dd82b7e6297abd4d476d37'
  is: contract
  says: the owner at the block is a contract
  for:
  - evidence-2
- id: owner-points
  call: '0xf713d5a4ece5c943e6dd82b7e6297abd4d476d37'
  data: '0x758f7cfc'
  is: '0x000000000000000000000000850eb951594f8df82413bbb3915d7ca2e394eef3'
  says: the owner contract stores this token's address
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
- who: r-850eb951, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BTF token: delegateBySig accepts only the holder''s ECDSA signature (no ERC-1271); delegate stays
    open. Supply 0, but its MasterChef owner mints on the first deposit or withdraw and has a live owner. LOW to
    INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "391b7fb4c673d00b79598a438d541530468f03e74fffc51edfc2eef544f3fea7"
related: []
---

## What happens

BTFToken lets a holder delegate votes by a direct delegate call or by an ECDSA-signed delegation that anyone submits. A holder whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working. The supply is zero at the block, so no holder has votes yet.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x850eb951594f8df82413bbb3915d7ca2e394eef3#code) recovers the signer with ecrecover; delegate acts for the caller with no signature.
- [totalSupply](https://etherscan.io/address/0x850eb951594f8df82413bbb3915d7ca2e394eef3#readContract) is zero; only the owner, a contract, can mint.

## Reviewer notes

### Mechanism

delegateBySig (lines 877-918) builds an EIP-712 digest, recovers the signatory with ecrecover (line 913), requires it non-zero, a matching nonce and an unexpired deadline, then calls _delegate(signatory, delegatee). There is no pause flag, role or other guard on the path. delegate (lines 864-866) calls _delegate(msg.sender, delegatee) with no signature, so the same act stays open by a direct call. Under EIP-8151 a holder whose account has real code recovers to nothing and the signed path reverts; an EIP-7702 delegated account still recovers. mint (line 807) is onlyOwner; the owner at the block is a contract (0xf713d5a4...) whose getter 0x758f7cfc returns this token's address. totalSupply is zero at the block and _burn is never called, so nothing has been minted.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none (lines 913-917).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover built-in (0.6.12), which forwards the available gas; no constant gas below 6,100 is in the source.
- Ruled out: a signature held and acted on by another party: a delegation only moves the signer's own votes, which the signer can change at any time by calling delegate.
- Ruled out: the address not being in use: its owner contract stores this token's address (call 0x758f7cfc), and mint stays open to that owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
