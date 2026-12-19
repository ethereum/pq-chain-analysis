---
id: carouter-c00a3f4a-own-signature-only-exit
format: 2
title: CARouter users must act before moving their account to real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks once a user moves to real code: what sweepSelf cannot move (all but ETH and ERC-20 tokens)
  stays in the vault.'
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc00a3f4a8452cf9aefa3f4c60813d2482ef10116'
  name: CARouter
  code: verified
  code_url: https://etherscan.io/address/0x38acd1a1c135275b5cb24b58834657846db23ab5#code
  proxy_of: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdf81edd09d8f1bf6be73cdea65d3e8f68397120e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell users to move anything but ETH and ERC-20 tokens out of their vault by a signed batch before moving
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  file: src/CARouter.sol
  line: 165
  has: return ECDSA.recover(digest, signature);
  says: the batch's signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: vault
  source: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  file: src/CARouter.sol
  lines:
  - 112
  - 113
  has: address vault = getOrDeployVault(signer);
  says: the recovered signer selects its own vault
  for:
  - evidence-1
  - what
  - whose
- id: batchexec
  source: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  file: src/CARouter.sol
  line: 135
  has: try UserVault(payable(vault)).execute(op.target, op.data, op.value) {
  says: the batch's operations run from the signer's vault
  for:
  - action
  - evidence-1
  - what
- id: zero
  source: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 137
  - 140
  has: if (signer == address(0)) {
  says: a recovery that returns no address makes ECDSA.recover revert
  for:
  - justification
  - what
- id: onlyowner
  source: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  file: src/UserVault.sol
  lines:
  - 27
  - 31
  has: ) external payable onlyOwner returns (bytes memory) {
  says: a vault runs calls only for its owner, the router
  for:
  - evidence-2
  - what
- id: sweepself
  source: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  file: src/CARouter.sol
  lines:
  - 224
  - 229
  has: UserVault(payable(vault)).sweep(token, to, amount);
  says: a user withdraws ETH or tokens from its own vault by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployed
  nonce: '0xc00a3f4a8452cf9aefa3f4c60813d2482ef10116'
  is: 2
  says: the proxy has created one contract, a user vault
  for:
  - notes
- id: owner
  call: '0xc00a3f4a8452cf9aefa3f4c60813d2482ef10116'
  fn: owner()(address)
  is: '0xdf81edd09d8f1bf6be73cdea65d3e8f68397120e'
  says: the router's owner, who can upgrade it
  for:
  - notes
- id: ownercode
  code: '0xdf81edd09d8f1bf6be73cdea65d3e8f68397120e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: sweep-kinds
  source: '0x38acd1a1c135275b5cb24b58834657846db23ab5'
  file: src/UserVault.sol
  lines:
  - 59
  - 72
  has: IERC20(token).safeTransfer(to, sweepAmount);
  says: the vault's sweep moves only ETH (token zero) or an ERC-20 balance
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c00a3f4a, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/impact: PQ-16 funds-locked contradicts what-3 and the justification (sweepSelf withdraws
    ETH and ERC-20 by a direct call); either PQ-19 for balances, or PQ-16 naming what stays locked (NFTs, ERC-1155,
    positions the vault holds elsewhere: only a signed batch moves them); action: sweepSelf works after migrating
    too; the step to take first is to move out, through a signed batch, whatever sweep cannot move; cold read: the
    card does not let a reader tell what, if anything, is locked (the card was edited after this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CARouter (verified UUPS proxy; implementation 0x38acd1a1, whose own row was removed as code never
    used alone): executeBatch recovers the batch''s signer with ECDSA and runs it from that signer''s own vault;
    no stored key is compared, so the row''s root issue fails. Moved from signer-upgrade-only (LOW) to own-signature-only-exit,
    INFORMATIONAL, PQ-16: a user who moves to real code loses the signed batch. The refuter agreed with the mechanism
    but showed the card did not say what stays locked, since sweepSelf, a direct call, still moves ETH and ERC-20
    balances; I edited the third sentence, justification, action and second evidence bullet to say that all but
    ETH and ERC-20 tokens leaves only by a signed batch (new source check on the vault''s sweep), and resubmitted.
    Open question kept: who owns the one vault deployed.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBatch runs a vault only for the signer recovered by ECDSA.recover (CARouter.sol:112-135,165); sweepSelf and resetVault reach only sweep, which moves ETH or ERC-20 only"
  claims: "82711e84c0bf28efd16c534f10e54c111411604a159880989d1bdfa98ae7a068"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the user sends its signed batch from its own account, whose code vouches for its signature first; sweepSelf stays open as today.'
related: []
---

## What happens

The router gives each user a vault that runs calls only in a batch the user signs with ECDSA. A user whose account takes real code can no longer sign a batch (an EIP-7702 delegation still can). sweepSelf, a direct call, still moves its ETH and ERC-20 tokens; all else leaves only by a signed batch.

## Evidence

- [executeBatch](https://etherscan.io/address/0x38acd1a1c135275b5cb24b58834657846db23ab5#code) recovers the batch's signer with ECDSA and runs the batch from that signer's vault.
- [UserVault](https://etherscan.io/address/0x38acd1a1c135275b5cb24b58834657846db23ab5#code) runs calls only for the router; its sweep, which sweepSelf calls, moves only ETH or an ERC-20 balance.

## Reviewer notes

### Mechanism

executeBatch (CARouter.sol, lines 108-155) hashes the batch, recovers its signer with ECDSA.recover (line 165), takes that signer's vault (line 113) and runs each operation through UserVault.execute (line 135). ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol, lines 137-140, 26-27), which is what the precompile gives under EIP-8151 for an account with real code. UserVault.execute and sweep are onlyOwner (UserVault.sol, lines 27-31, 56), and the owner is the router, which calls execute only from executeBatch. The router's sweepSelf (lines 224-229) lets the user, by a direct call, withdraw ETH or an ERC-20 balance from its own vault; anything else the vault holds or controls (a deposit it made into another contract) is reached only by a signed batch. The proxy has deployed one vault (its nonce is 2). The owner, an account without code, can replace the router's code by upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old claim): the recovered address is not compared with any stored key; it selects the signer's own vault (CARouter.sol, lines 112-113).
- Ruled out: an ERC-1271 path for users with code: _verifySignature only calls ECDSA.recover (lines 159-166).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs (ECDSA.sol, line 137).
- Ruled out: an unused address: the proxy is initialized (owner set) and has deployed one vault (nonce 2).

### Questions

- Which user owns the one vault the router deployed, and does that vault hold anything (needs the VaultDeployed logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
