---
id: tengriaauctionhouse-ea0b01f6-rotate-signer-before-migrating
format: 2
title: Tengria free-token claims stop if the claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  name: TengriaAuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0x7ce9222b382ef6b7c24a843fe6e2dac148097bc4#code
  proxy_of: '0x7ce9222b382ef6b7c24a843fe6e2dac148097bc4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc94135b5ae1c4f69b2c409c8d2676fb0d7d7c4e6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the claim signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7ce9222b382ef6b7c24a843fe6e2dac148097bc4'
  file: contracts/TengriaAuctionHouse.sol
  lines:
  - 107
  - 108
  has: require(recoveredSigner == signer, "Unauthorized claim request");
  says: the claim's signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claimfn
  source: '0x7ce9222b382ef6b7c24a843fe6e2dac148097bc4'
  file: contracts/TengriaAuctionHouse.sol
  lines:
  - 91
  - 98
  has: token.mint(request_.account, request_.tokenId);
  says: claim mints the token to the claimer after the signer check
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7ce9222b382ef6b7c24a843fe6e2dac148097bc4'
  file: contracts/TengriaAuctionHouse.sol
  lines:
  - 125
  - 127
  has: function setSigner(address signer_) public onlyAdmin {
  says: an admin can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  fn: signer()(address)
  is: '0x3141f9c8dd2853ac2158873c8186a84679c7b3b4'
  says: the stored claim signer
  for:
  - evidence-1
- id: nosigcode
  code: '0x3141f9c8dd2853ac2158873c8186a84679c7b3b4'
  is: empty
  says: the signer's account has no code at the block, so its signatures still recover
  for:
  - what
- id: admin
  call: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  fn: isAdmin(address)(bool)
  args:
  - '0x376ecaca0a8fa1f64181385db5ae9758341d9fc2'
  is: true
  says: 0x376e... is an admin
  for:
  - action
  - justification
  - what
- id: adminlive
  nonce: '0x376ecaca0a8fa1f64181385db5ae9758341d9fc2'
  is: 10
  says: the admin is an account that has sent transactions
  for:
  - notes
- id: setcall
  call: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x376ecaca0a8fa1f64181385db5ae9758341d9fc2'
  is: []
  says: the admin's setSigner call succeeds at the block
  for:
  - action
  - justification
- id: paused
  call: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  call: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  fn: unpause()()
  from: '0x376ecaca0a8fa1f64181385db5ae9758341d9fc2'
  is: []
  says: the admin's unpause call succeeds at the block
  for:
  - what
- id: unminted
  call: '0x37533d9b59ac9f92e6460f2cc768a12f3d031115'
  fn: ownerOf(uint256)(address)
  args:
  - 5
  reverts_with: invalid token ID
  says: free token 5 has not been minted
  for:
  - what
- id: tokname
  call: '0x37533d9b59ac9f92e6460f2cc768a12f3d031115'
  fn: name()(string)
  is: Tengria
  says: the token the house mints is named Tengria
  for:
  - what
- id: token
  call: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  fn: token()(address)
  is: '0x37533d9b59ac9f92e6460f2cc768a12f3d031115'
  says: the token this house mints
  for:
  - notes
- id: order
  call: '0xea0b01f6f9feedda6cd8d9a564e1197efb0cfe3e'
  data: '0x8bddf1870000000000000000000000008fc4329ec331ea1c65351a7fad109f4e54c4501000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004152b3774c49bda26d458c0eed1e3fdb146c8c331c24bd508f6ce1effa20aec38158309bc5daaaa9ae7e6ac4087d3ae7972796ebfa6f5af696a1e1b105bab1dfa91c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8fc4329ec331ea1c65351a7fad109f4e54c45010'
  reverts_with: Unauthorized claim request
  says: a claim signed by an unrelated key is refused by the signer check
  for:
  - notes
- id: nofree
  source: '0x7ce9222b382ef6b7c24a843fe6e2dac148097bc4'
  file: contracts/TengriaAuctionHouse.sol
  line: 85
  has: require(tokenId_ % 5 != 0, "Settle not available");
  says: adminSettle refuses the free tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ea0b01f6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x7ce9222b). PQ-17 INFORMATIONAL: Tengria auction house free-token claims
    need an ECDSA signature from one stored signer (keyless, presumed live); the admin (EOA, nonce 10) can setSigner
    and unpause, both passing at the block. Paused, so dormant not closed; free tokens have no unsigned path. Holds
    /bin/bash. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "8213505b1c1075aca42a8c5dbab170dfe0626b1f30b02de9690bdb13c9f5da24"
related: []
---

## What happens

This auction house mints Tengria free tokens to a claimer only with an ECDSA signature from one stored signer key. It is paused, an admin can unpause it, and free token 5 is unminted. If the signer's account takes real code, claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x7ce9222b382ef6b7c24a843fe6e2dac148097bc4#code) mints only when the recovered address equals the stored signer; an admin can replace it with setSigner.

## Reviewer notes

### Mechanism

The proxy runs TengriaAuctionHouse. claim (lines 91-99) runs onlyAuthorized (lines 101-110): the EIP-712 digest of (account, tokenId) is recovered with ECDSA and must equal the stored signer, then token.mint is called for the claimer. Multiples of 5 are the free tokens: bid and adminSettle refuse them (lines 57, 85), so claim is their only mint path in this code. setSigner (lines 125-127) is onlyAdmin; the admin map is set by setAdminPermissions. At the block the signer is 0x3141f9c8dd2853ac2158873c8186a84679c7b3b4 (no code, nonce 0), the contract is paused, 0x376ecaca0a8fa1f64181385db5ae9758341d9fc2 is an admin (an EOA with nonce 10, also owner of the ProxyAdmin and of the token), and setSigner and unpause from it succeed in a call at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: onlyAuthorized compares the ECDSA result only (lines 107-108).
- Ruled out: a closed path: the pause is lifted by unpause, which the live admin can call at the block.
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin in the library, which forwards the available gas.
- Ruled out: a signed shortcut beside a direct call: the claimer cannot mint a free token without the signer's signature; adminSettle refuses multiples of 5.
- Ruled out: a mis-matched signature check order: a claim with a signature from an unrelated key reverts with Unauthorized claim request at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
