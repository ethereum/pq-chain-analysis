---
id: contract-153b7616-signer-upgrade-only
format: 2
title: Replace the fundraising diamond's signer key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer account takes real code; users' vouchers then fail until the owner
  upgrades the diamond.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  code: bytecode
  code_url: https://etherscan.io/address/0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91#code
  copies: 1
  upgradeable: 'yes'
  admin: '0xc80b7cdcd59f54231ba6b8e3c572a4d633c1d44f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the signer key by a diamond upgrade before the signer account takes real code; users' vouchers stop
  working otherwise.
evidence_level: bytecode
checks:
- id: code
  code: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  is: contract
  bytes: 22565
  says: the address runs 22,565 bytes of contract code
  for:
  - evidence-1
- id: facet-invest
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xfe599cdb'
  is: '0xa0e8bb18ea1db963719b19a36b326010ae0d7eaa'
  says: the invest selector is routed to its facet
  for:
  - evidence-1
  - what
- id: facet-diamondcut
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x3b0f43aa37bd9e2f84de7e7c9a018d22dead90b3'
  says: the diamondCut selector is routed to a facet, so the owner can replace code
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: owner
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: owner()(address)
  is: '0xc80b7cdcd59f54231ba6b8e3c572a4d633c1d44f'
  says: owner() returns 0xc80b…1d44f
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: owner-threshold
  call: '0xc80b7cdcd59f54231ba6b8e3c572a4d633c1d44f'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 of its 4 owners to confirm a call
  for:
  - evidence-3
- id: owner-owners
  call: '0xc80b7cdcd59f54231ba6b8e3c572a4d633c1d44f'
  fn: getOwners()(address[])
  is:
  - '0xc1ea52ecda636686c2a800035ba9fda31e9b63ac'
  - '0xf7de62b65768a169279be74b12faa65a22fb38d3'
  - '0x53eb864d6cc925feb55985eb916fe7b19438ef89'
  - '0x9eedabb2e13f82dc2f7c01f8697eef5dc2a61e68'
  says: the Safe has 4 owners
  for:
  - evidence-3
- id: diamondcut-owneronly
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: diamondCut((address,uint8,bytes4[])[],address,bytes)
  args:
  - []
  - '0x0000000000000000000000000000000000000000'
  - 0x
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000224c69624469616d6f6e643a204d75737420626520636f6e7472616374206f776e6572'
  says: 'diamondCut reverts for a non-owner: LibDiamond: Must be contract owner'
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: facet-grantrole
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x2f2ff15d'
  is: '0x0000000000000000000000000000000000000000'
  says: the grantRole selector maps to no facet
  for:
  - evidence-3
- id: facet-revokerole
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xd547741f'
  is: '0x0000000000000000000000000000000000000000'
  says: the revokeRole selector maps to no facet
  for:
  - evidence-3
- id: grantrole-unrouted
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: grantRole(bytes32,address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000cafe'
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204469616d6f6e643a2046756e6374696f6e20646f6573206e6f74206578697374'
  says: 'grantRole is not routed: Diamond: Function does not exist'
  for:
  - evidence-3
- id: revokerole-unrouted
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: revokeRole(bytes32,address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000cafe'
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204469616d6f6e643a2046756e6374696f6e20646f6573206e6f74206578697374'
  says: 'revokeRole is not routed: Diamond: Function does not exist'
  for:
  - evidence-3
- id: hasrole-unrouted
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: hasRole(bytes32,address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000cafe'
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204469616d6f6e643a2046756e6374696f6e20646f6573206e6f74206578697374'
  says: 'hasRole is not routed: Diamond: Function does not exist'
  for:
  - evidence-3
- id: digest-check
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: invest((string,uint256,uint256,(address,uint256,uint256)),bytes32,uint8,bytes32,bytes32)
  args:
  - - c7ade028-02b3-4f2a-86f9-dcb7b9e5f312
    - 1
    - 1000000
    - - '0x000000000000000000000000000000000000cafe'
      - 1795069479
      - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91':
      stateDiff:
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a8': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a9': '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  reverts_with: '0xeeba4d9c07cd2f02cd0c580941f0871a9ac48aa6137330d983f713d5a8eee9fafeb054450000000000000000000000000000000000000000000000000000000000000000'
  says: invest recomputes the EIP-712 digest and rejects a call whose digest differs
  for:
  - evidence-1
  - what
- id: role-rejected
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: invest((string,uint256,uint256,(address,uint256,uint256)),bytes32,uint8,bytes32,bytes32)
  args:
  - - c7ade028-02b3-4f2a-86f9-dcb7b9e5f312
    - 1
    - 1000000
    - - '0x000000000000000000000000000000000000cafe'
      - 1795069479
      - 1
  - '0x07cd2f02cd0c580941f0871a9ac48aa6137330d983f713d5a8eee9fafeb05445'
  - 28
  - '0xacb17a358c8f930330a4fd06599817e927673380b9f30d3bd2a3276985dd8065'
  - '0x7be76411bfe1a51c50ad560b20f541e9076ede2752668252629fd5dc869b7798'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91':
      stateDiff:
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a8': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a9': '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  reverts_with: '0x33ffff9b00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: a valid signature from an account without the role reverts IncorrectSigner(that account)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: role-slot-passes
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: invest((string,uint256,uint256,(address,uint256,uint256)),bytes32,uint8,bytes32,bytes32)
  args:
  - - c7ade028-02b3-4f2a-86f9-dcb7b9e5f312
    - 1
    - 1000000
    - - '0x000000000000000000000000000000000000cafe'
      - 1795069479
      - 1
  - '0x07cd2f02cd0c580941f0871a9ac48aa6137330d983f713d5a8eee9fafeb05445'
  - 28
  - '0xacb17a358c8f930330a4fd06599817e927673380b9f30d3bd2a3276985dd8065'
  - '0x7be76411bfe1a51c50ad560b20f541e9076ede2752668252629fd5dc869b7798'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91':
      stateDiff:
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a8': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a9': '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
        '0xf875afeadb9d9c8cf51b45d81ce1a1825227fdfaef106cf6cd42683f905fbe2b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xaff6db15000000000000000000000000000000000000000000000000000000000000cafe0000000000000000000000000000000000000000000000000000000000000001'
  says: setting the account's entry in the role slot lets the same signature past the signer check
  for:
  - evidence-1
  - what
- id: caller-named
  call: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  fn: invest((string,uint256,uint256,(address,uint256,uint256)),bytes32,uint8,bytes32,bytes32)
  args:
  - - c7ade028-02b3-4f2a-86f9-dcb7b9e5f312
    - 1
    - 1000000
    - - '0x000000000000000000000000000000000000cafe'
      - 1795069479
      - 1
  - '0x07cd2f02cd0c580941f0871a9ac48aa6137330d983f713d5a8eee9fafeb05445'
  - 28
  - '0xacb17a358c8f930330a4fd06599817e927673380b9f30d3bd2a3276985dd8065'
  - '0x7be76411bfe1a51c50ad560b20f541e9076ede2752668252629fd5dc869b7798'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91':
      stateDiff:
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a8': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x9c2a8a79fa4e95d7615ba0f683e3441941f9e6c3b0e40d62d9503107f2ae74a9': '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  reverts_with: '0x7da9057e000000000000000000000000000000000000000000000000000000000000beef'
  says: invest requires the caller to be the investor named in the signed voucher
  for:
  - what
- id: signer-role
  storage: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  slot: '0xf0ad9f06fb4a7cff15882b581713657769ea1bef3472f43cfd648fbf94d2f8bc'
  is: 1
  says: the signer account 0xc1f255… holds the signer role at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xc1f2559cd465f69028d19978b66ceb8b67d44de6'
  is: empty
  says: 'the signer account has no code at the block: an EOA that has not migrated'
  for:
  - justification
  - what
- id: tx-finish
  tx: '0xccd7281f91f56752eb1a19bb6df39989a266aa2f1b372d738ee964be6b6a0678'
  to: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  ok: true
  says: the signer sent a finishRaise call that succeeded (block 21,537,566)
  for:
  - evidence-2
- id: tx-unlock
  tx: '0x057a8de4dcedc87e19af39a05ce69b8db6449658cfd2a2c78d0cc4a9bab7bc7e'
  to: '0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91'
  ok: true
  says: the signer sent an unlockMilestone call that succeeded (block 21,537,640)
  for:
  - notes
- id: ecrecover-finish
  call: '0x0000000000000000000000000000000000000001'
  data: '0x81ba526c4e9337ac2438356ba54aa9194e5a9b08e311649951fd21befdc97e95000000000000000000000000000000000000000000000000000000000000001bcb196157d001ab8ea9757c928e97b7d16e0d1971494d9fb77a80b38aa5a157b167357cc0e79100db379caf10f5a232e15d2d707df1201c38c72975cb8a25626b'
  is: '0x000000000000000000000000c1f2559cd465f69028d19978b66ceb8b67d44de6'
  says: the signature in transaction 0xccd728… recovers to the signer account
  for:
  - evidence-2
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the amended EIP-8151: ecrecover returns nothing for an account with real code; its code can vouch'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-153b7616, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: the EIP-2535 diamond''s raise
    functions recover an EIP-712 voucher and require the signer role, held by an account with no code; users submit
    the vouchers and cannot make the signer vouch; the owner 2-of-4 Safe can replace facets by diamondCut. Candidate
    at bytecode evidence. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the diamond's raise functions recover an EIP-712 voucher and require the signer role, held by an account with no code; users submit the vouchers and cannot make the signer vouch, so unfixed third-party fits; the owner 2-of-4 Safe can replace facets by diamondCut; candidate because the code is unverified bytecode; no other card covers this contract."
  claims: "58f39f42cea8c78da9e7d9da93aea8d7d24b7cdb115535ff6af2f28dcce08619"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the facets recover an EIP-712 signer and look its role up in storage; grant and revoke aren't routed; the 2-of-4 owner Safe can swap facets; the signer signed a real finishRaise."
  claims: "a2881e360d5321a290e2bb914dc11bf40f7f3764d00af34a07b96f4dcd33f60d"
related: []
---

## What happens

This diamond's raise functions take EIP-712 vouchers from an account holding its signer role. If that account takes real code, EIP-8151 stops its signatures recovering (EIP-7702 delegations keep working). Startups and investors submitting them fail, cannot make it vouch, and need an owner upgrade.

## Evidence

- The [diamond's code](https://etherscan.io/address/0x153b7616ba77b7e4fafa555434c44e2c9ca4fb91#code) routes calls to facets; its raise functions recover an EIP-712 signature and require the signer role.
- The signer account [0xc1f255…](https://etherscan.io/address/0xc1f2559cd465f69028d19978b66ceb8b67d44de6) holds the role and signed the finishRaise call in [this transaction](https://etherscan.io/tx/0xccd7281f91f56752eb1a19bb6df39989a266aa2f1b372d738ee964be6b6a0678).
- The [owner](https://etherscan.io/address/0xc80b7cdcd59f54231ba6b8e3c572a4d633c1d44f#code) is a 2-of-4 Safe that can replace facets by diamondCut; no routed function grants or revokes the role.

## Reviewer notes

### Mechanism

The address is an EIP-2535 diamond: its fallback reads the facet for msg.sig from diamond storage (slot 0xc8fcad8d…) and delegatecalls it; 27 facets serve 44 selectors, and owner() is a 2-of-4 Safe (0xc80b…1d44f). diamondCut (0x1f931c1c) is routed to facet 0x3b0f43aa… and reverts for anyone else, so only the owner can change code. The raise functions (invest 0xfe599cdb, createRaise, setToken, finishRaise, rejectRaise, unlockMilestone, the claim functions, submitClaimingSchedule, rescheduleClaimings, registerRaise and their bytes variants) each recover an ECDSA signer from an EIP-712 digest (domain "Fundraising:Raise", per-function version, chain id 1, verifying contract = diamond; invest typehash 0x214b8909…) and require storage[keccak256(abi.encode(signer, 0xf99dac35…))] to be nonzero, else IncorrectSigner(signer). invest also requires the caller to be the investor named in the signed voucher; createRaise requires the caller to be the address in its signed tuple. The signer 0xc1f2559c… holds the role (slot 0xf0ad9f06… = 1), has no code at the block (nonce 61), and sent and signed finishRaise (tx 0xccd728…, block 21,537,566) and unlockMilestone (tx 0x057a8d…, block 21,537,640). No routed selector grants or revokes a role: grantRole, revokeRole and hasRole are not routed (facetAddress is 0), and no facet writes the role slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the signed functions call ecrecover and compare the recovered address with the role mapping; none calls the signer's account (invest facet 0xa0e8bb18).
- Ruled out: a role grant or revoke function: grantRole, revokeRole and hasRole revert with Diamond: Function does not exist and facetAddress is zero for their selectors; no facet writes the role slot after a role lookup.
- Ruled out: a signer setter in another routed function: the 44 routed selectors contain no role write; only diamondCut, gated to the owner, can replace facet code.
- Ruled out: the signer already having code: 0xc1f255… has no code at the block (nonce 61); the migration has not happened.
- Ruled out: the amended EIP-8151 covering user-submitted vouchers: the user's transaction calls the diamond, not the signer's account, so the signer's code cannot run first to vouch; the signer does send finishRaise and unlockMilestone itself, but invest and createRaise require the caller to be the address named in the signed voucher.
- Ruled out: a copy of the code in use: this address itself is in use (owner, role holder, a finished raise, two transactions in 2025); copies = 1.
- Ruled out: a replay or trace showing the failure: this row was added in review with no study tables, so no replay exists; the effect follows from the ECDSA check and the EIP-8151 rule.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
