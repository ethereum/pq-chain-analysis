---
id: pendleusdesy-3d99935c-signed-shortcut-lost
format: 2
title: SY-USDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  name: PendleUSDESY
  code: verified
  code_url: https://etherscan.io/address/0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4#code
  copies: 4
  family: 2507aec0ce02fd681967b8cac78c198d
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 113921
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - what
- id: approve-direct
  source: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 38
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: yield-token
  call: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  fn: yieldToken()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the token's yield token is USDe
  for:
  - what
- id: supply
  call: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  fn: totalSupply()(uint256)
  is: '113966920910695359211599'
  says: 113,966.92 shares are outstanding at the block
  for:
  - whose
- id: supply-earlier
  call: '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '113966920910695359211599'
  says: 'the same supply at block 26,000,000: unchanged since'
  for:
  - notes
- id: backing
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4'
  is: '113966923444695359211599'
  says: 'this address holds 113,966.92 USDe, at least the shares outstanding: it backs the holders'' shares'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover signer == owner (PendleERC20Permit.sol:49-50, no ERC-1271); approve (PendleERC20.sol:129-131) is the direct path, so PQ-19 fits."
  claims: "e65ebdd58a3e116e8a5096e68dae5330097584ea1e829de12fb207c811c063d7"
related: []
---

## What happens

This Pendle token wraps USDe and lets a holder approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x3d99935c992cb9fb9d86acf9082aacf1bd5bcae4#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-132) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. This address has its own state: SY Ethena USDe, supply 113,966.92 shares at the block, unchanged since block 26,000,000, backed by USDe held at this address; owner is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the address runs its own code and is not a proxy.
- Ruled out: an unused copy: the supply is non-zero and backed by USDe held here; the parent card's address 0xd29a7d69cf5f06ccd777e53d6e437032804abf89 has a different code hash and its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
