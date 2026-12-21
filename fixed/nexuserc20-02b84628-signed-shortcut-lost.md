---
id: nexuserc20-02b84628-signed-shortcut-lost
format: 2
title: NexusERC20 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  name: NexusERC20
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3#code
  proxy_of: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  copies: 14
  family: 2ef70650ec55e320f15283704562f25f
  upgradeable: 'yes'
  admin: '0x1143cfdafe56b84606700b222225693415eed817'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: proxy-code
  code: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  is: contract
  bytes: 1541
  says: this address holds the proxy's contract code
  for:
  - notes
- id: impl-slot
  storage: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  says: the EIP-1967 implementation slot names the NexusERC20 implementation
  for:
  - notes
- id: admin-slot
  storage: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001143cfdafe56b84606700b222225693415eed817'
  says: the EIP-1967 admin slot names the proxy admin
  for:
  - notes
- id: init-name
  call: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  fn: name()(string)
  is: tes1
  says: 'the proxy is initialized: the token''s on-chain name is tes1'
  for:
  - what
- id: init-symbol
  call: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  fn: symbol()(string)
  is: test
  says: the token's on-chain symbol is test
  for:
  - what
- id: init-guard
  call: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  fn: getGuard()(address)
  is: '0x862faf5e124adbe79f5a7ad05fefa3e64f6c198e'
  says: the token is initialized with a guard set
  for:
  - notes
- id: default-admin
  call: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  fn: defaultAdmin()(address)
  is: '0x7d43d4fe8275552e9efb8361a4c6d17eb4c9ef03'
  says: the token's default admin is set to an account
  for:
  - notes
- id: supply
  call: '0x02b846285c17c069a05f8eab77a427d7250a398a'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: permit-fn
  selector: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: impl-name
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: contracts/NexusERC20.sol
  line: 21
  has: contract NexusERC20 is INexusERC20, ERC20PermitUpgradeable, AccessControl2StepUpgradeable {
  says: the implementation is the NexusERC20 contract with the ERC-20 permit extension
  for:
  - what
- id: permit-body
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 47
  - 70
  has: function permit(
  says: permit is defined here and reads no supply or pause state
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: empty-recovery
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: an empty answer from the precompile is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes the recovery revert
  for:
  - what
- id: no-1271
  bytecode: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: team
  source: '0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3'
  file: contracts/NexusERC20.sol
  line: 16
  has: '@author LayerZero Labs (tinom.eth)'
  says: the verified source names LayerZero Labs as the contract's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-02b84628, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Initialized NexusERC20 proxy (implementation 0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3) whose
    OpenZeppelin ERC20PermitUpgradeable permit recovers the signer with ECDSA and requires it to equal the holder,
    with no ERC-1271 path, beside a direct approve that sets the caller''s allowance. A holder whose account takes
    real code loses permit while approve stays open. Re-rated INFORMATIONAL (PQ-19, migration-notice) from the study''s
    LOW: nothing locks. At block 26,438,999 the proxy is initialized (name tes1, symbol test, guard and default
    admin set), totalSupply is 0, and permit reads no supply or pause state. Fix: tell holders whose accounts take
    real code to call approve directly. Refuter agreed; no corrections.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the initialized NexusERC20 proxy uses ECDSA-only permit with no ERC-1271 selector, approve stays direct, and supply is 0; no duplicate."
  claims: "ae1590a36ba5063e51cee4454d9b63bf87ffef2743ec9505960da79c92d11fcf"
related: []
---

## What happens

This NexusERC20 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. Its name is tes1, its symbol is test, and it has no supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2e0da5cb13bed880de19ed3fa63a2d4565c9b1d3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer through ECDSA.recover (line 64), requires it to equal the owner argument (line 65) and calls _approve. ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 148); an empty answer is treated as an invalid signature (lines 149-150) and reverts (line 173). Under EIP-8151 the precompile returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance with no signature. Nothing asks the holder's account: neither ERC-1271 selector is present. This address is an initialized TransparentUpgradeableProxy (implementation slot names NexusERC20, name tes1, symbol test, guard set) with no supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation code, and permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the verified source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a fixed gas amount or a rated issue: ECDSA.recover calls the ecrecover precompile directly, and permit checks the signature in the same call that uses it.
- Ruled out: an unused implementation: this address is a TransparentUpgradeableProxy, initialized with name tes1, symbol test and a guard set, whose implementation slot names NexusERC20; the token has no supply at the block.
- Ruled out: a closed path: permit reads no supply or pause state, and the token is set up with its default admin and guard, so the zero supply at the block does not close the function.
- Ruled out: other addresses running the same implementation code: this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
