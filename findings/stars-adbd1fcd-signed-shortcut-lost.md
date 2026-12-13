---
id: stars-adbd1fcd-signed-shortcut-lost
format: 2
title: STARS holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop for a holder who moves to real code; direct transfers and approvals still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  name: Stars
  code: verified
  code_url: https://etherscan.io/address/0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7#code
  copies: 2
  family: a8bd85f1efe0f8afbcbf0747ae23c7a2
  admin: '0x1c3b019f6d5a38d3eeea65cc8ab8eca8d61dcc70'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to send transfers and approvals directly, not through relayed calls, once their accounts take
  real code.
evidence_level: source
checks:
- id: meta-verify
  source: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  file: contracts/matic/BasicMetaTransaction.sol
  lines:
  - 41
  - 51
  has: '"Signer and signature do not match"'
  says: executeMetaTransaction reverts unless verify accepts the user's signature
  for:
  - evidence-1
  - justification
  - what
- id: meta-recover
  source: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  file: contracts/matic/BasicMetaTransaction.sol
  lines:
  - 97
  - 99
  has: address signer = ecrecover(hash, sigV, sigR, sigS);
  says: verify recovers the signer with ecrecover and compares it with the user named
  for:
  - evidence-1
  - justification
  - what
- id: direct-transfer
  source: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  file: contracts/openzeppelinModified/ERC20.sol
  lines:
  - 115
  - 116
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-approve
  source: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  file: contracts/openzeppelinModified/ERC20.sol
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-direct
  source: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  file: contracts/utils/Context.sol
  lines:
  - 24
  - 25
  has: return msg.sender;
  says: on a direct call, _msgSender is the caller
  for:
  - action
  - evidence-2
  - what
- id: paused
  call: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: transfers are not paused at the block
  for:
  - what
- id: own-balance
  call: '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7'
  is: '0'
  says: the token holds none of its own tokens; the tokens are the holders'
  for:
  - whose
- id: admin-eoa
  code: '0x1c3b019f6d5a38d3eeea65cc8ab8eca8d61dcc70'
  is: empty
  says: the admin is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-adbd1fcd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Mogul Stars executeMetaTransaction is ECDSA only, transfer/approve
    direct; not paused, admin live. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction ECDSA vs user, transfer/approve direct; state stated: not paused"
  claims: "fb7d7685a9caacfba05f2de2a59bcd4965ef098ca4bf0971475348ded6b8ee87"
related: []
---

## What happens

The Mogul Stars token runs a relayed call for any holder who signs it with ECDSA, and transfers are not paused. A holder whose account takes real code can no longer sign relayed calls; an EIP-7702 delegation keeps working. Direct transfers and approvals stay open to that holder.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7#code) runs a call only when the address recovered with ecrecover is the user named.
- [transfer and approve](https://etherscan.io/address/0xadbd1fcd8b1644e3d3dd06664ff55d5fcae244d7#code) act for the caller when called directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (BasicMetaTransaction.sol, lines 34-68) requires verify(userAddress, nonce, chainId, functionSignature, r, s, v); verify (lines 82-100) recovers the signer of the eth_sign-prefixed hash with ecrecover and returns owner == signer. The call is then made to the token itself with the user's address appended; Context._msgSender (lines 16-27) reads that address when msg.sender is the token, and returns msg.sender otherwise. transfer (ERC20.sol lines 115-116) and approve (lines 134-135) use _msgSender, so a holder can call them directly. The only guard on transfers is the pause in _beforeTokenTransfer (ERC20Pausable.sol lines 33-36): paused() is false at the block; the admin, an account without code that has sent 526 transactions, can pause and unpause, which closes both paths alike.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a user with code: verify has none (BasicMetaTransaction.sol lines 82-100).
- Ruled out: a proxy or upgrade path: the dossier shows no proxy, and the contract has no upgrade function; the admin changes only mint, pause, whitelist and admin.
- Ruled out: funds held by the token itself: its own STARS balance and its ETH balance are 0 at the block.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and no other party holds a signature that is checked later; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
