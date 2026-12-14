---
id: qxg-5339034a-signed-shortcut-lost
format: 2
title: QXG holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  name: QXG
  code: verified
  code_url: https://etherscan.io/address/0x5339034ae4855b272dfb49b2c6161091375ed59f#code
  copies: 2
  family: 3afd927820adea756121bbed350243d3
  upgradeable: 'no'
  admin: '0x16a5c1c6e5749a19bc7a5286138b3e89086949c4'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use a direct approve call instead of permit for any account that moves to real code, and tell future holders
  the same.
evidence_level: source
checks:
- id: name
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  fn: name()(string)
  is: QXG Token
  says: the token's name is QXG Token
  for:
  - what
- id: supply
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  fn: totalSupply()(uint256)
  is: '300000000000000000000000000'
  says: the supply is 300,000,000 QXG at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  fn: owner()(address)
  is: '0x16a5c1c6e5749a19bc7a5286138b3e89086949c4'
  says: the owner is 0x16a5c1c6 at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner-eoa
  code: '0x16a5c1c6e5749a19bc7a5286138b3e89086949c4'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: owner-bal
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16a5c1c6e5749a19bc7a5286138b3e89086949c4'
  is: '300000000000000000000000000'
  says: the owner holds 300,000,000 QXG, the whole supply
  for:
  - evidence-3
  - what
  - whose
- id: unlock
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  fn: unlockTime()(uint256)
  is: '1780722366'
  says: unlockTime is 1,780,722,366, before the block's timestamp 1,794,969,479, so the transfer lock no longer
    applies
  for:
  - notes
- id: lock-src
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: contracts/QXG.sol
  lines:
  - 91
  - 101
  has: if (block.timestamp < unlockTime) {
  says: the lock on transfers applies only before unlockTime, and the code only lowers unlockTime
  for:
  - notes
- id: mint-src
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: contracts/QXG.sol
  lines:
  - 29
  - 32
  has: function mint(address to, uint256 amount) external onlyOwner {
  says: only the owner mints, up to the maximum supply
  for:
  - notes
- id: mint-owner
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  data: '0x40c10f1900000000000000000000000016a5c1c6e5749a19bc7a5286138b3e89086949c400000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x16a5c1c6e5749a19bc7a5286138b3e89086949c4'
  is: 0x
  says: the owner can mint at the block
  for:
  - notes
- id: permit-recover
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named holder, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - what
- id: ecdsa-throw
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - what
- id: zero-permit
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  data: '0xd505accf000000000000000000000000a6f25240dce35ff959a34e2c1db9b61258d7c27a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  data: '0xd505accf000000000000000000000000a6f25240dce35ff959a34e2c1db9b61258d7c27a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb66122906fd137fd356a4040ed1e4ddba77c30b9e52ddc36422699f84e5ec93e4c52e0db50a32d00c8eb05f2869e3af27bb8fb0f4302ae3d5666868f8f3af02c'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - notes
- id: no1271
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb66122906fd137fd356a4040ed1e4ddba77c30b9e52ddc36422699f84e5ec93e4c52e0db50a32d00c8eb05f2869e3af27bb8fb0f4302ae3d5666868f8f3af02c'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - justification
  - what
- id: no1271-sel
  bytecode: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x16a5c1c6e5749a19bc7a5286138b3e89086949c4'
  is: true
  says: the owner approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
- id: transfer-direct
  call: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x16a5c1c6e5749a19bc7a5286138b3e89086949c4'
  is: true
  says: the owner transfers by a direct call at the block
  for:
  - notes
- id: no-proxy
  storage: '0x5339034ae4855b272dfb49b2c6161091375ed59f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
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
- who: r-5339034a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QXG token 0x5339034a (verified, standalone, not a proxy). permit (OZ 5.x ERC20Permit) gets the
    signer with ECDSA.recover and requires it to equal the holder; a zero recovery reverts ECDSAInvalidSignature
    and there is no ERC-1271 path. A direct approve does the same thing for the caller, so a holder whose account
    takes real code loses only permit; an EIP-7702 delegation keeps working. At block 26438999 the owner 0x16a5c1c6,
    an account without code, holds the whole supply of 300,000,000 QXG and can mint. unlockTime is in the past,
    so the transfer lock is over. A permit signed by a fresh key is accepted in an eth_call, so the path is live.
    Rated INFORMATIONAL as PQ-19 signed-shortcut-lost (a migration notice). whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only permit, surviving direct approve, owner-held supply and expired transfer lock; PQ-19 fits and no duplicate exists."
  claims: "a7b03c32aa50ad5092ce30c4deccc6dd9bbe7d026d6305914a8acdca580365d6"
related: []
---

## What happens

The QXG token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; its owner, an account without code, holds the whole supply of 300,000,000 QXG. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5339034ae4855b272dfb49b2c6161091375ed59f#code) recovers the signer with ECDSA and requires it to equal the holder; a zero recovery reverts, and it never asks the account.
- [approve](https://etherscan.io/address/0x5339034ae4855b272dfb49b2c6161091375ed59f#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0x5339034ae4855b272dfb49b2c6161091375ed59f#readContract) has 300,000,000 QXG, all held by its owner 0x16a5c1c6.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 42-65) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 59) and reverts with ERC2612InvalidSigner unless it equals the named owner (line 60), then sets the allowance (line 64). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 148-150, 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so its permits revert; an EIP-7702 delegated account still recovers. approve (ERC20, lines 120-124) sets the caller's own allowance, so the same act stays open by a direct call. QXG's own _update override (lines 86-103) blocks transfers from non-whitelisted senders only while block.timestamp < unlockTime; unlockTime (1,780,722,366) is below the block's timestamp and the code only ever lowers it. The owner holds the whole supply and can mint up to MAX_SUPPLY.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key succeeds in an eth_call at the block.
- Ruled out: an unused implementation: this address is not a proxy and its constructor minted the supply to its owner; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and permit is the only function in the source that recovers a signature.
- Ruled out: the transfer lock: unlockTime is past at the block and the owner's direct approve and transfer succeed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
