---
id: intentsimpleaccount-388b635c-signed-shortcut-lost
format: 2
title: Account's signed operations stop if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x388b635c58ee82a6748a2033f4520e6976064ce3'
  name: IntentSimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xb65fba9825b8c5a974b7af6f6209592faeb849ec#code
  proxy_of: '0xb65fba9825b8c5a974b7af6f6209592faeb849ec'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1e13289c8d59947b5959e74415f68ef56805ffec'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Plan to call the account directly from the owner before moving the owner's account to real code; signed
  operations stop then.
evidence_level: source
checks:
- id: recover
  source: '0xb65fba9825b8c5a974b7af6f6209592faeb849ec'
  file: Source.sol
  line: 2841
  has: if (owner != ethHash.recover(signature65)) {
  says: an operation is valid only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xb65fba9825b8c5a974b7af6f6209592faeb849ec'
  file: Source.sol
  line: 2703
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: the account's call functions accept the entry point or the owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: execute
  source: '0xb65fba9825b8c5a974b7af6f6209592faeb849ec'
  file: Source.sol
  lines:
  - 2671
  - 2672
  has: _requireFromEntryPointOrOwner();
  says: execute runs a call for the entry point or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x388b635c58ee82a6748a2033f4520e6976064ce3'
  fn: owner()(address)
  is: '0x1e13289c8d59947b5959e74415f68ef56805ffec'
  says: the account's owner at the block
  for:
  - action
  - what
  - whose
- id: owner-eoa
  code: '0x1e13289c8d59947b5959e74415f68ef56805ffec'
  is: empty
  says: the owner is an account without code
  for:
  - what
  - whose
- id: ep
  call: '0x388b635c58ee82a6748a2033f4520e6976064ce3'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts the ERC-4337 entry point v0.6
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x388b635c58ee82a6748a2033f4520e6976064ce3'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x388b635c58ee82a6748a2033f4520e6976064ce3'
  is: '0'
  says: the account has no deposit at the entry point
  for:
  - what
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x388b635c58ee82a6748a2033f4520e6976064ce3'
  - '0'
  is: '0'
  says: no operation of this account has run on nonce key 0
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-388b635c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: IntentSimpleAccount proxy whose ERC-4337 operations count only when ECDSA recovers its stored owner,
    an account without code. Moved from signer-upgrade-only (was LOW) to signed-shortcut-lost, INFORMATIONAL PQ-19:
    the owner can still call execute, executeBatch, execValueBatch, xCall and the upgrade directly. Never used (entry-point
    nonce 0, no ETH or deposit). The refuter agreed.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (Source.sol:2841) accepts only ECDSA recovery of the owner, a code-less account, while execute/executeBatch/xCall (2671-2672, 2703) still take the owner as direct caller"
  claims: "c03509f63aea6b7c925358bbbd7f2313b84c605fcf20f2d0ce09a897cec75ba5"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "d1befd63149424dbf499d5ce2e9732b2384ef13ea1a5494bf0a1a6782621f9fc"
related: []
---

## What happens

This account runs ERC-4337 operations signed with ECDSA by its one owner; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xb65fba9825b8c5a974b7af6f6209592faeb849ec#code) accepts an operation only if ECDSA recovers the stored owner.
- [execute, executeBatch, xCall](https://etherscan.io/address/0xb65fba9825b8c5a974b7af6f6209592faeb849ec#code) also accept a call sent by the owner itself, with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to IntentSimpleAccount. validateUserOp (called only by the entry point 0x5ff1...2789) runs _validateSignature, which hashes the operation, recovers the first 65 bytes of userOp.signature with ECDSA and returns SIG_VALIDATION_FAILED unless the result equals the stored owner (line 2841). There is no ERC-1271 or code-size branch. Under EIP-8151 an owner whose account has real code recovers to nothing, so every operation fails validation; a 7702 delegation still recovers. execute, executeBatch, execValueBatch and xCall all pass _requireFromEntryPointOrOwner (line 2703), which accepts msg.sender == owner, so the owner keeps every act by a direct call. Upgrades (_authorizeUpgrade, lines 2747-2749) and withdrawDepositTo use _onlyOwner, which also accepts the owner as caller. The owner is written only in _initialize (line 2697), so only an upgrade replaces it. At the block the owner is an account with no code, the account holds no ETH and no entry-point deposit, and the entry point's nonce for key 0 is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old placement as a key only an upgrade can replace: the owner can do every act by a direct call (line 2703), so it loses only the signed path.
- Ruled out: an ERC-1271 or code-size path for an owner with code: _validateSignature has none (lines 2830-2845).
- Ruled out: a gas amount fixed in the code: the recovery uses the Solidity ecrecover builtin, which forwards all gas; no real operation of this account was found to replay (entry-point nonce for key 0 is 0).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
