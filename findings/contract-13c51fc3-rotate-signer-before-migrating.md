---
id: contract-13c51fc3-rotate-signer-before-migrating
format: 2
title: Chain Gates bridge stops if its signer or validator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a key's account takes real code; the live admin can install a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  project: chain-gates
  code: bytecode
  code_url: https://etherscan.io/address/0x13c51fc3fc9710cea11cd85cd362e353161f6a67#code
  copies: 2
  family: dfeefb85fe47aa43f4350909c76fed22
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new key with setValidator, or pause and call setSystemSigner, before the current key's account
  moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to precompile 1 with all remaining gas
  for:
  - evidence-1
- id: zero
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 6001600160a01b038116620029e057600060019250925050620029e756
  says: a zero recovered address is returned as an error instead of an address
  for:
  - what
- id: zero-revert
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b60018160048111156200267657620026766200394c565b1415620026c65760405162461bcd60e51b815260206004820152601860248201527f45434453413a20696e76616c6964207369676e61747572650000000000000000
  says: 'that error reverts with ''ECDSA: invalid signature'' before any comparison with a key'
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: exec-guard
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b620020d862002397565b600080516020620054bc833981519152620020f3816200240956
  says: executeProposal first requires the bridge unpaused and the caller to hold the role kept at 0x54bc (RELAY_ROLE)
  for:
  - notes
- id: exec-cmp
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b6003549091506001600160a01b03808316911614620021fc5760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b9
  says: executeProposal reverts 'Invalid signer' unless the recovered address equals the system signer in slot 3
  for:
  - evidence-1
  - what
- id: refund-guard
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b62001be662002397565b600080516020620054bc83398151915262001c01816200240956
  says: mpcRefund first requires the bridge unpaused and the caller to hold the role kept at 0x54bc (RELAY_ROLE)
  for:
  - notes
- id: refund-cmp
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b6003549091506001600160a01b0380831691161462001d0c5760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b9
  says: mpcRefund reverts 'Invalid signer' unless the recovered address equals the system signer in slot 3
  for:
  - evidence-1
  - what
- id: relay-role
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: RELAY_ROLE()(bytes32)
  is: '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  says: RELAY_ROLE is the hash stored at 0x54bc in the code
  for:
  - notes
- id: dep-msg
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 6004546002546040805160208101929092526001600160a01b039092169181018290523360608201526001608082015262000e57
  says: depositPermit hashes the domain (slot 2), the validator (slot 4), the caller and 1, keeping the validator
    to compare
  for:
  - notes
- id: dep-cmp
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b6001600160a01b03161462000ea35760405162461bcd60e51b815260206004820152601160248201527034b73b30b634b2103b30b634b230ba37b9
  says: depositPermit reverts 'invalid validator' unless the recovered address equals that validator
  for:
  - evidence-1
  - what
- id: liq-key
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b600454604080516020601f88018190048102820181019092528681526001600160a01b039092169162001804
  says: addLiquidity loads the validator from slot 4 and keeps it for the comparison at 0x1804
  for:
  - notes
- id: liq-cmp
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b6001600160a01b031614620018505760405162461bcd60e51b815260206004820152601160248201527034b73b30b634b2103b30b634b230ba37b9
  says: addLiquidity reverts 'invalid validator' unless the recovered address equals that validator
  for:
  - evidence-1
  - what
- id: sel-dep
  selector: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: depositPermit(uint256,bytes32,bytes,bytes,((address,uint256),uint256,uint256),bytes,bytes)
  says: the code dispatches depositPermit
  for:
  - notes
- id: sel-liq
  selector: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: addLiquidity(bytes32,uint256,bytes)
  says: the code dispatches addLiquidity
  for:
  - notes
- id: sel-exec
  selector: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: executeProposal(uint256,uint64,bytes,bytes32,bytes)
  says: the code dispatches executeProposal
  for:
  - notes
- id: sel-refund
  selector: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: mpcRefund(uint64,bytes,bytes32,bytes)
  says: the code dispatches mpcRefund
  for:
  - notes
- id: signer
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: _SystemSigner()(address)
  is: '0x7402B39D66A5f09989994465f40990fe04946D3f'
  says: the stored system signer is 0x7402b39d...
  for:
  - what
- id: signer-eoa
  code: '0x7402b39d66a5f09989994465f40990fe04946d3f'
  is: empty
  says: the system signer's account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x7402b39d66a5f09989994465f40990fe04946d3f'
  is: 0
  says: the system signer has sent no transaction
  for:
  - notes
- id: validator
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: _validator()(address)
  is: '0xE5E97CADE89d3B328D8d34822F2b6baB479ffb09'
  says: the stored validator is 0xe5e97cad...
  for:
  - what
- id: validator-eoa
  code: '0xe5e97cade89d3b328d8d34822f2b6bab479ffb09'
  is: empty
  says: the validator's account has no code
  for:
  - notes
- id: validator-nonce
  nonce: '0xe5e97cade89d3b328d8d34822f2b6bab479ffb09'
  is: 0
  says: the validator has sent no transaction
  for:
  - notes
- id: unpaused
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - what
- id: setval
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b60006200133f8162002409565b6001600160a01b0382166200135357600080fd5b50600480546001600160a01b0319166001600160a01b039290921691909117905556
  says: setValidator checks the caller's DEFAULT_ADMIN_ROLE, refuses the zero address and writes slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsys
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b6000620013838162002409565b6001600160a01b0382166200139757600080fd5b600380546001600160a01b0319166001600160a01b038416179055620013bd336200241556
  says: setSystemSigner checks the caller's DEFAULT_ADMIN_ROLE, refuses the zero address, writes slot 3 and then
    unpauses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whenpaused
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b6200241f62002803565b
  says: the unpause step first runs the check at 0x2803
  for:
  - notes
- id: needs-pause
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 5b60005460ff16620023df5760405162461bcd60e51b815260206004820152601460248201527314185d5cd8589b194e881b9bdd081c185d5cd959
  says: 'the check at 0x2803 reverts ''Pausable: not paused'' unless the bridge is paused'
  for:
  - evidence-2
- id: admin
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: 'true'
  says: 0xfc764285... holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: admin-live
  nonce: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: 23
  says: the admin has sent 23 transactions, so its key is live
  for:
  - action
  - justification
- id: sim-setval
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  data: '0x1327d3d80000000000000000000000000000000000000000000000000000000000000001'
  from: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: 0x
  says: setValidator called by the admin succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sim-setsys-now
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  data: '0x14f223870000000000000000000000000000000000000000000000000000000000000001'
  from: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  reverts_with: 'Pausable: not paused'
  says: 'setSystemSigner called by the admin reverts ''Pausable: not paused'' while the bridge runs'
  for:
  - evidence-2
- id: sim-pause
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  data: '0x80ae1c28'
  from: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: 0x
  says: adminPauseTransfers called by the admin succeeds at the block
  for:
  - action
  - evidence-2
- id: sim-setsys-paused
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  data: '0x14f223870000000000000000000000000000000000000000000000000000000000000001'
  from: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  override:
    '0x13c51fc3fc9710cea11cd85cd362e353161f6a67':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the paused flag set, setSystemSigner called by the admin succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-admin
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers RELAY_ROLE, so the admin can grant it
  for:
  - notes
- id: executed
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  data: '0xe3a791e300000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000143'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: proposal nonce 323 from domain 56 is marked executed
  for:
  - notes
- id: not-executed
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  data: '0xe3a791e300000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000144'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: proposal nonce 324 from domain 56 is not marked executed
  for:
  - notes
- id: handler
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: _resourceIDToHandlerAddress(bytes32)(address)
  args:
  - '0x0000000000000000000000fd4f2caf941b6d737382dce420b368de3fc7f2d401'
  is: '0xA25900D23AA98094f83d3bf550681273FBc3A143'
  says: resource 0x...fd4f2caf...01 is handled by 0xa25900d2...
  for:
  - notes
- id: handler-bal
  call: '0xfd4f2caf941b6d737382dce420b368de3fc7f2d4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa25900d23aa98094f83d3bf550681273fbc3a143'
  is: '7926795900381125173041299'
  says: that handler holds 7926795900381125173041299 raw units of the token 0xfd4f2caf...
  for:
  - notes
- id: token-sym
  call: '0xfd4f2caf941b6d737382dce420b368de3fc7f2d4'
  fn: symbol()(string)
  is: PATEX
  says: the token 0xfd4f2caf... is PATEX
  for:
  - notes
- id: lp
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: _resourceIDToLPTokenAddress(bytes32)(address)
  args:
  - '0x0000000000000000000000fd4f2caf941b6d737382dce420b368de3fc7f2d401'
  is: '0x988d58a37Daea0Fc09fE9094a48172D3018E0016'
  says: the bridge's LP token for that resource is 0x988d58a3...
  for:
  - project
- id: lp-name
  call: '0x988d58a37daea0fc09fe9094a48172d3018e0016'
  fn: name()(string)
  is: Chain Gates LP
  says: that LP token is named Chain Gates LP on chain
  for:
  - project
  - what
- id: lp-code
  bytecode: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  has: 436861696e47617465734c503a206d7573742068617665206d696e746572
  says: 'the bridge''s code carries the creation code of a ChainGatesLP token (''ChainGatesLP: must have minter
    role'')'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-13c51fc3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chain Gates bridge, unverified (bytecode, so a candidate): incoming transfers and refunds need
    the system signer''s ECDSA signature (slot 3), and deposits and addLiquidity need the validator''s (slot 4);
    there is no ERC-1271, and a zero recovery reverts first. The live admin (23 transactions) can replace the validator
    directly, and the system signer after pausing (setSystemSigner unpauses again). Live: not paused, both keys
    set, neither key has code. The handler holds about 7.9M PATEX for bridge users; quiet since November 2024. LOW
    -> INFORMATIONAL PQ-17, liveness. The refuter agreed. The project chain-gates rests on the on-chain LP token
    name (lead to confirm). The RELAY_ROLE question stays open.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned bytecode and state checks establish signature dependence on both stored keys, an unpaused bridge, admin key rotation and prior use; no duplicate is listed."
  claims: "733a1ae84445feda89bca38ca3d2b287276f33505c665175c719a2311895b1c5"
related: []
---

## What happens

This Chain Gates bridge executes incoming transfers and refunds on its stored system signer's signature, and deposits on its validator's. Both keys are set; it is not paused. If either account takes real code, that path stops until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x13c51fc3fc9710cea11cd85cd362e353161f6a67#code) reverts 'Invalid signer' or 'invalid validator' unless an ecrecover result matches the stored key.
- In the [code](https://etherscan.io/address/0x13c51fc3fc9710cea11cd85cd362e353161f6a67#code), the admin sets the validator with setValidator, and the system signer with setSystemSigner once paused.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. One recovery routine (OpenZeppelin ECDSA 4.x) calls precompile 1 with all remaining gas; a zero result reverts 'ECDSA: invalid signature' before any key comparison, which is what a signer with real code gets under EIP-8151. executeProposal and mpcRefund need the bridge unpaused and the caller to hold RELAY_ROLE, then revert 'Invalid signer' unless the recovered address equals the system signer in slot 3 (0x7402b39d..., no code, nonce 0). depositPermit hashes the domain, the validator, the caller and 1; it and addLiquidity revert 'invalid validator' unless the recovered address equals the validator in slot 4 (0xe5e97cad..., no code, nonce 0). setValidator writes slot 4 for a holder of the default admin role. setSystemSigner writes slot 3 for one and then unpauses, so it reverts 'Pausable: not paused' unless adminPauseTransfers ran first. 0xfc764285... holds that role (no code, nonce 23) and administers RELAY_ROLE. At the block the bridge is not paused, proposal 323 from domain 56 is marked executed and 324 is not, and the handler of its PATEX resource holds 7926795900381125173041299 raw PATEX units.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a key with code: the code holds no isValidSignature selector, and the one recovery routine reverts on a zero result before any comparison.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas.
- Ruled out: a rated rechecked-signature finding: the system signer's signatures are the operator's own, used by its relayers; a refused validator signature only stops a deposit before anything moves.
- Ruled out: implementation code used only by proxies: the address holds its own keys, admin role, handler and executed proposals, and is not a proxy.

### Questions

- Which accounts hold RELAY_ROLE (0x077a1d52...) on 0x13c51fc3... at block 26,438,999? executeProposal and mpcRefund need one; the RoleGranted and RoleRevoked logs for that role answer it. The admin can grant the role in any case.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
