---
id: contract-eb9e9583-signed-shortcut-lost
format: 2
title: test_eth holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  code: bytecode
  code_url: https://etherscan.io/address/0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9457a3c1efcb8916a32aa8a07eea46e1f52c6460'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve by direct call once their accounts take real code; permit then reverts for them.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - notes
- id: err-ecdsa
  bytecode: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  has: f645eedf
  says: the code holds the ECDSAInvalidSignature error of OpenZeppelin's ECDSA library
  for:
  - evidence-2
- id: err-expired
  bytecode: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  has: '62791302'
  says: the code holds the ERC2612ExpiredSignature error, the deadline guard
  for:
  - notes
- id: no-1271
  bytecode: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-pause
  selector: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: paused()
  absent: true
  says: the code has no paused function
  for:
  - notes
- id: no-pause2
  selector: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: no-upgrade
  selector: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-1967
  storage: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: permit-ok
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  data: '0xd505accf000000000000000000000000ee4811b9462956c9c3535e79c08776d769ca9f3a000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9a4a8cd7c5b403c8c0b572c1e3288e91c16406bc6a3dd0a07565862c32bdc78b32b4dcffdf6fe05b7484d54ad6390ff7e3e532038b30bcf169f263511415727b'
  is: 0x
  says: a permit signed with ECDSA by fresh holder 0xee4811b9462956c9c3535e79c08776d769ca9f3a (value 1000) succeeds
  for:
  - evidence-1
  - what
- id: permit-wrong
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  data: '0xd505accf0000000000000000000000009457a3c1efcb8916a32aa8a07eea46e1f52c6460000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9a4a8cd7c5b403c8c0b572c1e3288e91c16406bc6a3dd0a07565862c32bdc78b32b4dcffdf6fe05b7484d54ad6390ff7e3e532038b30bcf169f263511415727b'
  reverts_with: '0x4b800e46'
  says: the same signature for owner 0x9457a3c1efcb8916a32aa8a07eea46e1f52c6460 reverts ERC2612InvalidSigner
  for:
  - evidence-2
- id: permit-zero
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  data: '0xd505accf000000000000000000000000ee4811b9462956c9c3535e79c08776d769ca9f3a000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000032b4dcffdf6fe05b7484d54ad6390ff7e3e532038b30bcf169f263511415727b'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to the zero address (r = 0) reverts ECDSAInvalidSignature before any comparison
    with the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-ok
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0xee4811b9462956c9c3535e79c08776d769ca9f3a'
  is: true
  says: approve called directly by a holder returns true, with no signature
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: owner()(address)
  is: '0x9457a3c1efcb8916a32aa8a07eea46e1f52c6460'
  says: owner() is 0x9457a3c1efcb8916a32aa8a07eea46e1f52c6460
  for:
  - notes
- id: owner-eoa
  code: '0x9457a3c1efcb8916a32aa8a07eea46e1f52c6460'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: supply
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: the supply is 1000000000000000000 raw units
  for:
  - notes
- id: owner-bal
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9457a3c1efcb8916a32aa8a07eea46e1f52c6460'
  is: '542291369139985109'
  says: the owner holds 542291369139985109 raw units
  for:
  - notes
- id: tok-name
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: name()(string)
  is: test_eth
  says: the token's name() is test_eth
  for:
  - what
- id: sel-nonces
  selector: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: nonces(address)
  says: the code has the per-owner nonces function of permit
  for:
  - notes
- id: sel-domain
  selector: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: eip712Domain()
  says: the code has the eip712Domain function of OpenZeppelin 5
  for:
  - notes
- id: err-owner
  bytecode: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  has: 118cdaa7
  says: the code holds the OwnableUnauthorizedAccount error of OpenZeppelin 5 Ownable
  for:
  - notes
- id: all-gas
  bytecode: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  has: 5afa
  says: the code's one STATICCALL, the recovery, is given all remaining gas (GAS then STATICCALL)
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
- who: r-eb9e9583, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: test_eth, an unverified OpenZeppelin-5-style token (bytecode, so a candidate): permit recovers
    with ECDSA only (one precompile staticcall, all remaining gas; no ERC-1271, no code-size check); approve stays
    open by direct call. Live: a fresh permit succeeds at the block. The owner (no code) holds 542291369139985109
    of 1e18 raw units; whose stays empty, with the author''s question open on who holds the rest. LOW -> INFORMATIONAL
    PQ-19, liveness. Not set aside as unreviewed: it shows use (a supply held by more than one account). The refuter
    agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: brief.md confirms live ECDSA permit, zero-recovery rejection and surviving direct approve, matching PQ-19; header checks pass and no duplicate is filed."
  claims: "a2ee47175cf844744475bcaf84e3a0134a5f43441d4608a147a4b282b56cc098"
related: []
---

## What happens

The test_eth token takes EIP-2612 permits signed with ECDSA beside a direct approve; permit works at the block. A holder whose account takes real code recovers as zero, so its permit reverts; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6#code) has permit and approve; a permit signed with ECDSA for a fresh holder succeeds at the block.
- A [permit](https://etherscan.io/address/0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6#code) whose signature recovers to zero reverts ECDSAInvalidSignature; one from another signer reverts ERC2612InvalidSigner.

## Reviewer notes

### Mechanism

Unverified bytecode with the selectors and errors of OpenZeppelin 5 ERC20Permit and Ownable. permit(owner, spender, value, deadline, v, r, s) reverts ERC2612ExpiredSignature after the deadline, hashes the EIP-712 Permit with the owner's nonce and recovers the signer with ECDSA.recover. A recovery of zero reverts ECDSAInvalidSignature; a recovered address other than owner reverts ERC2612InvalidSigner. Under EIP-8151 ecrecover returns zero for a signer with real code, so ECDSA.recover reverts ECDSAInvalidSignature before any comparison with owner. The code has no ERC-1271 selector, so such a holder has no signed route. approve(spender, value) sets the caller's allowance with no signature. The signed path is live: the code has no pause function, and a permit signed for a fresh holder succeeds at the block. owner() is an account without code; the code has no upgrade function and the EIP-1967 slot is empty. The owner holds 542291369139985109 of the 1000000000000000000 raw units of supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for holders with real code: the code holds no isValidSignature selector.
- Ruled out: a proxy or an upgrade: the EIP-1967 implementation slot is empty and the code has no upgrade function.
- Ruled out: a pause that closes permit: the code has no pause or paused function.
- Ruled out: a fixed gas amount for the recovery: the code's only STATICCALL is given all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.

### Questions

- Which addresses hold the 457708630860014891 raw units the owner does not hold, and has anyone used permit here? This needs the token's Transfer and Approval logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
