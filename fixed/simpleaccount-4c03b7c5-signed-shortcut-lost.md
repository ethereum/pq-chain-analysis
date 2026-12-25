---
id: simpleaccount-4c03b7c5-signed-shortcut-lost
format: 2
title: Owner whose account takes real code loses this wallet's signed operations
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving the owner's account to real code, switch to direct calls from the owner, or upgrade this account.
evidence_level: source
checks:
- id: impl
  storage: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the SimpleAccount code at 0x2842...9ec3
  for:
  - evidence-1
- id: owner
  call: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  fn: owner()(address)
  is: '0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e'
  says: the account's owner
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e'
  is: empty
  says: the owner has no code and no delegation
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - notes
- id: entrypoint
  call: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint this account trusts
  for:
  - evidence-3
- id: epnonce
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  - 0
  is: 1
  says: one user operation of this account has run through the EntryPoint
  for:
  - evidence-3
- id: recover
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 73
  - 80
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation is valid only if its ECDSA signature recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: reqexec
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute accepts the EntryPoint or the owner as caller
  for:
  - evidence-2
- id: onlyowner
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 49
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: owner-only functions accept the owner or the account itself
  for:
  - evidence-2
- id: authup
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 105
  - 108
  has: _onlyOwner();
  says: an upgrade needs the owner or the account itself
  for:
  - action
- id: no1271
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no1271old
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 function
  for:
  - evidence-1
  - what
- id: nosetter
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: transferOwnership(address)
  absent: true
  says: no owner setter
  for:
  - notes
- id: ecrec
  bytecode: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  has: 60015afa
  says: the code calls the recovery precompile 0x01 with all remaining gas
  for:
  - notes
- id: init
  call: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e'
  reverts_with: '0xf92ee8a9'
  says: initialize, the only writer of the owner, is already used (InvalidInitialization)
  for:
  - notes
- id: execowner
  call: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  from: '0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e'
  data: '0xb61d27f6000000000000000000000000212a6773b5991cd951e05df5a81a2fd4b2b12d0e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner calling execute directly succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execother
  call: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f6000000000000000000000000212a6773b5991cd951e05df5a81a2fd4b2b12d0e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not Owner or EntryPoint
  says: another caller cannot execute
  for:
  - evidence-2
- id: upgowner
  call: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  from: '0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgother
  call: '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only owner
  says: the EntryPoint cannot upgrade the account
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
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
- who: r-4c03b7c5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SimpleAccount proxy (verified proxy source named ParkERC1967Proxy, not the family''s parent):
    user operations run only when ECDSA recovers the owner, with no ERC-1271 path; the owner can still call execute
    and upgradeToAndCall directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19).
    It holds 0 ETH; project left empty, since nothing on chain names a team. The refuter agrees; no correction to
    the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature (line 77), the owner's direct execute and upgrade paths (lines 69 and 49), the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner's account takes real code."
  claims: "be6f792fd076cacd7ff43dd42350676ad2296fa3496289122d53cc8d304551ba"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "6fd5ea4e29ee13035ed4bba0f581dade663593691effe93c9e6203cc3514cdb3"
related: []
---

## What happens

This ERC-4337 account runs user operations only when an ECDSA signature recovers to its stored owner; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- The [account code](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if its ECDSA signature recovers to the owner, and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x212a6773b5991cd951e05df5a81a2fd4b2b12d0e), a key without code, can call execute and upgradeToAndCall directly; other callers are refused unless they are the EntryPoint or the account.
- The [account](https://etherscan.io/address/0x4c03b7c5544aa8d0ff9b71d7a9bd187cabbebc56) has run one user operation through its EntryPoint and holds no ETH.

## Reviewer notes

### Mechanism

EIP-1967 proxy delegating to the verified SimpleAccount implementation 0x2842...9ec3 (ERC-4337 sample account, EntryPoint 0x4337...f108). validateUserOp, callable only from the EntryPoint, calls _validateSignature (SimpleAccount.sol line 77), which compares ECDSA.recover(userOpHash, signature) with the stored owner and returns SIG_VALIDATION_FAILED on a mismatch. ECDSA.recover calls the precompile with all remaining gas. execute and executeBatch accept the EntryPoint or the owner as caller (line 69); upgradeToAndCall and withdrawDepositTo accept the owner or the account itself (line 49, _authorizeUpgrade lines 105-108). The owner check is a plain caller comparison, so an owner whose account takes real code still acts by direct call. The owner is written only by initialize, already used here (InvalidInitialization), or by an upgrade the owner calls. Under EIP-8151 an owner with real code recovers nothing, every user operation fails validation; bundled and sponsored flows stop, direct control stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A rotation setter: none in the source and no transferOwnership or setOwner selector in the code; the owner changes only through an upgrade the owner itself calls. The row's old root issue was the upgrade-only signer; the owner's direct calls make it the signed-shortcut case.
- Ruled out: Locked funds: the owner can call execute and upgradeToAndCall directly (eth_call from the owner returns without revert), and the account holds no ETH and no USDT, USDC or WETH at the block.
- Ruled out: Not in use: the proxy is initialized with an owner, and the EntryPoint's nonce for it is 1, so one user operation ran.
- Ruled out: Key state: the owner has no code and no delegation, and has sent no transaction itself (nonce 0); it signs user operations.
- Ruled out: ERC-1271: the implementation has neither isValidSignature selector, so a signer with code is never asked.
- Ruled out: Breaks by itself: the recovery forwards all remaining gas to the precompile (no fixed amount); no replay of this account's operation exists in the dossier, and a tight signed verification gas limit would be a question for the wallet software, not shown here.
- Ruled out: The proxy's verified source carries the name ParkERC1967Proxy from another project; its runtime is the plain OpenZeppelin ERC1967Proxy, and nothing on chain names a team for this account, so no project is stated.
- Ruled out: Copies: the dossier lists none.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
