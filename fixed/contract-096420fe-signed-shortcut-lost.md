---
id: contract-096420fe-signed-shortcut-lost
format: 2
title: Grove LP holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves to real code, and that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  code: bytecode
  code_url: https://etherscan.io/address/0x096420fef6c779da6dec2250c64cb446f0115c68#code
  copies: 3
  family: c41474e45fec000b48a4e6e59bc05aa8
  upgradeable: 'no'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve by a direct call, not a signed permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  fn: name()(string)
  is: Grove LPs
  says: the LP token names itself Grove LPs
  for:
  - what
- id: permit-ok
  call: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x02ef0cd5178bbacb6ba023355f62ceba4528a01715265a6eb72a6996c847ad7e'
  - '0x506a11c3e34037c3b075c6a25f8975f6ee93c8792ecfd2fb0987a689175d3771'
  is: []
  says: a permit signed with ECDSA by the named owner (test key 1) is accepted
  for:
  - evidence-1
  - what
  - whose
- id: permit-other
  call: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x02ef0cd5178bbacb6ba023355f62ceba4528a01715265a6eb72a6996c847ad7e'
  - '0x506a11c3e34037c3b075c6a25f8975f6ee93c8792ecfd2fb0987a689175d3771'
  reverts_with: 'Grove: INVALID_SIGNATURE'
  says: 'the same signature with another owner named is refused: the recovered address must equal the owner'
  for:
  - evidence-1
  - justification
  - what
- id: reason
  bytecode: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  has: 47726f76653a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason Grove: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve
  call: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x2ff9d7be466f674c8640466a55ffdd02b3a00864'
  is: true
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: supply
  call: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  fn: totalSupply()(uint256)
  is: 9033238894485855230
  says: 'LP tokens are outstanding: the pair''s reserves belong to their holders'
  for:
  - whose
- id: tx
  tx: '0x769fdec2e2aa44c8cf941eaf80dd773065944aadd9f55e6f4c3aa6127a3da78c'
  to: '0xE764842BdC348EA1166Eda4d18504911088EB7C0'
  ok: true
  says: a holder's call to a router's removeLiquidityETHWithPermit succeeded in block 16,484,809
  for:
  - evidence-2
- id: holder-nonce
  call: '0x096420fef6c779da6dec2250c64cb446f0115c68'
  fn: nonces(address)(uint256)
  args:
  - '0x2ff9d7be466f674c8640466a55ffdd02b3a00864'
  is: 1
  says: that holder has used one permit on this pair
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-096420fe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Grove LP pair: permit accepts only an ECDSA signature from the named owner (shown
    by a simulated signature and its refusal for another owner); approve stays direct. PQ-19, INFORMATIONAL (re-rated
    from LOW), candidate on bytecode. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts test-key-1 signature for its owner and reverts INVALID_SIGNATURE for another owner; approve works directly; no 1626ba7e; tx receipt shows permit Approval then burn on this pair"
  claims: "4b26d81cb77766b68db30ff5c7514c02fe4b8723cac767937f5448bd1e084c6c"
related: []
---

## What happens

This Grove pair's LP token lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. Permit accepts only a signature that recovers the named owner, so a holder whose account takes real code loses it; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x096420fef6c779da6dec2250c64cb446f0115c68#code) accepts a signature by the named owner and reverts with "Grove: INVALID_SIGNATURE" when another owner is named.
- [A holder's 2023 transaction](https://etherscan.io/tx/0x769fdec2e2aa44c8cf941eaf80dd773065944aadd9f55e6f4c3aa6127a3da78c) removed liquidity through a router with a signed permit.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair fork (name() 'Grove LPs', token0 0x10f4...9bfe, token1 WETH, factory 0x6c56...6e54). Its selectors match UniswapV2Pair, including permit (0xd505accf), DOMAIN_SEPARATOR, PERMIT_TYPEHASH and nonces. A simulated permit at the block, signed for owner 0x7e5f...5bdf (the public test key 1) with spender 0x...dead, value 1 and deadline 4102444800, succeeds; the same signature with 0x...dead named as owner reverts with 'Grove: INVALID_SIGNATURE'. So permit recovers the signer with ECDSA and requires it to equal the named owner, as in UniswapV2Pair. approve(address,uint256) is a direct call that any holder makes without a signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, permit reverts for that owner, and approve still works. The 2023 transaction called a router's removeLiquidityETHWithPermit (0xded9382a) from the holder 0x2ff9...0864, whose nonce on this pair is 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: an upgrade path: no upgradeTo selector and no proxy; the scaffold reads the code as not upgradeable.
- Ruled out: a rated issue: nothing here fails under the change unless a holder moves to real code, the study's scan found no fixed gas amount for the recovery, and the dossier lists no replays.
- Ruled out: copies: two other addresses run this code (the study's data); this card covers this address only. The dossier lead says no transaction called it in the last 90 days; I could not check that without logs, so the card does not say it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
