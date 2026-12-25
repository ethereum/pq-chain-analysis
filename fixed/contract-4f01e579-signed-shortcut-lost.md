---
id: contract-4f01e579-signed-shortcut-lost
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
  address: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f01e579b50674312db06cd3a9fd5123fb74dd1b#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb6867559070bdce9992c51386f310c91ca0436ed'
value:
  usd: 28
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before moving the owner's address to real code, call the account directly from it, or upgrade the account
  to ask it through ERC-1271.
evidence_level: bytecode
checks:
- id: owner
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  fn: owner()(address)
  is: '0xb6867559070bdce9992c51386f310c91ca0436ed'
  says: the account's owner is 0xb686…36ed
  for:
  - whose
- id: owner-eoa
  code: '0xb6867559070bdce9992c51386f310c91ca0436ed'
  is: empty
  says: 'the owner holds no code at the block: an ordinary key'
  for:
  - whose
- id: owner-nonce
  nonce: '0xb6867559070bdce9992c51386f310c91ca0436ed'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: entrypoint
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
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
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  from: '0x0576a174D229E3cFA37253523E645A78A0C91B57'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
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
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  from: '0xb6867559070bdce9992c51386f310c91ca0436ed'
  data: '0xb61d27f6000000000000000000000000b6867559070bdce9992c51386f310c91ca0436ed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f6000000000000000000000000b6867559070bdce9992c51386f310c91ca0436ed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from anyone but the owner or the entry point reverts
  for:
  - evidence-2
  - justification
  - what
- id: upgrade-owner
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  from: '0xb6867559070bdce9992c51386f310c91ca0436ed'
  fn: upgradeTo(address)()
  args:
  - '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  is: []
  says: the owner can upgrade the account's code directly
  for:
  - action
- id: upgrade-other
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  from: '0x000000000000000000000000000000000000dEaD'
  fn: upgradeTo(address)()
  args:
  - '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  reverts_with: only owner
  says: anyone else's upgrade reverts
  for:
  - notes
- id: init
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: already initialized
  says: the proxy is initialized and cannot be re-initialized
  for:
  - notes
- id: nonce
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  fn: nonce()(uint256)
  is: 0
  says: the account has never run an operation
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  is: 15558502099783075
  says: the account holds 0.0156 ETH
  for:
  - what
- id: deposit
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  is: 14311593818502473
  says: the account has 0.0143 ETH deposited at the entry point
  for:
  - what
- id: withdraw-owner
  call: '0x4f01e579b50674312db06cd3a9fd5123fb74dd1b'
  from: '0xb6867559070bdce9992c51386f310c91ca0436ed'
  fn: withdrawDepositTo(address,uint256)()
  args:
  - '0xb6867559070bdce9992c51386f310c91ca0436ed'
  - 1
  is: []
  says: the owner can withdraw the entry point deposit directly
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
- who: r-4f01e579, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A proxy of the unverified 4337 account logic 0x4cc8335e (not the family''s parent, 0xcc04f1f4):
    user operations run only when ecrecover, given all remaining gas, returns the owner, with no ERC-1271 path;
    the owner, an EOA with no code, can still call execute, withdrawDepositTo and upgradeTo directly, and other
    callers are refused. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19), kept a candidate
    because the logic is unverified. It holds 0.0156 ETH and a 0.0143 ETH EntryPoint deposit; its nonce is 0. The
    refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ECDSA recovery refusing a foreign key, the owner direct execute path with other callers refused, the stored owner, its lack of code and the balances. PQ-19 at INFORMATIONAL fits, and the card stays a candidate because the logic is bytecode evidence."
  claims: "7a472c78e20d6c23c6764b24a5725d919d87474a1c0c1719b24536f8260f4390"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "e014241bae6ed5df965bd5ae13e6e82b4b11522a49b8c3dc9a740b52be497bed"
related: []
---

## What happens

This ERC-4337 account runs operations signed by its owner with ECDSA; the owner can also call it directly. It holds 0.016 ETH and a 0.014 ETH deposit the owner can withdraw. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches.

## Evidence

- The account's [code](https://etherscan.io/address/0x4cc8335e1368e1f7fcadced71d34da6e60a8a699#code) recovers the operation's signer with ECDSA and rejects any key but the owner's.
- The [account](https://etherscan.io/address/0x4f01e579b50674312db06cd3a9fd5123fb74dd1b) accepts direct calls to execute from its owner and refuses them from anyone else.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code 0x4cc8335e with the selectors of an EntryPoint v0.4-era SimpleAccount (validateUserOp with the 11-field UserOperation, execute, executeBatch, upgradeTo, upgradeToAndCall, initialize(address), owner(), nonce(), withdrawDepositTo, addDeposit). entryPoint() returns 0x0576a174. validateUserOp recovers the signature through the ecrecover precompile, forwarding all remaining gas (PUSH1 1 ... GAS, STATICCALL), and compares the recovered address with the owner packed in storage slot 1; a valid signature from another key returns 1 (validation failed). execute accepts msg.sender equal to the entry point or the owner ('account: not Owner or EntryPoint'); upgradeTo and withdrawDepositTo accept the owner ('only owner' for others). So every act a signed operation can do, the owner can do by a direct call, and the owner can upgrade the account. The owner 0xb686 has no code and nonce 0 (never sent a transaction, presumed live). The account's nonce() is 0; it holds 0.0156 ETH and a 0.0143 ETH entry point deposit, both movable by the owner directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: no isValidSignature selector in the code, and a valid signature from another key returns 1 from validateUserOp.
- Ruled out: a fixed gas amount to the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an unused implementation: this address is the initialized proxy (initialize reverts 'already initialized', owner set in slot 1); the implementation 0x4cc8335e is not filed here.
- Ruled out: signer-upgrade-only: the owner keeps every act (execute, upgradeTo, withdrawDepositTo) by direct call, so the signed path is a shortcut, not the only way; moved to signed-shortcut-lost.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
