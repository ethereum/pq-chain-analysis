---
id: contract-dea2ed23-7702-own-key-only
format: 2
title: Account's signed calls stop if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account installs this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdea2ed23c9548c7b3e3c9df38b040599657727ee'
  code: verified
  code_url: https://etherscan.io/address/0x438f67c2aa7ff150352295dcb190c19fb6672ad5#code
  copies: 346
  family: '0x4438d1261794d566fbb21191c7311e6a1f62995cdd886031dacc5a0bdf05292a'
value:
  usd: 14095
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the account's funds out first, before giving this account real code.
evidence_level: source
checks:
- id: deleg
  code: '0xdea2ed23c9548c7b3e3c9df38b040599657727ee'
  is: delegation
  target: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  says: the account is an EOA delegated by EIP-7702 to AuthorizedExecutor
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec
  source: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  file: contracts/EIP7702/AuthorizedExecutor.sol
  lines:
  - 32
  - 39
  has: verifyAuthorizedCallSignature(call, signature);
  says: execute checks the signature before making the call
  for:
  - what
- id: rec
  source: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  file: contracts/EIP7702/AuthorizedCallVerifier.sol
  line: 48
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: selfcmp
  source: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  file: contracts/EIP7702/AuthorizedCallVerifier.sol
  line: 51
  has: if (recoveredAddress != address(this)) revert InvalidSigner();
  says: only the account's own key is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  nonce: '0xdea2ed23c9548c7b3e3c9df38b040599657727ee'
  is: 811
  says: the account has sent 811 transactions
  for:
  - evidence-2
  - whose
- id: nonceold
  nonce: '0xdea2ed23c9548c7b3e3c9df38b040599657727ee'
  is: 808
  at: 26000000
  says: the account was still sending transactions after block 26,000,000
  for:
  - evidence-2
- id: cn
  call: '0xdea2ed23c9548c7b3e3c9df38b040599657727ee'
  fn: contractNonce()(uint256)
  is: '2'
  says: two signed calls have run in all
  for:
  - what
- id: cnold
  call: '0xdea2ed23c9548c7b3e3c9df38b040599657727ee'
  fn: contractNonce()(uint256)
  is: '2'
  at: 25000000
  says: no signed call has run since block 25,000,000
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdea2ed23c9548c7b3e3c9df38b040599657727ee'
  is: '6808316808436352505'
  says: the account holds about 6.8 ETH
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dea2ed23, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to verified AuthorizedExecutor logic (0x438f67c2): the signed
    call runs only when the recovered signer is the account itself (AuthorizedCallVerifier.sol 48-51), with no ERC-1271
    or second-key path. If the account installed that logic as real code, its signatures would stop counting and,
    with only fallback and receive besides, what it holds (6.8 ETH and 1,501 USDT) would be locked; the delegation
    keeps working: a migration notice (PQ-20), re-rated from the old LOW to INFORMATIONAL, impact funds-locked.
    The signed path is dormant: contractNonce is 2 at block 25,000,000 and at the block, while the key still sends
    transactions. The refuter agreed. The model check found a wrong line range in the notes (109-112 in a 65-line
    file); the reader corrected it to 48-51.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Account delegates to AuthorizedExecutor (deleg); execute's only signer check is ecrecover == address(this) (AuthorizedCallVerifier.sol:48-51), no ERC-1271 or other key; balance and nonces match"
  claims: "31129baafc894bd4936455e69098e81696608db87f1fdd5d17c1219c829a4450"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 346, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "3c516055da9b9f4be214202dbd3857a61947bf1cad79c3a381b6dfdeba28f0de"
related: []
---

## What happens

This account delegates to logic that runs a signed call only when the recovered signer is the account itself. If the account takes this logic as real code, its signatures stop counting and what it holds is locked. The signed call has not run since block 25,000,000.

## Evidence

- [verifyAuthorizedCallSignature](https://etherscan.io/address/0x438f67c2aa7ff150352295dcb190c19fb6672ad5#code) recovers the signer and reverts unless it is the account itself.
- [The account](https://etherscan.io/address/0xdea2ed23c9548c7b3e3c9df38b040599657727ee) is an active key with an EIP-7702 delegation and holds about 6.8 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to AuthorizedExecutor (0x438f67c2). execute requires call.nonce to equal contractNonce, then verifyAuthorizedCallSignature builds an EIP-712 digest, recovers the signer with ecrecover and reverts with InvalidSigner unless it equals address(this), then calls call.to with call.value and call.data. There is no other signer and no ERC-1271 path. The account still sends its own transactions with its key (nonce 808 at block 26,000,000, 811 at the block). contractNonce is 2 at blocks 25,000,000 and 26,438,999, so the signed path has not run in that span.

### Checks

- Header facts: this address alone, at block 26,438,999; 346 accounts delegate to this code at block 26,590,000.
- Ruled out: an ERC-1271 or other key: the only comparison after the recovery is with address(this) (AuthorizedCallVerifier.sol, lines 48-51).
- Ruled out: a fixed gas amount: the contract calls ecrecover as a Solidity builtin, which forwards all gas; the family's replay 0xfe7a4c26 succeeds under EIP-8151.
- Ruled out: other copies of this code (335 addresses) are rows of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 335 -> 346, every account on the delegate at block 26,590,000 (#3670).
