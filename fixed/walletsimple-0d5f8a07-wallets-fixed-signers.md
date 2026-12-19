---
id: walletsimple-0d5f8a07-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks its ETH if all three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated signer still approves by calling directly; funds lock only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe#code
  copies: 3
  family: b82d09f42a25ff45a041c374e1182b89
  upgradeable: 'no'
value:
  usd: 5107
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts
  take real code.
evidence_level: source
checks:
- id: fixed-signers
  source: '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  file: WalletSimple.sol
  line: 135
  has: signers = allowedSigners;
  says: the signers are set once in the constructor
  for:
  - action
  - justification
  - what
- id: onlysigner
  source: '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  file: WalletSimple.sol
  lines:
  - 156
  - 161
  has: if (!isSigner(msg.sender)) {
  says: sendMultiSig requires the caller to be a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  file: WalletSimple.sol
  line: 336
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  file: WalletSimple.sol
  lines:
  - 295
  - 298
  has: if (otherSigner == msg.sender) {
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
- id: signers
  call: '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x53f7b277ad149ca04f9ff3cc9c7560baff29ef7c'
  says: the first of three fixed signers
  for:
  - action
  - what
  - whose
- id: s0
  code: '0x53f7b277ad149ca04f9ff3cc9c7560baff29ef7c'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: s1
  code: '0xdee96872ac8662bb07d7dd549c0c1ee34aa2dd44'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: s2
  code: '0x89f8c40b6bd047404cc693fd795ed7002602be89'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: no-1271
  bytecode: '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe'
  is: '2819829040000000000'
  says: the wallet holds 2.82 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB8b, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Sweep: filed first as PQ-19, now PQ-17, INFORMATIONAL: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 (''nothing is locked'') excludes (the PR #36
    verifier''s reading, applied by the reader to the whole family). Mechanism and lock point unchanged; the refuter
    had agreed with them.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet holds 2.82 ETH and pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe#code) requires msg.sender to be a signer and recovers a second signer with ecrecover.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (lines 192-241) carry the onlySigner modifier (lines 156-161), so msg.sender must already be one of the three fixed signers (line 115, set once in the constructor, line 130-136). verifyMultiSig (lines 267-301) then recovers a second signer with ecrecover via recoverAddressFromSignature (line 336) and requires it to be a different signer (line 295-298). Under EIP-8151 a signer whose account takes real code can no longer be recovered as the second signature, but it can still call sendMultiSig itself as msg.sender (the onlySigner check reads the caller, not a recovered address) with another unmigrated signer's signature as the second. Only once all three signers' accounts take real code does no pair remain that can produce both a valid caller and a valid second signature, and the wallet locks. An EIP-7702 delegation keeps recovering normally.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: Same act by direct call alone: a transaction still needs the second signer's ECDSA signature; msg.sender cannot also be the recovered signer (line 295-298).
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: A replaceable signer set: signers are assigned only in the constructor (line 135) and no function changes them.
- Ruled out: The other 2 addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
