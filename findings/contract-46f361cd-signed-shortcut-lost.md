---
id: contract-46f361cd-signed-shortcut-lost
format: 2
title: Mark404 Miner holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder with real code still approves by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  code: bytecode
  code_url: https://etherscan.io/address/0x46f361cd02ca4e25606e717705410ab8cdd157c4#code
  proxy_of: '0xdf017a04ae17b417db444805f8f9a24ca1da24bc'
  copies: 2
  family: 124c612fbe3c8743c5bcbaf4140948d9
  upgradeable: 'yes'
  admin: '0x6f2539fd29f2f2d8bef16a77c490309b218a856b'
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly once their accounts take real code; the owner can add ERC-1271
  to permit by upgrade.
evidence_level: bytecode
checks:
- id: name
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  fn: name()(string)
  is: Mark404 Miner
  says: the token's name on chain is Mark404 Miner
  for:
  - what
- id: permit-sel
  selector: '0xdf017a04ae17b417db444805f8f9a24ca1da24bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xdf017a04ae17b417db444805f8f9a24ca1da24bc'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdf017a04ae17b417db444805f8f9a24ca1da24bc'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b97467c47b29825245959bbcb3aab2e2e3e080d98f1bab605179022358004197c53ec8c15f452fc2842ec2896c442cecf01e056cebb11cdfb5b5f9d7b7c91704b'
  is: 0x
  says: a permit signed by the owner's ECDSA key is accepted at the block
  for:
  - evidence-2
  - what
- id: bad-signer
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b97467c47b29825245959bbcb3aab2e2e3e080d98f1bab605179022358004197c53ec8c15f452fc2842ec2896c442cecf01e056cebb11cdfb5b5f9d7b7c91704b'
  reverts_with: '0x815e1d64'
  says: permit refuses a signature whose recovered address is not the owner (InvalidSigner)
  for:
  - evidence-2
  - what
- id: approve-ok
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  fn: totalSupply()(uint256)
  is: '13199903416398188378'
  says: 13.2 tokens are in circulation
  for:
  - whose
- id: owner-bal
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f2539FD29F2f2D8BeF16a77C490309B218a856b'
  is: '155270456899413085'
  says: the owner holds 0.155 of them; the rest is held by others
  for:
  - whose
- id: owner
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  fn: owner()(address)
  is: '0x6f2539FD29F2f2D8BeF16a77C490309B218a856b'
  says: the owner at the block
  for:
  - action
- id: owner-live
  nonce: '0x6f2539fd29f2f2d8bef16a77c490309b218a856b'
  min: 211
  says: the owner is an account that has sent 211 transactions
  for:
  - action
- id: upgrade
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  data: '0x4f1ef286000000000000000000000000df017a04ae17b417db444805f8f9a24ca1da24bc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6f2539fd29f2f2d8bef16a77c490309b218a856b'
  is: 0x
  says: the owner can call upgradeToAndCall at the block
  for:
  - action
- id: upgrade-owner-only
  call: '0x46f361cd02ca4e25606e717705410ab8cdd157c4'
  data: '0x4f1ef286000000000000000000000000df017a04ae17b417db444805f8f9a24ca1da24bc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46f361cd, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy of the Mark404 Miner ERC-404 token (unverified implementation 0xdf017a04), read from bytecode
    and simulated calls: permit recovers an EIP-2612 ECDSA signature and accepts it only from the owner; no ERC-1271;
    approve works directly. A holder whose account takes real code loses permit only: migration notice, LOW to INFORMATIONAL,
    same pattern. The live owner (211 txs) can upgrade the proxy. whose users: the token is held by users, and the
    refuter showed the WETH held is stakers'' per-epoch rewards. Refuter agreed; no corrections. Candidate: bytecode
    evidence.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: At the block a test-key permit succeeds and the same signature for another owner reverts InvalidSigner (permit-ok, bad-signer); a holder's direct approve returns true; no 1271 selector"
  claims: "15e29ba593096da226872c585398a16c8e9f13cfd0d9ad6d0cd2b9208777ae82"
related: []
---

## What happens

The Mark404 Miner token lets a holder approve a spender with an ECDSA-signed permit, and permit is open at the block. A holder whose account takes real code can no longer sign a permit; it still calls approve itself, and an EIP-7702 delegation keeps working.

## Evidence

- [The token's code](https://etherscan.io/address/0xdf017a04ae17b417db444805f8f9a24ca1da24bc#code) checks permit with the EIP-2612 type hash and ecrecover, and has no ERC-1271 check.
- [The token](https://etherscan.io/address/0x46f361cd02ca4e25606e717705410ab8cdd157c4#code) accepts a valid permit at the block and refuses a wrong signer with InvalidSigner.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy (NpProxy) to unverified UUPS code at 0xdf017a04, an ERC-404 token named Mark404 Miner (4M4). Its dispatcher routes permit (0xd505accf) to code that builds the EIP-712 digest with the EIP-2612 Permit type hash and the stored DOMAIN_SEPARATOR, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x1e52), and reverts InvalidSigner (0x815e1d64) unless the recovered address is the owner argument; then it sets the allowance. A simulated permit signed by a test key succeeds at the block; the same signature with another owner reverts InvalidSigner. approve (0x095ea7b3) from a holder returns true, so a holder whose account takes real code keeps the act. The owner (an EOA with nonce 211) can upgrade through upgradeToAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a fixed gas amount: the recovery STATICCALL takes GAS, all remaining gas.
- Ruled out: a closed or paused path: a valid permit simulated at the block succeeds; paused() does not exist (the call reverts).
- Ruled out: unused implementation: this address is the proxy in use, with a supply of 13.2 tokens held mostly by others than the owner; the implementation 0xdf017a04 is the only other address of the code family and is not a token in use on its own.
- Ruled out: the WETH the proxy holds (about 0.0068 WETH) moves by no signature path checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
