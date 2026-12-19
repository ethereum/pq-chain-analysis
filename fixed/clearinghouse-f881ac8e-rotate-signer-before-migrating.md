---
id: clearinghouse-f881ac8e-rotate-signer-before-migrating
format: 2
title: ClearingHouse withdrawals stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb'
  name: ClearingHouse
  code: verified
  code_url: https://etherscan.io/address/0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14df15fcacbfa3d58677826c48cf3bafb319f8b1'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb'
  file: ClearingHouse.sol
  lines:
  - 137
  - 138
  has: recoveredAddress == owner()
  says: withdraw recovers the signer with ecrecover and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb'
  file: ClearingHouse.sol
  line: 110
  has: tokenERC.transferFrom(msg.sender, address(this), amount);
  says: deposit pulls supported tokens from any caller
  for:
  - what
  - whose
- id: transfer
  source: '0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb'
  file: ClearingHouse.sol
  lines:
  - 81
  - 84
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can name a new owner, which becomes the signer withdraw checks
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb'
  fn: owner()(address)
  is: '0x14df15fcacbfa3d58677826c48cf3bafb319f8b1'
  says: the owner whose signature withdraw requires
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x14df15fcacbfa3d58677826c48cf3bafb319f8b1'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x14df15fcacbfa3d58677826c48cf3bafb319f8b1'
  is: 85
  says: the owner has sent 85 transactions
  for:
  - evidence-2
- id: weth
  storage: '0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb'
  slot: '0x49e349d4f386739afdf8e55db7675b584d46c3b2a603eef62554e21dc437b5db'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: WETH is a supported token (supportedTokens[WETH] at slot 1)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f881ac8e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. ClearingHouse 0xf881ac8e''s withdraw (ClearingHouse.sol lines 137-138)
    sends tokens only with an ECDSA signature from owner(), an account with no code and 85 transactions, with no
    ERC-1271 path; transferOwnership lets the owner hand over to a new key first: PQ-17 migration notice, INFORMATIONAL,
    liveness. It holds about 0.00098 WETH; whose users rests on deposit taking tokens from any caller. The refuter
    agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (ClearingHouse.sol:137-138) requires ecrecover == owner(), the only token exit; owner is a codeless EOA (nonce 85) and transferOwnership (81-85) lets it rotate"
  claims: "463fa9f51fdd496c98281a89116a60372dcd06da139f9ee8ba5a17146c4fb34d"
related: []
---

## What happens

Anyone deposits supported tokens; they leave only through withdraw, which needs a message signed by the owner's key and checked with ECDSA. If the owner's account takes real code, every withdrawal fails; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xf881ac8e0bae5fcfe125e88c5f90a693af3ea8cb#code) recovers the signer with ecrecover and requires it to be the owner.
- The [owner](https://etherscan.io/address/0x14df15fcacbfa3d58677826c48cf3bafb319f8b1) is an account without code that has sent 85 transactions; transferOwnership lets it name a new owner.

## Reviewer notes

### Mechanism

withdraw (lines 133-143) hashes token, amount, nonce and msg.sender, prefixes the Ethereum signed-message header, recovers with ecrecover and requires the result to be owner() (line 138), then transfers the tokens to the caller. deposit (lines 106-113) pulls supported tokens from any caller. The contract has no other function that moves tokens out. owner() is the stored _owner, which transferOwnership (lines 81-85) replaces when the owner calls it directly. At the block the owner is 0x14df15fc..., an account without code (nonce 85). WETH is a supported token (supportedTokens slot read = 1) and the contract holds about 0.00098 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: withdraw has none (lines 133-143).
- Ruled out: a second exit: no other function transfers tokens out; addToken and removeToken only change the supported list.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas forwarded, and the dossier lists no replays.
- Ruled out: an unset or dead key: owner() returns an account without code with nonce 85, which made the past recoveries (dossier lists 1,074 recoveries of this one address up to block 20,151,015).
- Ruled out: funds-locked: transferOwnership is a direct call, so an owner whose new code can make calls can still name a new key afterwards; withdrawals stop until then.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
