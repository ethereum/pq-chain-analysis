---
id: leftoverexchanger-e9f1420b-fixed-signer
format: 2
title: One fixed owner key stops signing for this contract once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner is fixed in the code and cannot
  be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  name: LeftoverExchanger
  label: 'deployed by 1inch: Deployer 5'
  code: verified
  code_url: https://etherscan.io/address/0xe9f1420bf4ff6a1db45baf974c84d81bea781b58#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner account takes real code, stop using signatures made for this contract; for a new owner,
  deploy a new contract.
evidence_level: source
checks:
- id: is-valid-line
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/LeftoverExchanger.sol
  line: 74
  has: if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;
  says: isValidSignature returns the ERC-1271 value only when the recovered signer is _OWNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-call
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: '@1inch/solidity-utils/contracts/libraries/ECDSA.sol'
  line: 125
  has: pop(staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20))
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - what
- id: owner-immutable
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/LeftoverExchanger.sol
  line: 19
  has: address private immutable _OWNER;
  says: the owner is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-set
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/LeftoverExchanger.sol
  line: 26
  has: _OWNER = owner;
  says: only the constructor sets the owner
  for:
  - action
  - justification
  - what
- id: owner-in-code
  bytecode: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  has: 7f0000000000000000000000002d2d58933e62ed68794d3c337a4d3bc24809ceb2
  says: the owner 0x2d2d5893... is a constant in the runtime code
  for:
  - what
- id: owner-sig
  call: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x191797623bb330dd6ebcb72b4e578aac994e04d1f9f191ed0e5e9b7e71d5fbbd'
  - '0x37674f7dd35926aa5388bf3e007fc615eededfbdb51f1895c1b317bff52561ee59ac944a0b86107e007bd4d67962cec2aed09f8531dd16550bb8f94e4071a0971c'
  is: '0x1626ba7e'
  says: 'the owner''s real signature (from its transaction 0x059b3682..., over that transaction''s signing hash)
    is accepted: the recovery is reachable'
  for:
  - evidence-1
  - what
- id: other-sig
  call: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x37674f7dd35926aa5388bf3e007fc615eededfbdb51f1895c1b317bff52561ee59ac944a0b86107e007bd4d67962cec2aed09f8531dd16550bb8f94e4071a0971c'
  is: '0x00000000'
  says: the same signature over another hash recovers another address and is refused
  for:
  - evidence-1
  - what
- id: owner-tx
  tx: '0x059b3682a44367a6de529bf94b3fbb96f149bb35161f5a2a824a7293944f4f94'
  to: '0xdc5ba1f2686e75182c96bcaed9b9eaeee8da0abb'
  ok: true
  says: the owner's transaction whose signature the call reuses
  for:
  - what
- id: only-owner
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/LeftoverExchanger.sol
  line: 30
  has: if(msg.sender != _OWNER) revert OnlyOwner();
  says: the owner functions check the caller, not a signature
  for:
  - what
  - whose
- id: transfer-owner
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/BalanceManager.sol
  line: 159
  has: function transfer(IERC20 token, address to, uint256 amount) external onlyOwner {
  says: only the owner moves tokens out
  for:
  - whose
- id: rescue-owner
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/BalanceManager.sol
  line: 202
  has: function rescueEther() external onlyOwner {
  says: only the owner takes ETH out, by direct call
  for:
  - what
  - whose
- id: rescue-other
  call: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  fn: rescueEther()
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x5fc483c5'
  says: rescueEther from a non-owner reverts with OnlyOwner
  for:
  - whose
- id: owner-plain
  code: '0x2d2d58933e62ed68794d3c337a4d3bc24809ceb2'
  is: empty
  says: the owner has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0x2d2d58933e62ed68794d3c337a4d3bc24809ceb2'
  min: 4469
  says: the owner has sent 4,469 transactions
  for:
  - action
- id: no-proxy
  storage: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - action
  - justification
  - what
- id: no-upgrade-call
  selector: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  is: 0
  says: the contract holds no WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e9f1420b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified LeftoverExchanger-style contract: isValidSignature accepts only signatures recovering
    to the owner 0x2d2d5893... fixed in code (no code, 4,469 txs); a read-only call with the owner''s real signature
    returns 0x1626ba7e, so the path works. No upgrade path: moved from signer-upgrade-only to fixed-signer, PQ-17,
    re-rated MEDIUM to INFORMATIONAL; the owner keeps its direct calls. Refuter agreed; no correction by the reader.
    Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified LeftoverExchanger-style contract: isValidSignature accepts only signatures recovering to the owner 0x2d2d5893... fixed in code (no code, 4,469 txs); a read-only call with the owner's rea..."
  claims: "c720695fee0148fa1b29b50330ff13d1b74865ff56f3735edc812fbfe67d033c"
related: []
---

## What happens

It accepts a signature as its own (ERC-1271) only when ECDSA recovers its owner, fixed in its code. If the owner account takes real code, those signatures stop counting; an EIP-7702 delegation still works, and its direct calls still work. The owner cannot be replaced. It holds no ETH or WETH now.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe9f1420bf4ff6a1db45baf974c84d81bea781b58#code) returns the ERC-1271 value only when the recovered signer equals the immutable owner.

## Reviewer notes

### Mechanism

isValidSignature (LeftoverExchanger.sol line 74) calls ECDSA.recover(hash, signature) from the 1inch library, which splits a 65- or 64-byte signature and calls the ecrecover precompile with all gas (ECDSA.sol line 125), and returns 0x1626ba7e only when the result equals _OWNER. _OWNER is an immutable set in the constructor (lines 19, 26) to 0x2d2d5893..., inlined as a constant in the runtime code. The same _OWNER gates every function that moves funds through msg.sender (onlyOwner, line 30): transfer, batchTransfer, approve, arbitraryCalls, unwrapTo, rescueEther. The recovery is reachable: a read-only call with the owner's own signature over the signing hash of its transaction 0x059b3682... (hash 0x19179762..., r, s, v 28) returns 0x1626ba7e, and the same signature over another hash returns 0. The contract is not a proxy and has no upgrade function, so only a new deployment changes the owner. The owner is an EOA with no code at the block and 4,469 sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unreachable recovery (as in a sibling contract whose branch read an unset memory word): a read-only call with the owner's real transaction signature returns the magic value 0x1626ba7e at the block.
- Ruled out: an ERC-1271 or code-size path for an owner with code: the recovered address is compared straight with _OWNER (line 74); there is no call to the owner.
- Ruled out: an upgrade: the EIP-1967 implementation slot is empty, upgradeTo and upgradeToAndCall are absent, and the verified source has no delegatecall; the DELEGATECALL byte the scaffold saw is not from the source.
- Ruled out: the old root issue signer-upgrade-only: no upgrade path exists, so the key is fixed in code (fixed-signer).
- Ruled out: a break by itself: the recovery call forwards all gas (gas() in ECDSA.sol line 125); the only fixed gas amount (5,000) is the WETH unwrap's ETH transfer, not a recovery.
- Ruled out: a fault usable today: rescueEther from a non-owner reverts with OnlyOwner (0x5fc483c5).

### Questions

- Does anything still use this contract's ERC-1271 signatures (orders filled with it as maker) or call it in the 90 days to the block? The study's table records no calls, it holds no ETH or WETH, and its owner sends its recent transactions to other contracts; answering needs its logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
