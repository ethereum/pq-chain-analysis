---
id: srel-c22d792a-rotate-signer-before-migrating
format: 2
title: Staked REL vest admin must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the vest admin's account moves to real code; the owner or the vest admin can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  name: sRel
  code: verified
  code_url: https://etherscan.io/address/0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b#code
  copies: 2
  family: 5687e02d1c4891ddd5719eefe69ad6d9
  admin: '0x6e1d15c98742d981e76fe3982027c48d8303c136'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the owner or the vest admin replace the vest admin with setVestAdmin before that key's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  file: sRel.sol
  line: 1927
  has: address signer = ECDSA.recover(digest, _sig);
  says: initVesting recovers the grant signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  file: sRel.sol
  line: 1930
  has: 'require(signer == vestAdmin, "sRel: Claim not authorized");'
  says: the recovered address must equal the stored vestAdmin
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  file: sRel.sol
  lines:
  - 1932
  - 1933
  has: _setUnvestedAmount(msg.sender, _shortAmount, _longAmount);
  says: a valid signature sets the caller's vesting grant
  for:
  - what
- id: funded
  source: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  file: sRel.sol
  lines:
  - 1945
  - 1950
  has: totalSupply() + totalUnvestedAmnt <= r3l.balanceOf(address(this)),
  says: a grant needs REL in the contract beyond the sREL already issued, then mints it as sREL
  for:
  - what
- id: zero
  source: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  file: sRel.sol
  lines:
  - 730
  - 733
  has: if (signer == address(0)) {
  says: a zero recovery is returned as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  file: sRel.sol
  lines:
  - 582
  - 584
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: rotate
  source: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  file: sRel.sol
  lines:
  - 1984
  - 1988
  has: 'require(msg.sender == owner() || msg.sender == vestAdmin, "sRel: not authorized");'
  says: setVestAdmin lets the owner or the current vest admin install a new vest admin
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  fn: owner()(address)
  is: '0x6e1D15c98742d981E76fe3982027C48D8303C136'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-eoa
  code: '0x6e1d15c98742d981e76fe3982027c48d8303c136'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: admin
  call: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  fn: vestAdmin()(address)
  is: '0x649d39c228B4708473220cF2A5e19F82Bc35FB51'
  says: the stored vest admin key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0x649d39c228b4708473220cf2a5e19f82bc35fb51'
  is: empty
  says: the vest admin is an account without code, so it signs today
  for:
  - action
  - justification
- id: name
  call: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  fn: name()(string)
  is: Staked REL
  says: the token is Staked REL
  for:
  - what
- id: r3l
  call: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  fn: r3l()(address)
  is: '0xb6c4267C4877BB0D6b1685Cfd85b0FBe82F105ec'
  says: the REL token the contract holds
  for:
  - what
- id: rel-bal
  call: '0xb6c4267c4877bb0d6b1685cfd85b0fbe82f105ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  is: '100000000000000000000'
  says: the contract holds 100 REL
  for:
  - what
  - whose
- id: supply
  call: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  fn: totalSupply()(uint256)
  is: '100000000000000000000'
  says: 100 sREL are issued, equal to the REL held
  for:
  - what
  - whose
- id: owner-bal
  call: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e1D15c98742d981E76fe3982027C48D8303C136'
  is: '100000000000000000000'
  says: the owner holds all 100 sREL
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: owner-unvested
  call: '0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b'
  fn: unvested(address)(uint256)
  args:
  - '0x6e1D15c98742d981E76fe3982027C48D8303C136'
  is: '97258017345256215121'
  says: about 97.26 of the owner's sREL are still unvested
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
- who: r-c22d792a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sRel (Staked REL) at 0xc22d792a: initVesting recovers an EIP-712 grant signature with OZ 4 ECDSA
    and requires it to equal stored vestAdmin 0x649d...fb51 (EOA); a zero recovery reverts. setVestAdmin lets owner
    0x6e1d...c136 (EOA) or the vest admin replace the key; the owner can also grant directly via setUnvestedAmount.
    At block 26438999 the contract holds 100 REL and no ETH, and 100 sREL are issued, all held by the owner (97.26
    unvested), so no nonzero grant passes until more REL is sent in: dormant, not closed. Rated INFORMATIONAL migration
    notice, PQ-17 rotate-signer-before-migrating; whose operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only vestAdmin grants and key rotation; pinned checks establish the unfunded, dormant path, and no duplicate is listed."
  claims: "12ccb101bf402a4bc0932cc0e55dcd255d782d135de6e525afabea267f5cbcc3"
related: []
---

## What happens

Staked REL lets an account start an sREL vesting grant when the stored vest admin key signs it with ECDSA. If that key's account moves to real code, grants fail; an EIP-7702 delegation keeps working. It holds 100 REL, all backing the 100 sREL issued, so no grant passes until more REL is sent in.

## Evidence

- [initVesting](https://etherscan.io/address/0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b#code) recovers the signature with ECDSA and requires it to equal the stored vestAdmin.
- [setVestAdmin](https://etherscan.io/address/0xc22d792a7bd7acbd1f8fb8fb36b71a51de06e76b#code) lets the owner or the current vest admin install a new key.

## Reviewer notes

### Mechanism

initVesting(short, long, sig) builds an EIP-712 digest of (msg.sender, short, long, the caller's nonce), recovers it with OpenZeppelin 4 ECDSA.recover and requires the result to equal the stored vestAdmin. It then bumps the nonce and calls _setUnvestedAmount, which needs the account to have no unvested tokens and needs totalSupply plus the grant to fit within the REL the contract holds, then mints the grant as sREL. Under EIP-8151 a vestAdmin with real code recovers as zero; tryRecover returns InvalidSignature and recover reverts, so initVesting reverts. setVestAdmin installs a new vestAdmin when called by owner() or by the current vestAdmin. At block 26,438,999 the owner 0x6e1d...c136 and the vest admin 0x649d...fb51 are accounts without code. The contract holds 100 REL and has issued 100 sREL, all held by the owner (97.26 of it unvested), so a grant with a nonzero amount reverts until someone sends REL in; the path is dormant, not closed. The owner can also grant vesting directly with setUnvestedAmount, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a vest admin with code: initVesting compares the ECDSA recovery with vestAdmin and has no other branch.
- Ruled out: a voucher another party already acted on: the grant signature is checked in the same call that uses it, and the vest admin can sign again for any new key.
- Ruled out: a fixed gas amount: OpenZeppelin 4 ECDSA calls the ecrecover builtin, which forwards all gas.
- Ruled out: the same act by the vest admin's own direct call: setUnvestedAmount is owner-only and the owner is a different account from the vest admin; the owner's direct grant is noted in the mechanism.
- Ruled out: sREL permit and delegateBySig check the holder's own signature, and holders keep approve and delegate by direct call; that is a separate signed-shortcut notice, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
