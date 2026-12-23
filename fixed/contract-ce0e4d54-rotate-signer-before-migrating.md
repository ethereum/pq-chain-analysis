---
id: contract-ce0e4d54-rotate-signer-before-migrating
format: 2
title: Signer role keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; no signer is set today and the live admin
  grants the role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  code: decompiled
  code_url: code/0x8b5d67d707d253b19770ffd5f4ebb50437043281a121406e08147a1ef7712417.sol
  copies: 3
  family: 1bbffa52c7e3f865f806de7bbd7cb7cc
  upgradeable: 'no'
  admin: '0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029'
value:
  usd: 52
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Before a SIGNER_ROLE holder's account moves to real code, grant the role to a new key and revoke the old
  one from the admin account.
evidence_level: bytecode
checks:
- id: isvalidsel
  selector: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: halforder
  bytecode: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the ECDSA low-s bound used before recovery
  for:
  - evidence-1
  - what
- id: role-check
  bytecode: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f708361184f565b61102d57506001600160e01b03199150610de59050565b50630b135d3f60e11b
  says: isValidSignature checks the recovered key against SIGNER_ROLE, returning 0xffffffff if it lacks it and 0x1626ba7e
    if it holds it
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  call: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE is keccak('SIGNER_ROLE')
  for:
  - evidence-1
  - what
- id: signers-none
  call: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 0
  says: no key holds the signer role at the block
  for:
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - evidence-3
  - justification
- id: admin
  call: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  fn: defaultAdmin()(address)
  is: '0xF3B3a4edBb93E8eb85B4DBCB1483B2f69f557029'
  says: 0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029 is the default admin
  for:
  - action
  - evidence-3
  - justification
- id: admincode
  code: '0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029'
  is: empty
  says: the admin has no code
  for:
  - evidence-3
  - justification
- id: adminnonce
  nonce: '0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029'
  is: 1693
  says: 'the admin has nonce 1693: a live key'
  for:
  - evidence-3
  - justification
- id: grant-ok
  call: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xF3B3a4edBb93E8eb85B4DBCB1483B2f69f557029'
  is: 0x
  says: the admin can grant the signer role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant-dead
  call: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe2517d3f'
  says: an account without the admin role cannot grant it
  for:
  - action
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  is: '25097973398297821'
  says: the contract holds 0.0251 WETH
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-2
- id: revokesel
  selector: '0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole to remove an old signer
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ce0e4d54, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-1271 signer contract (bytecode evidence, candidate; ~$52: 0.0251 WETH, 1.47 USDT,
    5.06 USDC; 5 calls in 90 days). isValidSignature answers 0x1626ba7e only when tryRecover (65-byte, low-s, precompile
    with all gas) returns a SIGNER_ROLE holder; it never asks the signer and SIGNER_ROLE gates nothing else (PQ-17,
    not PQ-19). Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness. Dormant: no SIGNER_ROLE holder
    at the block; the live default admin 0xf3b3...7029 (EOA, nonce 1693) can grant and revoke it. Whose not established.
    The copy in use 0x2e69...f898d (most of the family''s value; signer 0x71ee... holds the role there) is left
    to review.rows copies. Refuter agreed with no objection (its notes: evidence-2 lists only WETH among the $52;
    what the confirmations authorise elsewhere cannot be established from unverified code).'
related: []
---

## What happens

This contract confirms a signature for other contracts (ERC-1271) only if ECDSA recovers a key with its signer role. No key holds that role at the block, so it confirms none today; its admin can grant it. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a#code) recovers the signer with ECDSA and returns the magic value only if it holds SIGNER_ROLE.
- [The contract](https://etherscan.io/address/0xce0e4d548735137d3b3afcbaaf47800b88eb0b6a#readContract) has no SIGNER_ROLE member at block 26,438,999 and holds 0.0251 WETH and no ETH.
- [0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029](https://etherscan.io/address/0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029), an account with nonce 1693 and no code, is the default admin and can grant SIGNER_ROLE.

## Reviewer notes

### Mechanism

Unverified, 19,994 bytes, not a proxy: an OpenZeppelin AccessControlDefaultAdminRules contract with enumerable roles that references Permit2 and answers ERC-1271 isValidSignature(bytes32,bytes). In the decompiled code (lines 323-343) and the bytecode, isValidSignature checks the low-s bound, recovers with precompile 1, then calls hasRole(SIGNER_ROLE, recovered); false returns 0xffffffff, true returns 0x1626ba7e. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by the EOA 0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029 (also owner()). getRoleMemberCount(SIGNER_ROLE) is 0 at the block, so every signature is refused today; grantRole from the admin succeeds at the block, from another account it reverts. Under EIP-8151 a granted signer whose account takes real code recovers to nothing, until the admin grants the role to a new key.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: erc1271 for the signer: isValidSignature makes no call to the recovered key; the only 0x1626ba7e pushes are the dispatcher and supportsInterface, and the legacy 0x20c13b0b is absent, so a signer with real code is not asked another way.
- Ruled out: path-closed: no SIGNER_ROLE member is set today, but the admin is a live EOA (nonce 1693) whose grantRole call succeeds at the block, so the path can be opened again; the card states the dormancy.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas; the family's three replays (all on the copy 0x2e69797d37e888d62974a1ffa20816a5f55f898d) succeed under EIP-8151 alone; only the run with code at the signer reverts.
- Ruled out: replays: none is cited, since all run through that copy, where signer 0x71ee594280e058006a33e9b25b31ce3abf91a7d0 holds SIGNER_ROLE; it does not here.
- Ruled out: in use: this address received 5 transactions in the 90 days before the block (last at block 26,227,198, one from the admin) and holds 0.0251 WETH, so it keeps its own card; the study's $950,281 and 12,574 recoveries are the family's, mostly the copy 0x2e69797d37e888d62974a1ffa20816a5f55f898d, which the reader should add as a row.
- Ruled out: rating: the filed card findings/ce0e4d54-rotate-signer-before-migrating.md rated this LOW; a key holder must move its own account to real code before anything breaks, so it is a migration notice, INFORMATIONAL. Its admin reading (0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029, nonce 1693) is confirmed.
- Ruled out: whose: nothing read shows whose tokens the contract signs for; whose is left empty. project: no verified source or chain name; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
