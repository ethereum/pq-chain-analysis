---
id: pendlestakingusdssy-db017075-signed-shortcut-lost
format: 2
title: SY Staking USDS permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  name: PendleStakingUSDSSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xdb01707567cf99c2e2215f1bd8ca567d998415de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 17
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: recover
  source: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: zero-reverts
  source: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery becomes an error, which recover turns into a revert
  for:
  - what
- id: approve-src
  source: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
  - what
- id: permit-ok
  call: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b05adfb8436aab749164faeed533d26e7df50d6724fd7c85892ec2e35d0e4f2f851bfc7f5fbb8de611a1c6001d0a07f48d91f89fc9dd8eb4f5205acf1bed24b01'
  is: 0x
  says: a permit signed by the public test key 0x1111…1111 for its own address 0x19e7…ff2a is accepted
  for:
  - action
  - justification
  - what
- id: permit-wrong-owner
  call: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b05adfb8436aab749164faeed533d26e7df50d6724fd7c85892ec2e35d0e4f2f851bfc7f5fbb8de611a1c6001d0a07f48d91f89fc9dd8eb4f5205acf1bed24b01'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature naming another owner is rejected
  for:
  - what
- id: approve-direct
  call: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder sets its own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  fn: totalSupply()(uint256)
  is: '6024076970269417933'
  says: about 6.02 shares are outstanding at the block
  for:
  - what
- id: staked
  call: '0x0650caf159c5a49f711e8169d4336ecb9b950275'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  is: '6024076970269417933'
  says: the token has 6.02 USDS staked in the Sky staking contract
  for:
  - notes
- id: name
  call: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  fn: name()(string)
  is: SY Staking USDS
  says: the token's name at the block
  for:
  - what
- id: not-paused
  call: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: pause-src
  source: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 162
  - 170
  has: whenNotPaused
  says: only the owner pauses, and the pause gates only token transfers
  for:
  - notes
- id: owner
  call: '0xdb01707567cf99c2e2215f1bd8ca567d998415de'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner is a contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-db017075, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle staking USDS SY: permit is ECDSA-only, approve direct and unpaused. PQ-19, INFORMATIONAL
    from LOW; project pendle. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the holder's ECDSA (PendleERC20Permit lines 49-50), no 1271; approve direct and unpaused; Pendle named line 11"
  claims: "0aee6c0c667fec359b6fbc2ac0bcce9aa401d0be32c1893e557584631605ff40"
related: []
---

## What happens

This Pendle SY Staking USDS token lets a holder approve a spender by a signed permit, which it accepts only when the ECDSA signer is the holder. A holder whose account takes real code loses permit and must call approve itself. About 6.02 shares are outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0xdb01707567cf99c2e2215f1bd8ca567d998415de#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 check.
- [approve](https://etherscan.io/address/0xdb01707567cf99c2e2215f1bd8ca567d998415de#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, builds the EIP-712 digest with the holder's nonce, calls ECDSA.recover and requires the result to equal the owner named in the call, then sets the allowance. OpenZeppelin's tryRecover (ECDSA.sol, lines 139-142) turns an empty precompile result into address(0), and recover reverts on it, so under EIP-8151 a permit of an owner whose account has real code reverts. A permit signed by a public test key for its own address is accepted at the block; the same signature naming another owner reverts with 'ERC20Permit: invalid signature'. approve (PendleERC20.sol, lines 129-133) sets the caller's allowance with no signature and no pause check; the pause in SYBase (lines 162-170, owner only) gates only transfers. The token is not paused at the block; its owner is a contract (an EIP-1967 proxy). The contract stakes the 6.02 USDS backing its shares in the Sky staking contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ECDSA.recover (line 49), and neither the final nor the legacy ERC-1271 selector is in the runtime code.
- Ruled out: an unused address: the contract was deployed directly (no proxy) and has about 6.02 shares outstanding, backed by USDS staked in the Sky staking contract.
- Ruled out: a rated issue: nothing breaks under the change unless a holder moves its own account to real code; the recovery goes through the standard ECDSA helper with all gas, and the dossier lists no replays.
- Ruled out: a closed path: paused() is false, and the pause, which only the owner can set, does not gate approve or permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
