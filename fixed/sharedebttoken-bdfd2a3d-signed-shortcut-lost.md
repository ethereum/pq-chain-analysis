---
id: sharedebttoken-bdfd2a3d-signed-shortcut-lost
format: 2
title: Silo debt-share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  name: ShareDebtToken
  code: verified
  code_url: https://etherscan.io/address/0xa69fa9582065e9efe9aabf8af686b6e36bc78f49#code
  proxy_of: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  copies: 180
  family: 7e2b21d519e300ac3215374a94682298
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell debt-share holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: clone
  bytecode: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  has: 363d3d373d3d3d363d73a69fa9582065e9efe9aabf8af686b6e36bc78f495af4
  says: this address is an EIP-1167 clone whose implementation 0xa69fa958 is fixed in its own code
  for:
  - upgradeable
- id: impl-slot
  storage: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admin-slot
  storage: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: permit-fn
  selector: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - what
- id: approve-fn
  selector: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  fn: approve(address,uint256)
  says: the code that runs has approve
  for:
  - evidence-2
- id: permit-wrap
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: silo-core/contracts/utils/ShareToken.sol
  lines:
  - 163
  - 175
  has: ERC20PermitUpgradeable.permit(owner, spender, value, deadline, v, r, s);
  says: the share token's permit is OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit-guard
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: silo-core/contracts/utils/ShareToken.sol
  line: 172
  has: NonReentrantLib.nonReentrant(_getSiloConfig());
  says: 'guard: permit first checks the Silo''s cross-reentrancy flag'
  for:
  - what
- id: guard-config
  call: '0xaa5ed72b3ca4ae7da178e7beff838f31e5c63342'
  fn: reentrancyGuardEntered()(bool)
  is: false
  says: 'guard: the cross-reentrancy flag permit reads is false at the block'
  for:
  - what
- id: permit-recover
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: permit-match
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit requires the recovered address to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: gitmodules/openzeppelin-contracts-5/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no gas limit written
  for:
  - evidence-1
- id: ecrecover-zero
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: gitmodules/openzeppelin-contracts-5/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 145
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is an error, and recover reverts
  for:
  - what
- id: domain
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - SiloShareTokenEIP712Name
  - '1'
  - 1
  - '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: 'the permit domain is initialized for this address: name SiloShareTokenEIP712Name, version 1, chain 1'
  for:
  - evidence-3
  - what
- id: init
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: silo-core/contracts/utils/ShareToken.sol
  line: 230
  has: __ERC20Permit_init(_NAME);
  says: the initializer sets the permit domain
  for:
  - notes
- id: permit-live
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000bdfd2a3d92cbb7c0ab760f9ec80908774d30838a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000001b766fa936de3bead44bb40f726f4bc0fafb1807dd30f733dbfda6f79e703d34692d1de04867706e07040b40fa7b5ba8f51b0e76e46eae80eae3299727d7e65e3300000000000000000000000000000000000000000000000000000000000000000000000000000000bdfd2a3d92cbb7c0ab760f9ec80908774d30838a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003039'
  says: 'a valid ECDSA signature is accepted at the block: permit runs and the allowance for the signer reads the
    value it set, in the same call'
  for:
  - evidence-3
  - what
- id: allowance-before
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  fn: allowance(address,address)(uint256)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  is: 0
  says: the signer's allowance for that spender is zero before the permit call
  for:
  - evidence-3
- id: permit-bad
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000001b766fa936de3bead44bb40f726f4bc0fafb1807dd30f733dbfda6f79e703d34692d1de04867706e07040b40fa7b5ba8f51b0e76e46eae80eae3299727d7e65e33'
  reverts_with: '0x4b800e46'
  says: a signature that recovers another address is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: approve-call
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a direct approve from a plain address succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-src
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: silo-core/contracts/utils/ShareToken.sol
  lines:
  - 151
  - 160
  has: result = ERC20Upgradeable.approve(spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code that runs
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code that runs
  for:
  - notes
- id: supply
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  fn: totalSupply()(uint256)
  is: 0
  says: no debt shares are outstanding at the block
  for:
  - evidence-3
  - what
- id: debt-token
  call: '0xaa5ed72b3ca4ae7da178e7beff838f31e5c63342'
  fn: getDebtShareTokenAndAsset(address)(address,address)
  args:
  - '0x4902F25cf6486840F9dED17A6b3AF74fE107fffc'
  is:
  - '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  - '0x10cbdAe955725baC7bCc20335e304b4A48fD8919'
  says: this address is the debt share token of Silo 0x4902F25c for asset 0x10cbdAe9
  for:
  - notes
- id: name
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  fn: name()(string)
  is: 'Silo Finance PENDLE-LPT-WRAPPED Debt, SiloId: 118'
  says: the token is the debt share of Silo market 118
  for:
  - evidence-3
- id: mint
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: silo-core/contracts/utils/ShareDebtToken.sol
  line: 38
  has: function mint(address _owner, address _spender, uint256 _amount) external virtual override onlySilo {
  says: only the Silo mints debt shares, and nothing in this function caps the supply
  for:
  - notes
- id: silo-assets
  call: '0x4902f25cf6486840f9ded17a6b3af74fe107fffc'
  fn: totalAssets()(uint256)
  is: 0
  says: the Silo that mints this debt token holds no assets at the block
  for:
  - notes
- id: silo-liquidity
  call: '0x4902f25cf6486840f9ded17a6b3af74fe107fffc'
  fn: getLiquidity()(uint256)
  is: 0
  says: the Silo that mints this debt token has no liquidity at the block
  for:
  - notes
- id: permit-write
  source: '0xa69fa9582065e9efe9aabf8af686b6e36bc78f49'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit then writes the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: owner-call
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  fn: owner()(address)
  reverts: true
  says: 'owner() reverts: no owner can change this code'
  for:
  - upgradeable
- id: admin-call
  call: '0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a'
  fn: admin()(address)
  reverts: true
  says: 'admin() reverts: no admin can change this code'
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdfd2a3d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShareDebtToken (a 45-byte EIP-1167 clone of Silo''s debt-share code) has an ECDSA permit beside
    a direct approve, with no ERC-1271 selector, so a holder loses only the signed approval, and only by moving
    its own account to real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). The permit is live at
    the block (a valid signature sets the allowance) although supply is zero, so no holder exists today. upgradeable
    is stated no against the tool''s empty read, backed by the fixed clone target and empty EIP-1967 slots. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit writes the allowance via the clone, approve returns true, no 1271 selector, supply 0; the 45-byte clone with a fixed target and empty EIP-1967 slots backs upgradeable no"
  claims: "e000ddeef9efb5e2c9e3838c9a574ec8d14d030ccb2f3377f39735a2de654417"
related: []
---

## What happens

This Silo debt-share token has no debt outstanding; its permit path is live at the block: a valid signature sets the allowance and no guard is closed. A holder whose account takes real code loses permit; approve still works and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa69fa9582065e9efe9aabf8af686b6e36bc78f49#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0xa69fa9582065e9efe9aabf8af686b6e36bc78f49#code) sets the caller's own allowance with no signature; a call from a plain address returns true at the block.
- [The debt token](https://etherscan.io/address/0xbdfd2a3d92cbb7c0ab760f9ec80908774d30838a#code) accepts a valid permit signature at the block; no debt is outstanding, so no holder holds it today.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of Silo's ShareDebtToken implementation 0xa69fa9582065e9efe9aabf8af686b6e36bc78f49, so the permit it runs is ShareToken.permit (lines 163-175): it passes the Silo's cross-reentrancy check, then ERC20PermitUpgradeable.permit rejects an expired deadline, consumes the owner's nonce, recovers the signer with ECDSA.recover (line 66; ecrecover on ECDSA.sol line 142), reverts unless the recovered address is the owner named in the call (line 67) and writes the allowance with _approve (line 71). The EIP-712 domain is set in _shareTokenInitialize (line 230) and reads name SiloShareTokenEIP712Name, version 1, chain id 1 and this address. approve (lines 151-160) sets the caller's own allowance with no signature. At the block the cross-reentrancy flag is false, a valid signature sets an allowance, and no debt share is outstanding. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 180 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover calls Solidity's ecrecover, which forwards all gas (ECDSA.sol line 142); no stipend is written, so the path does not fail for everyone at activation.
- Ruled out: A signature another party holds and acts on (PQ-15): permit checks the signature in the same call that uses it, so nothing is re-checked later.
- Ruled out: A stored or fixed key (PQ-17): the recovered address is compared with the owner named in the call, never with a stored key, and approve does the same act without a signature.
- Ruled out: An ERC-1271 path for an owner with real code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: A closed or dormant path: the EIP-712 domain is initialized for this address, the Silo's cross-reentrancy flag is false at the block, and a valid signature sets an allowance in a call at the block; no pause, setter or key gates permit.
- Ruled out: Dropping the row as unused: no debt share is outstanding at the block and nothing called this address in 90 days, but the path is open to any future holder; the Silo mints debt shares when it lends (mint, onlySilo, no cap) and holds no assets and no liquidity at the block.
- Ruled out: The 179 other addresses that run this code: this card is this address alone, and each copy is its own row.
- Ruled out: A second signed path on this contract: the only recovery in the source is the inherited OpenZeppelin permit; setReceiveApproval and the receive-allowance setters are called by the account itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
