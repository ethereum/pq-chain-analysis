---
id: stabletokenv2-0d83f22b-signed-shortcut-lost
format: 2
title: RUSD token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d83f22b60eeec41676b8252c9493824ca8e6373'
  name: StableTokenV2
  code: verified
  code_url: https://etherscan.io/address/0xb706cd6ae7470cd365a23c64c495791d3aad965e#code
  proxy_of: '0xb706cd6ae7470cd365a23c64c495791d3aad965e'
  copies: 2
  family: cad399d4faf1af50ce1b155bfeeee5dd
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x0d83f22b60eeec41676b8252c9493824ca8e6373'
  fn: name()(string)
  is: Reserved USD
  says: the token's name is Reserved USD
  for:
  - what
- id: supply
  call: '0x0d83f22b60eeec41676b8252c9493824ca8e6373'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: paused
  call: '0x0d83f22b60eeec41676b8252c9493824ca8e6373'
  fn: paused()(bool)
  is: 'true'
  says: the token is paused at the block
  for:
  - evidence-2
  - what
- id: transfer-paused
  call: '0x0d83f22b60eeec41676b8252c9493824ca8e6373'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xd93c0665'
  says: a transfer reverts with EnforcedPause
  for:
  - what
- id: permit-signer
  call: '0x0d83f22b60eeec41676b8252c9493824ca8e6373'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000b14791e721d79353e1a0fb769ad7f396422f8e2e0000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers a signer and refuses it with ERC2612InvalidSigner when it is not the holder, while paused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x0d83f22b60eeec41676b8252c9493824ca8e6373'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve by the caller succeeds without a signature, while paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb706cd6ae7470cd365a23c64c495791d3aad965e'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb706cd6ae7470cd365a23c64c495791d3aad965e'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name-src
  source: '0xb706cd6ae7470cd365a23c64c495791d3aad965e'
  file: src/StableTokenV2.sol
  line: 18
  has: contract StableTokenV2 is StableTokenV1 {
  says: the implementation's verified source names the contract StableTokenV2
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d83f22b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RUSD (Reserved USD) proxy over StableTokenV2 (implementation 0xb706cd6a, verified on Sourcify
    after the dossier was built): permit recovers the holder''s ECDSA signature (all gas, no ERC-1271 or code-size
    check) and refuses others with ERC2612InvalidSigner; a direct approve works. Paused with supply 0. PQ-19 migration
    notice, INFORMATIONAL (was LOW), a candidate; who holds the roles stays a question. Refuter agreed. Reader correction:
    contract.name set to StableTokenV2 with a source check (name-src), since verify_card found the implementation
    verified.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside direct approve, a PQ-19 INFORMATIONAL notice; name from verified source"
  claims: "b0c2699ff60aebdbab7687d5b728e9db02004872ec36502038b647b0c9dddeb5"
related: []
---

## What happens

The Reserved USD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. At this block it is paused and has no supply. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0d83f22b60eeec41676b8252c9493824ca8e6373#code) recovers the signer with ECDSA and refuses it unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0d83f22b60eeec41676b8252c9493824ca8e6373#code) sets the caller's own allowance without a signature, even while the token is paused.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to unverified code (0xb706…965e) whose selectors are those of an upgradeable, pausable ERC-20 with permit, roles and a blacklist. A permit call with a well-formed signature that recovers a random address (r = the secp256k1 generator x, s = 1, v = 27, owner 0x1111…1111, future deadline) reverts with ERC2612InvalidSigner(0xb147…8e2e, 0x1111…1111): the recovered address is compared with the holder, and permit is not blocked by the pause. approve from any address returns true while paused; transfer reverts with EnforcedPause. Neither isValidSignature selector is in the implementation, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the scanner found no gas constant, and the permit call reaches the recovery and the signer comparison.
- Ruled out: a closed path: permit still reaches the signer comparison while the token is paused; the pause and the zero supply are stated on the card instead.
- Ruled out: a second recovery in another function: the scanner counts one recovery in the implementation.

### Questions

- Who holds DEFAULT_ADMIN_ROLE, PAUSER_ROLE, MINTER_ROLE and UPGRADER_ROLE at block 26,438,999 (only RoleGranted logs show it), and is any of them live, so that the token can be unpaused, minted and permit used again?
- The implementation is not verified: the reading rests on the selectors and on calls; a verified source or a review of the bytecode should confirm that permit is the only signed function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
