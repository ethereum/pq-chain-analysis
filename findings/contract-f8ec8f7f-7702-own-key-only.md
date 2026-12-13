---
id: contract-f8ec8f7f-7702-own-key-only
format: 2
title: Batch-executor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf8ec8f7f7d5ece27130227bd7846ef24e86e8091"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: "0xf8ec8f7f7d5ece27130227bd7846ef24e86e8091"
  is: delegation
  target: "0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22"
  says: the account's code is an EIP-7702 delegation to BatchExecutor 0x1805...2c22
  for:
  - what
  - whose
  - justification
  - evidence-2
- id: nonce
  nonce: "0xf8ec8f7f7d5ece27130227bd7846ef24e86e8091"
  is: 140
  says: "the account has sent 140 transactions: an EOA in use"
  for:
  - whose
  - evidence-2
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xf8ec8f7f7d5ece27130227bd7846ef24e86e8091"
  is: "5845885662893078"
  says: the account holds 0.0058 ETH
  for:
  - evidence-2
- id: own
  source: "0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22"
  file: BatchExecuter.sol
  line: 102
  has: if (err == ECDSA.RecoverError.NoError && recovered == address(this)) {
  says: isValidSignature accepts only a signature that recovers to the account's own address
  for:
  - what
  - evidence-1
  - justification
  - action
- id: self
  source: "0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22"
  file: BatchExecuter.sol
  line: 84
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: execute, the only path that moves funds, runs only when the account calls itself
  for:
  - what
  - evidence-1
  - notes
- id: nokey
  source: "0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22"
  file: BatchExecuter.sol
  line: 16
  has: signature-based execution, no relayer path, no owner, no admin, no initializer and no upgrade
  says: the source states there is no signed execution, owner or admin
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26178-5252-76dd-9d41-c404533f382c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchExecuter.sol:102 accepts only recovered == address(this); line 84 lets execute run only for the account itself; the account delegates to it"
  claims: "ed441fa02fd2ab2e380245a617ba4347ad75187370062567d734d96e132fc4ee"
related: []
---

## What happens

It runs the verified BatchExecutor logic through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer accepts only the account's own key; batches need the account's own transaction. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- [BatchExecutor](https://sourcify.dev/server/repo-ui/1/0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22) answers isValidSignature only when the signer recovers to the account itself, and runs execute only when the account calls itself.
- The [account](https://etherscan.io/address/0xf8ec8f7f7d5ece27130227bd7846ef24e86e8091) delegates to it, has sent 140 transactions and holds 0.0058 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 140) whose code is the EIP-7702 indicator to BatchExecutor 0x1805...2c22, verified on Sourcify. execute(Call[]) requires msg.sender == address(this) (line 84) and is the only path that moves funds. isValidSignature tries ECDSA.tryRecover on a 65-byte low-s signature and returns the magic value only when the result is address(this) (line 102). The rest are token-receiver hooks and supportsInterface; there is no owner, admin, module or upgrade (line 16). As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so its holdings lock.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf8ec8f7f7d5ece27130227bd7846ef24e86e8091: not verified
- Sourcify/Blockscout for 0x18057ce3aef55c63cc7fd0500a4c09d1850b2c22: verified, name BatchExecutor
- value at block 26,590,000: 0.01 ETH + 3 priced tokens = $12
- Ruled out: another key or owner, from the verified source.
- Accounts: XATU code diffs from block 26,438,999 to 26,590,000 show this one account delegating to BatchExecutor at the block (the delegate is a post-snapshot row of #465).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
