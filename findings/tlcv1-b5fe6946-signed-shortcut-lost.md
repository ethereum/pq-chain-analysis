---
id: tlcv1-b5fe6946-signed-shortcut-lost
format: 2
title: TLC holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: approve and delegate by direct call still work, so nothing is
  locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5fe6946836d687848b5abd42dabf531d5819632'
  name: TLCV1
  code: verified
  code_url: https://etherscan.io/address/0xf8745c392fef5c91fa1cdb0202eff7ca08df55ce#code
  proxy_of: '0xf8745c392fef5c91fa1cdb0202eff7ca08df55ce'
  copies: 2
  family: 4d7c02e819341988beb7be3f95a03749
  upgradeable: 'yes'
  admin: '0x0d1de267015a75f5069fd1c9ed382210b3002ceb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve and delegate by direct call once their accounts take real code; signed permits stop
  working then.
evidence_level: source
checks:
- id: name
  call: '0xb5fe6946836d687848b5abd42dabf531d5819632'
  fn: name()(string)
  is: Liquid Collective
  says: the token at this address is named Liquid Collective
  for:
  - what
- id: supply
  call: '0xb5fe6946836d687848b5abd42dabf531d5819632'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token is initialized and has 1 billion tokens in supply
  for:
  - notes
- id: permit-src
  source: '0xf8745c392fef5c91fa1cdb0202eff7ca08df55ce'
  file: draft-ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-src
  source: '0xf8745c392fef5c91fa1cdb0202eff7ca08df55ce'
  file: ERC20VotesUpgradeable.sol
  lines:
  - 161
  - 168
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xb5fe6946836d687848b5abd42dabf531d5819632'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-direct
  call: '0xb5fe6946836d687848b5abd42dabf531d5819632'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a holder can delegate its votes by a direct call to delegate(address), with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0xb5fe6946836d687848b5abd42dabf531d5819632'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a permit reaches the signature check at the block: a signature from another key is refused there'
  for:
  - what
- id: unpaused
  storage: '0xb5fe6946836d687848b5abd42dabf531d5819632'
  slot: '0xafa81025969cd81e9b635913f017c97ade8d5cbcbc624b87852c4cffbbfc76ed'
  is: 0
  says: the proxy's pause flag is off, so calls reach the token
  for:
  - what
- id: no-1271
  selector: '0xf8745c392fef5c91fa1cdb0202eff7ca08df55ce'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token's code never asks a signer with code through ERC-1271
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
- who: r-b5fe6946, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "dd6773d0c865aeb03378662a37586bcbe5ec23099895f6fce10c78632079583c"
related: []
---

## What happens

The Liquid Collective (TLC) token lets a holder approve a spender or delegate votes with an ECDSA signature (permit, delegateBySig), or by a direct call. A holder whose account takes real code loses the signed path and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf8745c392fef5c91fa1cdb0202eff7ca08df55ce#code) requires the ECDSA-recovered signer to be the owner; approve and delegate take no signature.

## Reviewer notes

### Mechanism

The proxy (a transparent upgradeable proxy with a pause flag) runs TLCV1, built on OpenZeppelin ERC20VotesUpgradeable and ERC20PermitUpgradeable. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, recovers the signer with ECDSAUpgradeable.recover and requires it to equal owner, then approves. delegateBySig (ERC20VotesUpgradeable.sol, lines 152-172) checks the expiry, recovers the signer, checks its nonce and delegates the signer's votes. Neither asks a signer with code through ERC-1271. The same acts are open by direct call: approve (ERC20Upgradeable.sol, lines 141-145) and delegate (ERC20VotesUpgradeable.sol, line 145-147). At the block the proxy's pause slot is 0, so calls reach the implementation; the proxy admin, a contract, could pause it. Under EIP-8151 a holder whose account has real code no longer recovers, so its permits and signed delegations revert; its direct calls are unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation's code has no isValidSignature(bytes32,bytes) selector and permit and delegateBySig call ECDSA recover only.
- Ruled out: a pause closing the path: the pause slot is 0 at the block, and a junk permit reaches the signature check (it reverts with 'ERC20Permit: invalid signature').
- Ruled out: an unused address: the token is initialized, with a total supply of 1,000,000,000 TLC at the block.
- Ruled out: a fixed gas amount: recover uses the Solidity ecrecover builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
