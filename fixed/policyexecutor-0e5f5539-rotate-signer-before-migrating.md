---
id: policyexecutor-0e5f5539-rotate-signer-before-migrating
format: 2
title: Session-key swaps stop if a session key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a session key's account takes real code; the session's user can open a new
  session first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  name: PolicyExecutor
  project: ctrl-protocol
  code: verified
  code_url: https://etherscan.io/address/0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each session's user open a new session with another key before the old key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 337
  has: address signer = digest.recover(signature);
  says: the swap signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 338
  has: require(signer == session.sessionKey, "Invalid signature");
  says: the recovered address must equal the session's stored key
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 363
  has: IERC20(tokenIn).safeTransferFrom(session.user, address(this), amountIn);
  says: the swapped tokens are pulled from the session's user
  for:
  - what
- id: keeperonly
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 381
  has: ) external nonReentrant notPaused onlyKeeper returns (uint256 amountOut) {
  says: executeSwap runs only for an authorized keeper while not paused
  for:
  - evidence-1
  - what
- id: keeperonlyeth
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 437
  has: ) external nonReentrant notPaused onlyKeeper returns (uint256 amountOut) {
  says: executeSwapToETH runs only for an authorized keeper while not paused
  for:
  - evidence-1
  - what
- id: create
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  lines:
  - 259
  - 276
  has: 'sessionKey: sessionKey,'
  says: createSession, open to any caller, stores a new session with the caller as user and a key of its choice
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  lines:
  - 293
  - 297
  has: require(session.user == msg.sender, "Not session owner");
  says: revokeSession lets the session's user end it
  for:
  - action
  - evidence-2
  - justification
- id: ozrecover
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery is an InvalidSignature error
  for:
  - what
- id: ozrevert
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on that error
  for:
  - what
- id: team
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 13
  has: '@author CTRL Protocol'
  says: the verified source names CTRL Protocol as its author
  for:
  - project
- id: owner
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: owner()(address)
  is: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  says: the owner at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  is: 110
  says: the owner is an account that has sent 110 transactions
  for:
  - notes
- id: paused
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: keeper
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: authorizedKeepers(address)(bool)
  args:
  - '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  is: 'true'
  says: 0xd675…3471 is an authorized keeper
  for:
  - what
- id: keepernonce
  nonce: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  is: 191
  says: the keeper is an account that has sent 191 transactions
  for:
  - what
- id: ownersessions
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: nonces(address)(uint256)
  args:
  - '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  is: '3'
  says: the owner has opened three sessions here
  for:
  - what
- id: s1
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: getSession(bytes32)(address,address,uint256,uint256,uint256,uint256,bool)
  args:
  - '0xf7f8be6f12a17b635e69c496e1024b80828c21b028dc4b360a6f15c8c64681aa'
  is:
  - '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  - '0xb9705a2952595a67bc320e28b72e2239dd1c91a2'
  - '40000000000000000'
  - '80000000000000000'
  - '0'
  - '1773113916'
  - 'true'
  says: 'the owner''s first session: key 0xb970…91a2, nothing spent'
  for:
  - what
- id: s2
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: getSession(bytes32)(address,address,uint256,uint256,uint256,uint256,bool)
  args:
  - '0x1585bd4187f011c4979c973e0893ee80ede292d3e9a1d250bdf2a2a5fe144e4d'
  is:
  - '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  - '0xc2d6f559fd7891bb3da57fde72c47ce1009b53cc'
  - '40000000000000000'
  - '80000000000000000'
  - '0'
  - '1773114888'
  - 'true'
  says: 'the owner''s second session: key 0xc2d6…53cc, nothing spent'
  for:
  - what
- id: s3
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: getSession(bytes32)(address,address,uint256,uint256,uint256,uint256,bool)
  args:
  - '0xa0eef37a620c18df18b2254a5fb37a9f2942f39b9da5133dd59e40960e86dcfa'
  is:
  - '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  - '0xbea74f6ba407ab36769a4d0ac1558c1f2ecf76d3'
  - '40000000000000000'
  - '80000000000000000'
  - '0'
  - '1773153534'
  - 'true'
  says: 'the owner''s third session: key 0xbea7…76d3, nothing spent'
  for:
  - what
- id: tx1
  tx: '0xe405e8b6dd4264804cf7c31f115b2173f4d9df53669263d030e5d7c00b27ecee'
  to: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  ok: true
  says: the owner opens the first session
  for:
  - what
- id: tx2
  tx: '0x389ab6d844f541267db037cd25088a74d5aec80bc4a8fdf1db0c5ff5bc1348c5'
  to: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  ok: true
  says: the owner opens the second session
  for:
  - what
- id: tx3
  tx: '0x898f221385448d79e7efc9859b10623bbd4f5d0abe82bccd1405f871eafc5c8a'
  to: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  ok: true
  says: the owner opens the third session
  for:
  - what
- id: k1n
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: nonces(address)(uint256)
  args:
  - '0xb9705a2952595a67bc320e28b72e2239dd1c91a2'
  is: '0'
  says: the first session's key never signed a swap that ran
  for:
  - what
- id: k2n
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: nonces(address)(uint256)
  args:
  - '0xc2d6f559fd7891bb3da57fde72c47ce1009b53cc'
  is: '0'
  says: the second session's key never signed a swap that ran
  for:
  - what
- id: k3n
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: nonces(address)(uint256)
  args:
  - '0xbea74f6ba407ab36769a4d0ac1558c1f2ecf76d3'
  is: '0'
  says: the third session's key never signed a swap that ran
  for:
  - what
- id: exp1
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xf7f8be6f12a17b635e69c496e1024b80828c21b028dc4b360a6f15c8c64681aa'
  - '0xadfd0ebc71afcd38070a9fb5cecf9a932cbcc46f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '1'
  - '0'
  - '0'
  - '0'
  - 0x
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24627715
  reverts_with: Session expired
  says: the first session is expired at block 24,627,715
  for:
  - what
- id: exp2
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0x1585bd4187f011c4979c973e0893ee80ede292d3e9a1d250bdf2a2a5fe144e4d'
  - '0xadfd0ebc71afcd38070a9fb5cecf9a932cbcc46f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '1'
  - '0'
  - '0'
  - '0'
  - 0x
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24627715
  reverts_with: Session expired
  says: the second session is expired at block 24,627,715
  for:
  - what
- id: exp3
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xa0eef37a620c18df18b2254a5fb37a9f2942f39b9da5133dd59e40960e86dcfa'
  - '0xadfd0ebc71afcd38070a9fb5cecf9a932cbcc46f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '1'
  - '0'
  - '0'
  - '0'
  - 0x
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24627715
  reverts_with: Session expired
  says: the third session is expired at block 24,627,715
  for:
  - what
- id: live3
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xa0eef37a620c18df18b2254a5fb37a9f2942f39b9da5133dd59e40960e86dcfa'
  - '0xadfd0ebc71afcd38070a9fb5cecf9a932cbcc46f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '1'
  - '0'
  - '0'
  - '0'
  - 0x
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24627714
  reverts_with: '0xfce698f70000000000000000000000000000000000000000000000000000000000000000'
  says: at block 24,627,714 the third session passes the expiry check and fails only on the empty signature
  for:
  - what
- id: k3code
  code: '0xbea74f6ba407ab36769a4d0ac1558c1f2ecf76d3'
  is: empty
  says: the third session's key has no code at the block
  for:
  - notes
- id: later1
  code: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  is: empty
  at: 24408916
  says: 0x501b…d678 did not exist when this contract was deployed
  for:
  - notes
- id: later2
  code: '0xd8ab0942cfdb8cb557ea2157bd1784bdb6fbedab'
  is: empty
  at: 24408916
  says: 0xd8ab…edab did not exist when this contract was deployed
  for:
  - notes
- id: later3
  code: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  is: empty
  at: 24408916
  says: 0xe5e0…da33 did not exist when this contract was deployed
  for:
  - notes
- id: later1o
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: owner()(address)
  is: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  says: the same owner owns 0x501b…d678
  for:
  - notes
- id: later2o
  call: '0xd8ab0942cfdb8cb557ea2157bd1784bdb6fbedab'
  fn: owner()(address)
  is: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  says: the same owner owns 0xd8ab…edab
  for:
  - notes
- id: later3o
  call: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  fn: owner()(address)
  is: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  says: the same owner owns 0xe5e0…da33
  for:
  - notes
- id: later3t
  call: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  fn: SWAP_TYPEHASH()(bytes32)
  is: '0x07aaba5cadcf32706b1e566ff5c7cf8f8995bd29bf9535b5d2aef433ee139f1a'
  says: 0xe5e0…da33 takes the same signed swap format
  for:
  - notes
- id: typehash
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: SWAP_TYPEHASH()(bytes32)
  is: '0x07aaba5cadcf32706b1e566ff5c7cf8f8995bd29bf9535b5d2aef433ee139f1a'
  says: this contract's signed swap format
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0e5f5539, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CTRL Protocol PolicyExecutor: keeper-only swaps need an ECDSA signature from the session key
    the user stored; a zero recovery reverts ECDSAInvalidSignature; no ERC-1271; no function changes a session''s
    key, so the user opens a new session with another key (no direct call for the same act: PQ-17, not PQ-19). Live:
    not paused, keeper authorized, createSession open. The three sessions ever opened are the owner''s, unused and
    expired by block 24,627,715. whose left empty. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No
    corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: PolicyExecutor.sol:337-338 requires the stored session key via ECDSA; brief checks confirm expired sessions and open replacement, with no duplicate or alternative swap authorization."
  claims: "503ebaa71acddf30f877873f4a664e8527d0117de9d3b7443873094bd84870da"
related: []
---

## What happens

It swaps a user's tokens when an authorized keeper brings a swap signed by the session key the user stored. If that key's account takes real code, the swap fails; an EIP-7702 delegation keeps working. The owner's three sessions expired by block 24,627,715 unused; anyone can open new ones.

## Evidence

- [_validateAndPrepare](https://etherscan.io/address/0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0#code) requires ECDSA to recover the session's stored key; both swap functions need an authorized keeper.
- [createSession](https://etherscan.io/address/0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0#code) lets any caller store a session with a key of its choice; revokeSession lets that user end it.

## Reviewer notes

### Mechanism

executeSwap and executeSwapToETH (PolicyExecutor.sol 371-479) run only for an authorized keeper while the contract is not paused. _validateAndPrepare (304-365) requires an active, unexpired session, recovers the EIP-712 swap digest with OpenZeppelin ECDSA 5.5 (337) and requires the session's stored sessionKey (338); it then checks the router and spend limits and pulls the tokens from the session's user (363). Under EIP-8151 ecrecover returns zero for a key whose account has real code; the library turns that into a revert with ECDSAInvalidSignature (ECDSA.sol 190-192, 277), so that session's swaps fail. No function changes a session's key: createSession (259-291), open to any caller, stores a new session with a key of the caller's choice, and revokeSession (293-299) lets the session's user end one. At the block the owner 0x1208…ab50 (110 transactions) has not paused it and keeper 0xd675…3471 (191 transactions) is authorized. The owner opened three sessions (its count here is 3) at blocks 24,409,456, 24,409,537 and 24,412,711, with keys 0xb970…91a2, 0xc2d6…53cc and 0xbea7…76d3 and router 0xadfd…c46f; no swap ran under any of them (key nonces 0, nothing spent), and all three are expired at block 24,627,715 (the third one passes its expiry check at block 24,627,714).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a session key with code: _validateAndPrepare (304-365) only recovers with ECDSA and compares.
- Ruled out: path closed for good: the contract is not paused, its keeper is authorized and createSession is open to any caller, so new sessions can be signed today.
- Ruled out: a direct path: both swap functions are keeper-only and always check the session key's signature; the user's own account is never recovered, so a user with real code still opens and revokes sessions directly.
- Ruled out: a signature checked again later: the swap signature is checked in the same call that uses it, so no other party relies on it beforehand.
- Ruled out: breaks by itself: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: later deployments: the same owner owns 0x501b…d678, 0xd8ab…edab and 0xe5e0…da33, none of which existed at this contract's deployment block 24,408,916; 0xe5e0…da33 uses the same signed swap format. Their state is not claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
