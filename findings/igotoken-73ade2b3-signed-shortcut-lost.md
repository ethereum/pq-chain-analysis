---
id: igotoken-73ade2b3-signed-shortcut-lost
format: 2
title: IGO Token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder whose account takes real code keeps approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73ade2b36cad927c510c54c5b983b917177ac6da'
  name: IGOToken
  code: verified
  code_url: https://etherscan.io/address/0x07608ab876055398c9a0dccf3d77025aadf3462c#code
  proxy_of: '0x07608ab876055398c9a0dccf3d77025aadf3462c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8a2ebcaca6ff3127778471cb071498fcd7995d39'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to set allowances with approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x07608ab876055398c9a0dccf3d77025aadf3462c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the holder's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x07608ab876055398c9a0dccf3d77025aadf3462c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-twin
  source: '0x07608ab876055398c9a0dccf3d77025aadf3462c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve lets the holder set the same allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-init
  source: '0x07608ab876055398c9a0dccf3d77025aadf3462c'
  file: contracts/IGOToken.sol
  lines:
  - 20
  - 27
  has: _mint(msg.sender, initialSupply);
  says: initialize mints the token's supply
  for:
  - what
- id: supply
  call: '0x73ade2b36cad927c510c54c5b983b917177ac6da'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply of 1,000,000,000 IGO through the proxy at the block
  for:
  - what
- id: name
  call: '0x73ade2b36cad927c510c54c5b983b917177ac6da'
  fn: name()(string)
  is: IGO Token
  says: the token at the proxy is named IGO Token
  for:
  - what
- id: proxy-slot
  storage: '0x73ade2b36cad927c510c54c5b983b917177ac6da'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000007608ab876055398c9a0dccf3d77025aadf3462c'
  says: the proxy runs IGOToken through its EIP-1967 implementation slot, so an upgrade can change permit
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
- who: r-73ade2b3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running IGOToken (supply 1e9 IGO): permit accepts only an ECDSA signature from the holder,
    approve the direct twin; no pause reaches permit or approve, so it is live. Row added from the removal of its
    implementation 0x07608ab8. PQ-19 migration notice, INFORMATIONAL, impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner, approve direct; proxy slot names the implementation; supply 1e27 read, so live"
  claims: "b1a7aae102475a5c0749693b9ecb39fe394eb93961fdf4e28bbd1d4e879aba25"
related: []
---

## What happens

IGO Token is an upgradeable ERC-20 whose permit sets an allowance from the holder's ECDSA signature. Its supply is minted, so the path is live. A holder whose account takes real code can no longer use permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x07608ab876055398c9a0dccf3d77025aadf3462c#code) recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x07608ab876055398c9a0dccf3d77025aadf3462c#code) sets the same allowance for the caller directly.

## Reviewer notes

### Mechanism

The proxy delegates to IGOToken (EIP-1967 implementation slot). permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, uses the owner's nonce, recovers the EIP-712 hash with ECDSA.recover (line 66) and requires signer == owner (line 67), then calls _approve. No ERC-1271 path. Its direct twin is approve (ERC20Upgradeable.sol, lines 150-154). IGOToken adds pause and unpause (lines 30-36) but no function in its source uses whenNotPaused and _update is not overridden, so pausing gates neither permit nor transfers. initialize mints 1,000,000,000 IGO (lines 20-27); totalSupply through the proxy at the block is 1e27, so holders exist and the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the path closed or dormant: totalSupply through the proxy is 1,000,000,000 tokens at the block, and no pause or other guard sits on permit (no whenNotPaused in the source).
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (lines 66-67).
- Ruled out: a card on the implementation 0x07608ab8: never initialized at its own address; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
