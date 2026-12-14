---
id: lif2v3-9c38688e-signed-shortcut-lost
format: 2
title: LIF holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops once a holder's account takes real code, but approve grants the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c38688e5acb9ed6049c8502650db5ac8ef96465'
  name: Lif2V3
  code: verified
  code_url: https://etherscan.io/address/0x27789dc7bb203a503d39fe5e3ba02c651977c753#code
  proxy_of: '0x27789dc7bb203a503d39fe5e3ba02c651977c753'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf66ee7f8406ac8922010e8c23ed62d0be05aec5e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x27789dc7bb203a503d39fe5e3ba02c651977c753'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: the permit signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x27789dc7bb203a503d39fe5e3ba02c651977c753'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x27789dc7bb203a503d39fe5e3ba02c651977c753'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 137
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9c38688e5acb9ed6049c8502650db5ac8ef96465'
  fn: totalSupply()(uint256)
  is: '24976439451356366343919930'
  says: the token has a supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9c38688e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy over the Lif2V3 implementation 0x27789dc7 whose ERC20Permit recovers the signer and requires
    it to equal the owner, next to approve, which grants the same allowance from the caller; no ERC-1271 path exists.
    PQ-19 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed: a real permit
    signed by a code-less key is accepted at the proxy, and a caller with code gets true from approve.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit recovers with ECDSA and requires signer == owner (lines 62-63), approve (ERC20Upgradeable.sol line 137) grants the caller's allowance, and no ERC-1271 selector exists."
  claims: "e41f941dff24c6b7af219d27320bd72dfbb0320b25b35afb07ec24f6f9ffbb5f"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [The implementation](https://etherscan.io/address/0x27789dc7bb203a503d39fe5e3ba02c651977c753#code) recovers the permit signature and requires it to equal the owner named in the call.
- [The same source](https://etherscan.io/address/0x27789dc7bb203a503d39fe5e3ba02c651977c753#code) approves from the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs the implementation 0x27789dc7bb203a503d39fe5e3ba02c651977c753. Its permit recovers the signer at line 62 and requires it to equal the owner at line 63; approve at line 137 grants the same allowance from the caller. The token's supply at this address is 24976439451356366343919930 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve grants the same allowance from the caller.
- Ruled out: a closed path: the token has a supply at the block.
- Ruled out: a fault usable today: the permit only moves the owner's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
