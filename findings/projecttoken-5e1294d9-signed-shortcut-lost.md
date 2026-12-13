---
id: projecttoken-5e1294d9-signed-shortcut-lost
format: 2
title: Holders of this clone token lose permit once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve with a plain call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f'
  name: ProjectToken
  code: verified
  code_url: https://etherscan.io/address/0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders and integrators to grant allowances with approve, not permit, before a holder moves its account
  to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f'
  has: 363d3d373d3d3d363d731091583e689a00a1f541fd0f24ba93085fe6b89b5af4
  says: the runtime code is an EIP-1167 clone of the ProjectToken implementation
  for:
  - what
- id: permit
  source: '0x1091583e689a00a1f541fd0f24ba93085fe6b89b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x1091583e689a00a1f541fd0f24ba93085fe6b89b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: a holder can grant an allowance with a plain call
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f'
  fn: totalSupply()(uint256)
  args: []
  is: '40000182086942524586749'
  says: the token has supply at the block
  for:
  - what
- id: cname
  source: '0x1091583e689a00a1f541fd0f24ba93085fe6b89b'
  file: src/tokens/ProjectToken.sol
  line: 19
  has: contract ProjectToken is ERC20PermitUpgradeable, IProjectToken {
  says: the code this clone runs is the ProjectToken contract
  for:
  - name
- id: nopause
  selector: '0x1091583e689a00a1f541fd0f24ba93085fe6b89b'
  fn: pause()
  absent: true
  says: the implementation has no pause function
  for:
  - what
- id: nopaused
  selector: '0x1091583e689a00a1f541fd0f24ba93085fe6b89b'
  fn: paused()
  absent: true
  says: the implementation has no paused getter
  for:
  - what
- id: permit-ok
  call: '0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f'
  data: '0xd505accf0000000000000000000000003bdfe0beb5cae5d340ee10c2788ae0ecd02b826c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd0fe2aae809f1212c005e6b974018ca983c0d801c1fe4823dcab277b7ef185c13ffaeacb36bc4d423cad7feba28947718b667ad8f0ab3dd7bc6229e7ed00a87e'
  is: 0x
  says: permit succeeds on the clone for an owner's own ECDSA signature
  for:
  - what
- id: no1271
  call: '0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000bEEF000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd0fe2aae809f1212c005e6b974018ca983c0d801c1fe4823dcab277b7ef185c13ffaeacb36bc4d423cad7feba28947718b667ad8f0ab3dd7bc6229e7ed00a87e'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: an owner whose code answers the ERC-1271 magic value still gets ERC2612InvalidSigner for a signature it
    did not make
  for:
  - what
- id: nosel1
  selector: '0x1091583e689a00a1f541fd0f24ba93085fe6b89b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no final ERC-1271 selector
  for:
  - what
- id: nosel2
  selector: '0x1091583e689a00a1f541fd0f24ba93085fe6b89b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - what
- id: noowner
  call: '0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f'
  fn: owner()(address)
  args: []
  reverts: true
  says: the clone has no owner function
  for:
  - notes
- id: nopausedcall
  call: '0x5e1294d99037d8c1b80ffbf9c022a44437f7c80f'
  fn: paused()(bool)
  args: []
  reverts: true
  says: the clone has no paused getter
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e1294d9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''transfer themselves'' is not checked (transfers pass an eligibility registry) and ''in
    use'' has no check; drop both or add a check for them (the card was edited after this answer)'
- who: reader-84, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated to INFORMATIONAL PQ-19 (the clone of the bare implementation 0x1091583e, added in #2097):
    permit recovers by ECDSA only and a direct approve works; live as read (supply, no pause, a permit differential
    passes); unverified on Sourcify and Blockscout, so a bytecode-level candidate (Etherscan has the source).'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20PermitUpgradeable.sol:64-65); no ERC-1271 selector, no pause, permit-ok call succeeds, approve stays."
  claims: "b85061936e89014df096532d3a265afef6cd095d5852aef6fcc93a591e94ab38"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone's permit recovers with ECDSA only in the verified implementation, the live signed permit passes, and the ERC-1271 stub override changes nothing"
  claims: "b3340f39d3e835511f63569aef9db667ea6f73d1333b2353cac31fea503777be"
related: []
---

## What happens

This token is a clone of an ERC-20 whose permit takes only an ECDSA signature from the owner. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The token has supply, no pause and its permit works for an owner's own signature at the block.

## Evidence

- [permit](https://etherscan.io/address/0x1091583e689a00a1f541fd0f24ba93085fe6b89b#code) recovers the signer with ECDSA and compares it to the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x1091583e689a00a1f541fd0f24ba93085fe6b89b#code) lets a holder grant an allowance with a plain call.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of ProjectToken (0x1091...). The tool counts the code verified through Etherscan (Routescan); Sourcify and Blockscout do not show it verified. The implementation inherits OpenZeppelin ERC20PermitUpgradeable, whose permit recovers the signer with ECDSA.recover (line 64) and compares it to owner. An owner whose code answers the ERC-1271 magic value still gets ERC2612InvalidSigner for a signature it did not make, and the implementation has neither ERC-1271 selector, so no ERC-1271 path exists. Under EIP-8151 a holder whose account has real code recovers nothing, so permit fails for it. approve is a plain call. Transfers are not claimed here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause or owner switch: the implementation has neither pause() nor paused(), and owner() and paused() revert on the clone at the block (checks noowner, nopausedcall)
- Ruled out: transfers: not claimed; this card says nothing about them
- Ruled out: a fault usable today: none seen; the path is the standard permit

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
