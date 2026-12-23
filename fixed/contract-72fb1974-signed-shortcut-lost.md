---
id: contract-72fb1974-signed-shortcut-lost
format: 2
title: Baby AI holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed paths are lost, and only by moving an account to real code; direct approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  code: bytecode
  code_url: https://etherscan.io/address/0x72fb19743ff48dc600cf3511e94e2e378f5a32ca#code
  proxy_of: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f643473ef91137ea44262df20b2200dec40adbc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000598317f3760ddfc726bac4017681661a0dca2b8'
  says: the proxy's EIP-1967 implementation slot names 0x0598317f...2b8
  for:
  - notes
- id: impl-code
  code: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  is: contract
  bytes: 13679
  says: the implementation holds 13,679 bytes of contract code
  for:
  - notes
- id: name
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: name()(string)
  is: Baby AI
  says: the token answers Baby AI to name() at the block
  for:
  - what
- id: supply
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000000
  says: the token's total supply at the block is 1e30 base units
  for:
  - evidence-3
- id: paused
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: owner
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: owner()(address)
  is: '0x7f643473ef91137ea44262df20b2200dec40adbc'
  says: the proxy's owner is 0x7f643473...adbc at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x7f643473ef91137ea44262df20b2200dec40adbc'
  is: 80
  says: the owner account has sent 80 transactions
  for:
  - notes
- id: upgrade-other
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: upgradeTo(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: upgradeTo from another address reverts because only the owner may upgrade
  for:
  - notes
- id: permit-sel
  selector: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - evidence-1
  - what
- id: bysig-sel
  selector: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - action
  - evidence-1
  - what
- id: delegate-sel
  selector: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  fn: delegate(address)
  says: the implementation has a direct delegate function
  for:
  - action
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: deleg-typehash
  bytecode: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code holds the Delegation type hash that delegateBySig signs
  for:
  - evidence-1
  - what
- id: ecdsa-recover
  bytecode: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA recovery calls precompile 1 with all remaining gas
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0x0598317f3760ddfc726bac4017681661a0dca2b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 2000000000
  - 28
  - '0x2a6a91cc04ad45305d09f1e7d59ac48f97d044665d4b4a62157dae74d810cc2e'
  - '0x738b6a668717e94a4c4053ab19b6d2b175068410834711d43878bfa54ec1f130'
  is: []
  says: a permit signed by a fresh account is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7f643473ef91137ea44262df20b2200dec40adbc'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 2000000000
  - 28
  - '0x2a6a91cc04ad45305d09f1e7d59ac48f97d044665d4b4a62157dae74d810cc2e'
  - '0x738b6a668717e94a4c4053ab19b6d2b175068410834711d43878bfa54ec1f130'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature named to another holder reverts with invalid signature
  for:
  - evidence-2
  - what
- id: permit-stub
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 2000000000
  - 28
  - '0x2a6a91cc04ad45305d09f1e7d59ac48f97d044665d4b4a62157dae74d810cc2e'
  - '0x738b6a668717e94a4c4053ab19b6d2b175068410834711d43878bfa54ec1f130'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit reverts identically when the named holder answers ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve call from the holder returns true
  for:
  - action
  - evidence-3
  - justification
- id: delegate
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: []
  says: a direct delegate call from the holder succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-ok
  call: '0x72fb19743ff48dc600cf3511e94e2e378f5a32ca'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 0
  - 2000000000
  - 27
  - '0xfb399c4ee3a9cc96b9f6d04eed23e051e487f04081fa8c7486636452312f8024'
  - '0x3403b30491fec21b702a9629e2f3b97ddd4a48ed2de1c10bf089605f76ced1dd'
  is: []
  says: delegateBySig signed by a fresh account is accepted at the block
  for:
  - evidence-2
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns an address only for empty code or an EIP-7702 delegation
  for:
  - action
  - justification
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
- who: r-72fb1974, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 candidate card (bytecode evidence, implementation 0x0598317f unverified):
    Baby AI proxy permit and delegateBySig recover with ECDSA only, no ERC-1271, direct approve and delegate stay
    open; owner can upgrade; live at block with supply 1e30 and paused false'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; bytecode evidence supports permit and delegateBySig ECDSA-only paths beside direct approve and delegate, no ERC-1271 selectors; candidate status kept since implementation is unverified."
  claims: "dce08b6f1095e4ddac513ba6391edb3bff433a203099f012e8df022690787e8a"
related: []
---

## What happens

Baby AI approves a spender by permit, recovering the named holder with ECDSA, or by direct approve. It delegates votes by signed message, recovering the signer with ECDSA, or by direct delegate. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation still works.

## Evidence

- [Implementation code](https://etherscan.io/address/0x0598317f3760ddfc726bac4017681661a0dca2b8#code) has permit and delegateBySig beside direct approve and delegate; no ERC-1271 selector is present.
- [Permit and delegateBySig](https://etherscan.io/address/0x0598317f3760ddfc726bac4017681661a0dca2b8#code) accept a fresh account's ECDSA signature; a permit naming an ERC-1271 holder still reverts.
- [State](https://etherscan.io/address/0x72fb19743ff48dc600cf3511e94e2e378f5a32ca#readContract): totalSupply is nonzero and paused is false; approve and delegate succeed from a holder.

## Reviewer notes

### Mechanism

EIP-1967 proxy (verified ERC1967Proxy) delegates to the unverified implementation 0x0598317f3760ddfc726bac4017681661a0dca2b8 (13,679 bytes). Its selector table and code carry an ERC-20 token with permit and vote delegation. permit (0xd505accf) checks the deadline, builds the EIP-712 Permit digest (type hash 0x6e71edae..., nonce mapping slot 0x161), recovers the signer through ECDSA.tryRecover, which STATICCALLs precompile 0x01 with all remaining gas (offset 0x24e2 GAS, 0x24e3 STATICCALL), and requires the recovered address to equal the holder named in the call (offset 0x118e EQ; revert 'ERC20Permit: invalid signature') before setting the allowance. delegateBySig (0xc3cda520) builds the Delegation digest (type hash 0xe4832905...), recovers the signer the same way, checks its nonce and calls _delegate(signer, delegatee). approve (0x095ea7b3) and delegate (0x5c19a95c) act for msg.sender with no signature. Neither ERC-1271 selector is in the code; a permit naming a holder whose code answers ERC-1271 reverts exactly as without it. At the block name() is 'Baby AI', totalSupply is 1e30 and paused() is false; a key-1 permit and delegateBySig run, and approve and delegate from key 1 run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and a permit naming a holder whose code answers the ERC-1271 magic value reverts with the same invalid-signature reason as without it.
- Ruled out: a fixed gas amount on the recovery: the only call to precompile 1 forwards all remaining gas (GAS before STATICCALL at offset 0x24e2); the other staticcall (the UUPS proxiableUUID check at offset 0x175b) is not to the precompile.
- Ruled out: a signature checked later after another party relied on it: permit and delegateBySig recover and use the signature in the same call.
- Ruled out: a pause, cap or phase that closes the signed paths at the block: paused() is false and a valid permit and delegateBySig both run; the deadline and expiry are the caller's arguments.
- Ruled out: another signed function left out: only permit and delegateBySig take a signature; the single precompile-1 call is shared by both.
- Ruled out: an unused address: the proxy is initialized and in use (name() 'Baby AI', totalSupply 1e30, owner() 0x7f64...), and the dossier lists no copies.
- Ruled out: the upgrade path: upgradeTo (0x3659cfe6) and upgradeToAndCall (0x4f1ef286) are in the implementation, owner() is 0x7f64... (an account with no code and 80 transactions), and upgradeTo from another address reverts 'Ownable: caller is not the owner'; the signed paths are as read at the block.
- Ruled out: no replay is listed for this code family in the dossier, so the card cites none and claims nothing about gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
