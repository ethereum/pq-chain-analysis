---
id: contract-2b87a36f-signed-shortcut-lost
format: 2
title: WADZ vault share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a share holder moves its account to real code; that holder can still approve by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b87a36fa0453f03b8859575327089f2f4d63a00'
  code: bytecode
  code_url: https://etherscan.io/address/0x2b87a36fa0453f03b8859575327089f2f4d63a00#code
  proxy_of: '0xc99527cd315f52806335f8466d70ac68644fb3f9'
  copies: 10
  family: 1378b6600cc9a10ae1f29d0f365b4b40
  upgradeable: 'no'
  admin: '0xf274f3de811f5c16282f1cf123230f83c4bdad13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Tell share holders to approve by direct call instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x2b87a36fa0453f03b8859575327089f2f4d63a00'
  has: 363d3d373d3d3d363d73c99527cd315f52806335f8466d70ac68644fb3f95af4
  says: the address is a minimal clone delegating to the constant implementation 0xc99527cd315f52806335f8466d70ac68644fb3f9
  for:
  - evidence-2
  - upgradeable
- id: sel-permit
  selector: '0xc99527cd315f52806335f8466d70ac68644fb3f9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: typehash
  bytecode: '0xc99527cd315f52806335f8466d70ac68644fb3f9'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the implementation holds the ERC-2612 permit type hash
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0xc99527cd315f52806335f8466d70ac68644fb3f9'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation staticcalls address 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x2b87a36fa0453f03b8859575327089f2f4d63a00'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000ead53314fa449bc1b0b76e99318b92be6d70241f0000000000000000000000001111111111111111111111111111111111111111'
  says: permit with a far deadline passes its guards and compares the recovered address with the owner, reverting
    ERC2612InvalidSigner on a mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x2b87a36fa0453f03b8859575327089f2f4d63a00'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can set an allowance by a direct call
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xc99527cd315f52806335f8466d70ac68644fb3f9'
  absent: true
  says: the implementation has no upgradeToAndCall
  fn: upgradeToAndCall(address,bytes)
  for:
  - upgradeable
- id: no-upgrade-2
  selector: '0xc99527cd315f52806335f8466d70ac68644fb3f9'
  absent: true
  says: the implementation has no upgradeTo
  fn: upgradeTo(address)
  for:
  - upgradeable
- id: owner
  call: '0x2b87a36fa0453f03b8859575327089f2f4d63a00'
  fn: owner()(address)
  is: '0xf274f3de811f5c16282f1cf123230f83c4bdad13'
  says: the vault's owner
  for:
  - notes
- id: dead
  call: '0x2b87a36fa0453f03b8859575327089f2f4d63a00'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: 1000
  says: 1,000 shares are burnt at the dead address
  for:
  - notes
- id: supply
  call: '0x2b87a36fa0453f03b8859575327089f2f4d63a00'
  fn: totalSupply()(uint256)
  is: 25812621577
  says: the share supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b87a36f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WADZ CLM USDC/WETH vault clone (unverified): share-token permit ECDSA-only and live; approve
    works; not upgradeable. PQ-19 INFORMATIONAL candidate (whose open). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WADZ CLM vault clone (unverified): share permit ECDSA-only and live; approve works; clone of a fixed implementation. Bytecode and call checks back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "d696c13a4d3ae7c6431a66a20f04eb38fb00bd73bc4936a67125f04055dc3bac"
related: []
---

## What happens

This WADZ vault's share token takes permit, an approval signed with the holder's ECDSA key, and permit is live at the block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve by direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x2b87a36fa0453f03b8859575327089f2f4d63a00#code) rejects a wrong signature with ERC2612InvalidSigner, naming the recovered address and the owner it must match.
- [The code behind it](https://etherscan.io/address/0xc99527cd315f52806335f8466d70ac68644fb3f9#code) holds the ERC-2612 permit type hash and calls the ecrecover precompile with all remaining gas.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone that delegates every call to the constant implementation 0xc99527cd315f52806335f8466d70ac68644fb3f9 (unverified, 12,105 bytes). Its name() is 'WADZ CLM USDC/WETH 0.05': a concentrated-liquidity vault whose ERC-20 shares carry ERC-2612 permit (selector d505accf, the permit type hash at 0x132d). permit hashes the EIP-712 message, calls the ecrecover precompile at 0x2731 forwarding all gas, and compares the recovered address with the owner argument; a mismatch reverts with ERC2612InvalidSigner(recovered, owner), as a call with a valid deadline and a wrong signature shows at the block, so the deadline and nonce guards pass and no pause stands in front of the signature. approve(address,uint256) lets any holder set an allowance by a direct call. The clone's target is a constant, and the implementation has no upgrade selector; its two DELEGATECALL bytes lie after the final revert, in constant data (ERC-7201 slots and metadata), not in executable code. The owner, 0xF274f3DE811f5c16282F1cF123230f83C4bDAd13, an account with code, cannot change permit. The vault itself holds nothing; balances() reports 26,359,398 USDC base units and 10,907,226,107,061,211 wei of WETH through its strategy 0x76B770952ED5Af876Ff3b2398C64b131e7616dDd.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the only recovery is the permit one at 0x2731, and the revert shows the recovered address is compared with the owner directly.
- Ruled out: a closed path: permit with a far deadline and a fresh nonce reaches the signature comparison at the block.
- Ruled out: an upgrade path: the clone delegates to a constant address and the implementation lacks upgradeTo and upgradeToAndCall.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount fails under the new price; the dossier lists no replays.
- Ruled out: copies: the dossier names 10 addresses with this code; this card covers this address only.

### Questions

- Who holds this vault's shares? Of the 25,812,621,577 shares, 1,000 sit at 0x…dEaD and none at the owner or the strategy; the rest need Transfer logs to name their holders, which decides whose money the shares are.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
