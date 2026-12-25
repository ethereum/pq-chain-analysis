---
id: contract-fa5faad4-signed-shortcut-lost
format: 2
title: ERC-4337 wallet owner loses user operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  code: bytecode
  code_url: https://etherscan.io/address/0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
value:
  usd: 7
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  says: the proxy runs implementation 0x4cc8335e
  for:
  - evidence-1
  - what
- id: ep
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  fn: entryPoint()(address)
  is: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  says: the EntryPoint the wallet trusts
  for:
  - what
- id: recover
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls precompile 1 (ecrecover) with STATICCALL, forwarding all gas
  for:
  - evidence-1
  - what
- id: validate-other
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fa5faad42d9e3e6e270c0c78d5e48786b74596f8000000000000000000000000000000000000000000000000000000000000000b000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by a key other than the owner fails validation (returns 1)
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature either
  for:
  - evidence-1
  - what
- id: owner
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  fn: owner()(address)
  is: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: exec-owner
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  data: '0x4f1ef2860000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a69900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  data: '0x4f1ef2860000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a69900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - action
  - evidence-2
- id: init
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: nonce
  call: '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  fn: nonce()(uint256)
  is: '11'
  says: the wallet has run 11 user operations (nonces 0 to 10)
  for:
  - evidence-3
- id: op-tx
  tx: '0x9a761c65268744d592da66cc1ffa2328022a21379c3023f7788012bafef22d15'
  to: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  ok: true
  says: a bundle sent to the wallet's EntryPoint succeeded
  for:
  - evidence-3
- id: op-log
  logs: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x8534ebe6e801cc1ee49b1391bd9101c6a4bde760318a60c92465925ee02cbdea'
  - '0x000000000000000000000000fa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  from: 16830661
  to: 16830661
  count: 1
  says: in that bundle the EntryPoint ran this wallet's user operation with nonce 10, the latest
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8'
  is: '3959895519958871'
  says: the wallet holds 0.004 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-fa5faad4, the row's refuter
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
    the owner, which has no code, can still call execute and upgradeToAndCall directly, and other callers are refused.
    Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19), kept a candidate because the
    logic is unverified. Its last user operation ran at block 16,830,661; it holds about 0.004 ETH, plus a 0.0162
    ETH EntryPoint deposit only the owner can withdraw. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ECDSA recovery refusing a foreign key and no ERC-1271 function, the owner direct execute and upgrade paths with other callers refused, the nonce, the bundle transaction and its log, and the balance. PQ-19 at INFORMATIONAL fits, and the card stays a candidate because the logic is bytecode evidence."
  claims: "04658f96451c85dc814b856621143ee548210d524abe355c85b7770b4307c134"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "9ad4f7e1956d13af7e3d2f6ff56cb2a70473c2909397a91f647ce4c21bedf8bf"
related: []
---

## What happens

This wallet runs user operations that its EntryPoint passes on, signed with ECDSA by its owner, who can also call execute directly. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The wallet's [code](https://etherscan.io/address/0x4cc8335e1368e1f7fcadced71d34da6e60a8a699#code) is not verified; it recovers the user operation's signer with ECDSA and has no ERC-1271 function.
- [execute](https://etherscan.io/address/0xfa5faad42d9e3e6e270c0c78d5e48786b74596f8) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the wallet.
- Its latest user operation ran in a [bundle](https://etherscan.io/tx/0x9a761c65268744d592da66cc1ffa2328022a21379c3023f7788012bafef22d15) at block 16,830,661; the wallet holds 0.004 ETH.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of the unverified implementation 0x4cc8335e..., whose selectors and revert strings match the SimpleAccount sample of the ERC-4337 reference code with the nonce kept in the account (EntryPoint 0x0576a174...). validateUserOp accepts calls only from that EntryPoint ('account: not from EntryPoint'), checks the stored nonce ('account: invalid nonce'), then recovers the signer of the eth-signed hash with OpenZeppelin ECDSA: a STATICCALL to precompile 1 forwarding all gas (bytecode offset 0x18f8). A valid signature by a key other than the owner returns validation data 1 (failed) at nonce 11, so only the stored owner passes. The owner (slot 1, with the nonce packed below it) is written only by initialize, which reverts as already initialized. execute (and executeBatch) accept the EntryPoint or the owner as caller; upgradeTo and upgradeToAndCall accept only the owner or the wallet itself ('only owner'). The owner 0xe5809d85... has no code and nonce 0: it has only signed user operations, but it can send a transaction itself. An owner whose account takes real code no longer passes validateUserOp, but keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost. An EIP-7702 delegation at the owner still recovers. The wallet's latest user operation (nonce 10, success) ran at block 16,830,661; the stored nonce is 11.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's upgrade-only signer issue: the owner keeps every act by direct call (execute, upgradeToAndCall from the owner succeed at the block), so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the implementation, and validateUserOp asks no account.
- Ruled out: a setter for the owner: none among the implementation's selectors; initialize reverts as already initialized at the block.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (GAS before STATICCALL), so the higher precompile price fixes no amount in this code.
- Ruled out: an unused implementation: the address is the wallet itself, initialized, with its own owner, nonce 11 and 0.004 ETH plus a deposit at the EntryPoint (getDeposit 0.0162 ETH); the dossier lists no copies.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
