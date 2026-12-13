---
id: contract-01b68cf9-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  code: decompiled
  code_url: code/0x3b24a1e0d35d010f0f2e475790950eb777d030278d3f2387f831bdfa6731b6ee.sol
  copies: 37
  family: ee0e52284f5bbeed84b11f2cfae85c77
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 552
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  fn: name()(string)
  is: 'RWA #0'
  says: 'the token''s name on chain is RWA #0'
  for:
  - what
- id: symbol
  call: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  fn: symbol()(string)
  is: PI-RANGE
  says: the token's symbol on chain is PI-RANGE
  for:
  - what
- id: ecrecover
  bytecode: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: typehash
  bytecode: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - notes
- id: permit-signer
  call: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  data: '0xd505accf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000bb9558d843143de335f5f71c225d7faaa89df0c70000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer and reverts with ERC2612InvalidSigner when it is not the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender directly, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x01b68cf962e06e3353a28e7923cd522b0b961cac'
  fn: totalSupply()(uint256)
  is: 118390642713415752
  says: the pool has about 0.118 shares outstanding
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01b68cf9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x01b68cf9 is a pool share token (RWA #0, PI-RANGE; unverified, judged from bytecode and eth_call):
    permit accepts only an ECDSA signature from the named owner (ERC2612InvalidSigner otherwise), with no ERC-1271
    path, so a holder whose account takes real code loses permit; approve stays open. Used directly, with shares
    outstanding. PQ-19, INFORMATIONAL (re-rated from LOW), candidate. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit-signer, no-1271 and approve-direct all pass at block 26438999: permit reverts ERC2612InvalidSigner on signer mismatch, 0x1626ba7e absent, direct approve returns true \u2014 PQ-19's permit-beside-approve."
  claims: "1f156ae9d18d4ba9c876c3b3179ff83c835f68095f805c35915b98506a2aae75"
related: []
---

## What happens

This pool share token (RWA #0, PI-RANGE) lets a holder approve a spender by an ECDSA permit signature; the recovered signer must be the owner named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve called directly still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x01b68cf962e06e3353a28e7923cd522b0b961cac#code) reverts a permit whose recovered signer differs from the owner, and has no ERC-1271 path.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the EIP-2612 Permit typehash and a cached domain separator, and recovers the signer with OpenZeppelin-style tryRecover: a STATICCALL to precompile 0x01 that forwards all gas. If the recovered address is not the owner argument it reverts with ERC2612InvalidSigner(recovered, owner); a call with a junk signature at the block returns exactly that revert. On success it bumps the owner's nonce and sets the allowance through the pool's vault (0x9552...6081), as approve does for msg.sender. approve called by a holder succeeds in a call at the block. The token is a Balancer-V3-style pool share whose balances and allowances live in that vault; the address holds nothing itself; total supply is about 0.118 shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 37 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is not in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the call to precompile 0x01 passes GAS (bytes 60015afa).
- Ruled out: the claim being a template match only: the permit typehash, the recovery and the ERC2612InvalidSigner revert are read from this address's own code and a call at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
