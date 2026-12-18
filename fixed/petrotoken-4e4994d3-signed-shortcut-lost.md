---
id: petrotoken-4e4994d3-signed-shortcut-lost
format: 2
title: Petro token holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders who move their accounts to real code lose permit; approve by a direct call stays open to
  them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e4994d3d794b4121285bff3f785ba6f6bbd0be2'
  name: PetroToken
  code: verified
  code_url: https://etherscan.io/address/0x3192c4198c7339d5dbb4b49e6e932e59a133181a#code
  proxy_of: '0x3192c4198c7339d5dbb4b49e6e932e59a133181a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcfe8b5bba21b31ed4c008dc3c4038ad0f574dfbe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3192c4198c7339d5dbb4b49e6e932e59a133181a'
  file: PetroToken.sol
  line: 1138
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit accepts the allowance only when the ECDSA signature recovers to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3192c4198c7339d5dbb4b49e6e932e59a133181a'
  file: PetroToken.sol
  lines:
  - 506
  - 507
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance by a direct call, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x4e4994d3d794b4121285bff3f785ba6f6bbd0be2'
  data: '0xd505accf000000000000000000000000acaad834cc4a85bc6def0728380c51dcf56a2d4600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6623eef3083470e7f400bb64dbb7c266103ba109d83bcaaefb8e2094e316ae81302a5fe24385d6fe83698a109d09a7df90b93c7843d3c16768ea8c253103a126'
  is: 0x
  says: a permit signed by a fresh key with no code succeeds at the block, so the signed path is open
  for:
  - what
- id: permit-bad
  call: '0x4e4994d3d794b4121285bff3f785ba6f6bbd0be2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNATURE
  says: a signature that does not recover to the owner is refused with INVALID_SIGNATURE
  for:
  - notes
- id: impl
  storage: '0x4e4994d3d794b4121285bff3f785ba6f6bbd0be2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003192c4198c7339d5dbb4b49e6e932e59a133181a'
  says: the proxy runs PetroToken 0x3192c419
  for:
  - notes
- id: name
  call: '0x4e4994d3d794b4121285bff3f785ba6f6bbd0be2'
  fn: name()(string)
  is: Oil Empire(Petro)
  says: the token at this address is named Oil Empire(Petro)
  for:
  - what
- id: supply
  call: '0x4e4994d3d794b4121285bff3f785ba6f6bbd0be2'
  fn: totalSupply()(uint256)
  is: '1481526000000000000000000000'
  says: the proxy is initialized and in use, with 1,481,526,000 Petro issued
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
- who: r-4e4994d3b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Oil Empire (Petro) proxy (implementation 0x3192c419), 1,481,526,000 supply: permit is ecrecover only,
    approve stays open; a fresh-key permit passes at the block: PQ-19 INFORMATIONAL notice. Refuter agreed. No correction
    by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (PetroToken.sol:1138), approve (506-507) sets the same allowance, and a fresh-key permit call succeeds at the block, so the path is live"
  claims: "3e40ab1ad036f75bc5368d9cebecdc34f609f38edbfd786e4c13a2b9fc3b0c58"
related: []
---

## What happens

The Oil Empire (Petro) token lets a holder set an allowance with permit, an ECDSA signature that must recover to the holder. A holder whose account takes real code loses permit; approve by a direct call keeps working, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x3192c4198c7339d5dbb4b49e6e932e59a133181a#code) requires owner == ecrecover(digest, v, r, s) and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x3192c4198c7339d5dbb4b49e6e932e59a133181a#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot names PetroToken 0x3192c419. permit (lines 1115-1141) checks owner != 0 and the deadline, builds the EIP-712 digest with the stored DOMAIN_SEPARATOR and the owner's nonce, requires owner == ecrecover(digest, v, r, s), bumps the nonce and calls _approve. _approve (lines 657-663) checks only non-zero owner and spender; the blacklist guards _beforeTokenTransfer, not approvals, and the token has no pause. A permit signed by a fresh key with no code succeeds at the block, so the path is live. approve (lines 506-507) sets the same allowance for msg.sender. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts INVALID_SIGNATURE for that owner; transfers and approve are unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for owners with code: permit has none (lines 1115-1141).
- Ruled out: a closed path: a permit signed by a fresh key succeeds at the block, and a wrong signature reverts INVALID_SIGNATURE.
- Ruled out: an unused address: the proxy holds the state, with a supply of 1,481,526,000 Petro; the implementation 0x3192c419 is not used on its own, and the copy tables list no other runner of this code.
- Ruled out: a gas issue: permit calls ecrecover through Solidity with all gas, no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
