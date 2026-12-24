---
id: contract-3c003eea-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its address takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c003eea3f17f8ae53d3358563d9820e9b05602d#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 1
  upgradeable: 'yes'
  admin: '0x46300ba0e30bb26b98cbe5a769e8662b69f2ba2d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before moving the owner's address to real code, call the account directly from it, or upgrade the account
  to ask it through ERC-1271.
evidence_level: bytecode
checks:
- id: owner
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  fn: owner()(address)
  is: '0x46300ba0e30bb26b98cbe5a769e8662b69f2ba2d'
  says: the account's owner is 0x4630…ba2d
  for:
  - whose
- id: owner-eoa
  code: '0x46300ba0e30bb26b98cbe5a769e8662b69f2ba2d'
  is: empty
  says: 'the owner holds no code at the block: an ordinary key'
  for:
  - whose
- id: owner-nonce
  nonce: '0x46300ba0e30bb26b98cbe5a769e8662b69f2ba2d'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: entrypoint
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  fn: entryPoint()(address)
  is: '0x0576a174D229E3cFA37253523E645A78A0C91B57'
  says: the account trusts ERC-4337 EntryPoint 0x0576a174
  for:
  - what
- id: validate-sel
  selector: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the account code has the ERC-4337 validation function
  for:
  - what
- id: recover
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: validate-other-key
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  from: '0x0576a174D229E3cFA37253523E645A78A0C91B57'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - '0x8bfac5aed2312748d5eed6bcff59a17820d7772ab88a5e7ba0f06a6a3233068733e3304fad5340bba3f684a529dc1cd9c2295c6f499cab6455abd8ba26a06fc71c'
  - '0xabababababababababababababababababababababababababababababababab'
  - 0
  is: 1
  says: an operation with a valid ECDSA signature from a key other than the owner fails validation (1)
  for:
  - evidence-1
  - justification
  - what
- id: direct-owner
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  from: '0x46300ba0e30bb26b98cbe5a769e8662b69f2ba2d'
  data: '0xb61d27f600000000000000000000000046300ba0e30bb26b98cbe5a769e8662b69f2ba2d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f600000000000000000000000046300ba0e30bb26b98cbe5a769e8662b69f2ba2d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from anyone but the owner or the entry point reverts
  for:
  - evidence-2
  - justification
  - what
- id: upgrade-owner
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  from: '0x46300ba0e30bb26b98cbe5a769e8662b69f2ba2d'
  fn: upgradeTo(address)()
  args:
  - '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  is: []
  says: the owner can upgrade the account's code directly
  for:
  - action
- id: upgrade-other
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  from: '0x000000000000000000000000000000000000dEaD'
  fn: upgradeTo(address)()
  args:
  - '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  reverts_with: only owner
  says: anyone else's upgrade reverts
  for:
  - notes
- id: init
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: already initialized
  says: the proxy is initialized and cannot be re-initialized
  for:
  - notes
- id: nonce
  call: '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  fn: nonce()(uint256)
  is: 0
  says: the account has never run an operation
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: deposit
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c003eea3f17f8ae53d3358563d9820e9b05602d'
  is: 0
  says: the account has no deposit at the entry point
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the EntryPoint 0x0576a174... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-3c003eea, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A proxy of an unverified ERC-4337 account in the SimpleAccount v0.4 shape (not a family parent):
    user operations run only when the recovered signer is the owner in slot 1, with no ERC-1271 path; the owner,
    which has no code, can still call execute and upgradeTo directly. Moved from signer-upgrade-only to signed-shortcut-lost,
    INFORMATIONAL (PQ-19), kept a candidate because the logic is unverified. It holds no ETH and its nonce is 0.
    The refuter agrees and notes only that direct calls also work after the owner migrates; no correction to the
    author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ECDSA recovery against the stored owner, a foreign key refused, the owner direct execute and upgradeTo paths with other callers refused, the stored owner and the balance. PQ-19 at INFORMATIONAL fits, and the card stays a candidate because the logic is bytecode evidence."
  claims: "166af58bcb9141676970bef916d010e91e6cfe7c47b35c32e969d734507c264c"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the other findings are copies at other addresses."
  claims: "5000de5df9d097358fce08295efdff2d6c280d957d19645757fd4cae35f2fc69"
related: []
---

## What happens

This ERC-4337 account runs operations signed by its owner with ECDSA; the owner can also call it directly. It has run no operation and holds nothing. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches.

## Evidence

- The account's [code](https://etherscan.io/address/0x4cc8335e1368e1f7fcadced71d34da6e60a8a699#code) recovers the operation's signer with ECDSA and rejects any key but the owner's.
- The [account](https://etherscan.io/address/0x3c003eea3f17f8ae53d3358563d9820e9b05602d) accepts direct calls to execute from its owner and refuses them from anyone else.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code 0x4cc8335e with the ERC-4337 account selectors of an EntryPoint v0.4-era SimpleAccount (validateUserOp with the 11-field UserOperation, execute, executeBatch, upgradeTo, upgradeToAndCall, initialize(address), owner(), nonce()). entryPoint() returns 0x0576a174. validateUserOp is callable only from the entry point; it recovers the signature through the ecrecover precompile, forwarding all remaining gas (PUSH1 1 ... GAS, STATICCALL), and compares the recovered address with the owner packed in storage slot 1 above a 96-bit nonce, returning 1 (validation failed) for another key. execute and executeBatch accept msg.sender equal to the entry point or the owner (revert text 'account: not Owner or EntryPoint'); upgradeTo, upgradeToAndCall and withdrawDepositTo accept the owner or the account itself ('only owner'). So every act a signed operation can do, the owner can do by a direct call. The owner is an account with no code and nonce 0 (never sent a transaction, presumed live). The account's nonce() is 0 (no operation ever run) and it holds no ETH and no entry point deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: no isValidSignature selector, and a valid signature from another key returns 1 from validateUserOp.
- Ruled out: a fixed gas amount to the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an unused implementation: this address is the initialized proxy (initialize reverts 'already initialized', owner set); the implementation 0x4cc8335e is not filed here.
- Ruled out: signer-upgrade-only: the owner keeps every act (execute, executeBatch, upgrade, withdraw deposit) by direct call, so the signed path is a shortcut, not the only way.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
