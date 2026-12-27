---
id: mixinpaymaster-b942ec94-rotate-signer-before-migrating
format: 2
title: A paymaster's signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the admin or manager can install another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  name: MixinPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code
  copies: 3
  family: 178bb3f815431f12bcacb0bd6d8777b6
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove each old one with removeSigner before a signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: code-addr
  code: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  is: contract
  bytes: 15597
  says: the address runs a 15,597-byte contract, not a proxy or a delegation
  for:
  - notes
- id: sel-signers
  selector: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: signers(address)
  says: the code has a signer map getter
  for:
  - evidence-1
  - what
- id: sel-add
  selector: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: addSigner(address)
  says: the code has a function that adds a signer
  for:
  - action
  - evidence-1
  - what
- id: sel-remove
  selector: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: removeSigner(address)
  says: the code has a function that removes a signer
  for:
  - action
  - evidence-1
- id: sel-role
  selector: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: hasRole(bytes32,address)
  says: the code has the role check the signer functions are guarded by
  for:
  - notes
- id: sel-1271
  selector: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a signer with code
  for:
  - notes
- id: sel-validate
  selector: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has the EntryPoint's paymaster validation entry point
  for:
  - what
- id: sel-entrypoint
  selector: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: entryPoint()
  says: the code exposes its EntryPoint
  for:
  - notes
- id: ec
  bytecode: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  has: '0x6001888888886040515f8152602001604052604051612cc19493929190613c9c565b6020604051602081039080840390855afa'
  says: the code prepares the ecrecover precompile 0x01 and staticcalls it
  for:
  - what
- id: accept
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)
  args:
  - - '0x0000000000000000000000000000000000001234'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xb942ec944a432ef9985cee4abc6996ad151a79e0000000000000000000000000000186a000000000000000000000000000000000010000000000000000000000008d64a50dd9b9a8c453090cf8d60c969148daaced4f3f1d0193610f7ae8610a7b177ca728bfb98e6c5135bd82c5a23bfa75a8d6756db57703c915a598405131841c'
    - 0x
  - '0x2793173b462c5f1a16ae6ca6e722a0bdf9bc3f569bae91066cf3c9725ec13d06'
  - 0
  from: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  override:
    '0xb942ec944a432ef9985cee4abc6996ad151a79e0':
      stateDiff:
        '0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is:
  - 0x
  - 0
  says: a signature by a key whose signers entry is set is accepted (validationData 0)
  for:
  - evidence-1
  - what
- id: refuse
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)
  args:
  - - '0x0000000000000000000000000000000000001234'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xb942ec944a432ef9985cee4abc6996ad151a79e0000000000000000000000000000186a000000000000000000000000000000000010000000000000000000000008d64a50dd9b9a8c453090cf8d60c969148daaced4f3f1d0193610f7ae8610a7b177ca728bfb98e6c5135bd82c5a23bfa75a8d6756db57703c915a598405131841c'
    - 0x
  - '0x2793173b462c5f1a16ae6ca6e722a0bdf9bc3f569bae91066cf3c9725ec13d06'
  - 0
  from: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  is:
  - 0x
  - 1
  says: the same signature is refused (validationData 1) when that entry is not set
  for:
  - evidence-1
  - what
- id: admin
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d'
  is: true
  says: 0xD32d... holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: manager
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x7ec82680e07c518ac87e079a28ddbe132c312453'
  is: true
  says: 0x7EC8... holds MANAGER_ROLE
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-admin
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: signers(address)(bool)
  args:
  - '0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d'
  is: true
  says: 0xD32d... is an approved signer
  for:
  - evidence-2
  - justification
  - what
- id: signer-manager
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: signers(address)(bool)
  args:
  - '0x7ec82680e07c518ac87e079a28ddbe132c312453'
  is: true
  says: 0x7EC8... is an approved signer
  for:
  - evidence-2
  - justification
  - what
- id: signer-third
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: signers(address)(bool)
  args:
  - '0xa6f2a2565dc1638594d06c6908015074b385fbd3'
  is: true
  says: 0xa6F2... is an approved signer
  for:
  - evidence-2
  - justification
  - what
- id: add-admin
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d'
  is: 0x
  says: the admin can add a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: add-manager
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x7ec82680e07c518ac87e079a28ddbe132c312453'
  is: 0x
  says: the manager can add a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: add-plain
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe2517d3f'
  says: an address with neither role is refused
  for:
  - evidence-1
- id: withdraw-plain
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe2517d3f'
  says: only the admin withdraws the EntryPoint deposit
  for:
  - whose
- id: deposit
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: getDeposit()(uint256)
  is: 0
  says: the EntryPoint deposit is zero
  for:
  - evidence-3
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  is: 0
  says: the address holds no ETH
  for:
  - whose
- id: entrypoint
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: entryPoint()(address)
  is: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  says: its EntryPoint is v0.8
  for:
  - notes
- id: code-admin
  code: '0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: code-manager
  code: '0x7ec82680e07c518ac87e079a28ddbe132c312453'
  is: empty
  says: the manager is an account without code
  for:
  - notes
- id: code-third
  code: '0xa6f2a2565dc1638594d06c6908015074b385fbd3'
  is: empty
  says: the third signer is an account without code
  for:
  - notes
- id: nonce-admin
  nonce: '0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d'
  is: 0
  says: the admin has never sent a transaction
  for:
  - notes
- id: nonce-manager
  nonce: '0x7ec82680e07c518ac87e079a28ddbe132c312453'
  is: 0
  says: the manager has never sent a transaction
  for:
  - notes
- id: nonce-third
  nonce: '0xa6f2a2565dc1638594d06c6908015074b385fbd3'
  is: 0
  says: the third signer has never sent a transaction
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the EIP says ecrecover returns nothing for an account with real code, and a delegation still recovers
  for:
  - justification
  - what
- id: name-src
  source: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  file: src/MixinPaymaster.sol
  line: 8
  has: contract MixinPaymaster is SingletonPaymasterV8
  says: the verified source names the contract MixinPaymaster
  for:
  - name
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-admin
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d'
  is: 0x
  says: the admin can add a replacement signer with a direct call
  for:
  - notes
- id: signer-remover-manager
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x7ec82680e07c518ac87e079a28ddbe132c312453'
  is: 0x
  says: the manager can remove a signer with a direct call
  for:
  - notes
- id: signer-remover-stranger
  call: '0xb942ec944a432ef9985cee4abc6996ad151a79e0'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f0000000000000000000000001111111111111111111111111111111111111111'
  says: anyone without a role is refused removing a signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26263-878c-70e8-8b6a-d98aa5ee2bd0, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The paymaster signature is checked against the signers map, and addSigner/removeSigner are admin- or manager-only and succeed from the two role holders the card names."
  claims: "b454f773ae4d5223732cc99b6c1092d03b30ebf2e6385f7723504b150dccbb9e"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "2f297063b75a95d77b9a6a15c5aa16f255b46f46df6b963b7fc4802712bbb405"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: admin 0xD32d and manager 0x7EC8 (accounts without code, presumed live) call addSigner/removeSigner directly behind roles; a role-less caller is refused; all new checks ok."
  claims: "4042fc370fecab52655a0db7a3106e815e8250f312fd4f772637e1408fc3b385"
related: []
---

## What happens

This paymaster sponsors an operation only when the paymaster signature recovers to a key in its signer set. If a signer's account takes real code, its signature stops counting and sponsoring stops: the recovery runs before any code of the signer. The admin or manager can add another key.

## Evidence

- [The code](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) checks the recovered address against its signer map; addSigner and removeSigner are admin- or manager-only.
- [The address](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) has signers 0xD32d..., 0x7EC8... and 0xa6F2...; 0xD32d... is the admin and 0x7EC8... the manager.
- [The address](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) has no EntryPoint deposit at the block.

## Reviewer notes

### Mechanism

ERC-4337 paymaster on EntryPoint v0.8 (entryPoint() = 0x4337084d9e255ff0702461cf8895ce9e3b5ff108). Its 15,597-byte runtime dispatches signers(address), addSigner(address), removeSigner(address), hasRole(bytes32,address), validatePaymasterUserOp, postOp, deposit, getDeposit, withdrawTo, addStake, unlockStake and withdrawStake. A crafted user operation signed with a test key is refused (validationData 1) by validatePaymasterUserOp; the same call with the signers entry for that key set to true in a state override is accepted (validationData 0), so the recovered address is compared with signers[recovered] at slot 1. The code prepares the ecrecover precompile 0x01 and STATICCALLs it. The constructor's args grant DEFAULT_ADMIN_ROLE to 0xD32d..., MANAGER_ROLE to 0x7EC8... and set signers 0xD32d..., 0x7EC8... and 0xa6F2...; all three answer signers() true and are accounts without code and with nonce 0. addSigner and removeSigner succeed from 0xD32d... and 0x7EC8... and revert from a plain address with AccessControlUnauthorizedAccount. getDeposit() and the ETH balance are 0. The runtime is Pimlico's SingletonPaymasterV8: the verified build at 0x84aa6bc8... differs only in its metadata trailer, and the source check for the name reads this address's own verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the runtime has no isValidSignature selector (0x1626ba7e absent).
- Ruled out: a signer fixed in the code: addSigner and removeSigner are present and both succeed from the admin and the manager.
- Ruled out: the dossier's replay (0x29ad...) is a call that uses the code at 0x84aa6bc8..., not this address; it is not cited here.
- Ruled out: a proxy running this code: this address's own storage holds the roles and signers its constructor set, and the study's data lists no proxy pointing here.
- Ruled out: a signer with code today: all three signers have empty code and nonce 0 at the block.

### Questions

- Which team runs this contract? The verified source names it MixinPaymaster, its owner and manager are accounts that have never sent a transaction, and no project is established.
- Is the address in use? It has no EntryPoint deposit at the block and the study's trace found no call in the 90 days to it; nothing on chain shows a sponsored operation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered, not no-vouch, under the census ruling of 2026-12-27 (#5704): the admin or manager replaces a signer by a direct call behind a role check (replayed on a fork: addSigner then removeSigner flip signers[]).
