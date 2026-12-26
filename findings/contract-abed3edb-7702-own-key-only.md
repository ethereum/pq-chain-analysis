---
id: contract-abed3edb-7702-own-key-only
format: 2
title: Stealth account's signed sweeps stop if it takes its sweeper logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabed3edb8eca9d3eea3059c4c3914f0c79e17899'
  code: verified
  code_url: https://etherscan.io/address/0xcc29c7723116155ccf20c7c0b8924f4747331903#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep this account's EIP-7702 delegation, or move it to logic that accepts another key, before giving it
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xabed3edb8eca9d3eea3059c4c3914f0c79e17899'
  is: delegation
  target: '0xcc29c7723116155ccf20c7c0b8924f4747331903'
  says: the account's code is an EIP-7702 delegation to the verified StealthSweeperV2 logic
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xabed3edb8eca9d3eea3059c4c3914f0c79e17899'
  is: 1
  says: the account is an EOA with nonce 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xabed3edb8eca9d3eea3059c4c3914f0c79e17899'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
  - what
- id: name
  source: '0xcc29c7723116155ccf20c7c0b8924f4747331903'
  file: SweeperV2.sol
  line: 44
  has: contract StealthSweeperV2 {
  says: the verified logic is StealthSweeperV2
  for:
  - what
- id: ownsig
  source: '0xcc29c7723116155ccf20c7c0b8924f4747331903'
  file: SweeperV2.sol
  line: 102
  has: require(_recoverSigner(hashSweepIntent(intent), sig) == address(this), "signer is not this account");
  says: executeSweep requires the recovered signer to be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xcc29c7723116155ccf20c7c0b8924f4747331903'
  file: SweeperV2.sol
  line: 149
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: len
  source: '0xcc29c7723116155ccf20c7c0b8924f4747331903'
  file: SweeperV2.sol
  line: 136
  has: require(sig.length == 65, "bad sig length");
  says: only a 65-byte signature is accepted
  for:
  - evidence-1
- id: guards
  source: '0xcc29c7723116155ccf20c7c0b8924f4747331903'
  file: SweeperV2.sol
  lines:
  - 97
  - 99
  has: require(block.timestamp <= intent.deadline, "intent expired");
  says: executeSweep's guards before the signature are the signed deadline and the fee cap
  for:
  - what
- id: feecap
  source: '0xcc29c7723116155ccf20c7c0b8924f4747331903'
  file: SweeperV2.sol
  line: 58
  has: uint256 public constant MAX_FEE_BPS = 1000;
  says: the fee cap is a constant in the code
  for:
  - what
- id: tx
  tx: '0xaa7395bab46b340f832f8c47babae881ebb2a09dbeaa1e5bce107462e1b1c53a'
  to: '0xabed3edb8eca9d3eea3059c4c3914f0c79e17899'
  ok: true
  says: a relayer's executeSweep call to the account succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abed3edb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegated to StealthSweeperV2, whose executeSweep accepts only a 65-byte ECDSA signature
    recovering to the account itself, no ERC-1271. INFORMATIONAL PQ-20; live (only the signed deadline and a fixed
    fee cap guard it). The account holds no ETH. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSweep requires ecrecover == address(this) (SweeperV2.sol:102,149), no ERC-1271; only signed deadline and constant fee cap guard it (98-99), so live"
  claims: "c25cd2e8ec30d2d60b95917e014a4695d6268aa6ab0e61a8abcd5b07584dbd1e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "642b5c3baa29bfc91e60e8d2884674ab578e132a603ddbec27be2cbf7069016a"
related: []
---

## What happens

This account delegates by EIP-7702 to StealthSweeperV2, whose executeSweep runs only on an intent signed by the account's own key. The delegation keeps working; as real code, its signatures would stop counting. The path is live, guarded only by a signed deadline and fixed fee cap. It holds no ETH.

## Evidence

- [executeSweep](https://etherscan.io/address/0xcc29c7723116155ccf20c7c0b8924f4747331903#code) requires a 65-byte ECDSA signature that recovers to the account itself; it asks no ERC-1271.
- The [account](https://etherscan.io/address/0xabed3edb8eca9d3eea3059c4c3914f0c79e17899) delegates to this logic and holds no ETH.
- A relayer ran a sweep signed by the account in [this transaction](https://etherscan.io/tx/0xaa7395bab46b340f832f8c47babae881ebb2a09dbeaa1e5bce107462e1b1c53a).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to StealthSweeperV2 0xcc29...1903. executeSweep (lines 97-132) checks the intent's deadline (line 98) and a fee cap fixed as a constant (lines 58, 99), then requires _recoverSigner of the EIP-712 digest to equal address(this) (line 102). The domain binds verifyingContract to address(this) (line 73). _recoverSigner (lines 135-152) takes only a 65-byte signature and calls ecrecover with all gas (line 149). No stored flag, window or cap guards the path, and nothing in the logic can set one, so it is live. As a delegation the account's key still recovers under EIP-8151. If the account took this logic as real code, ecrecover would return nothing for it and executeSweep would always revert. A relayer delivered such a signed intent in tx 0xaa7395ba (block 25,963,820, action 0, fee 30 bps).

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: _recoverSigner (lines 135-152) has no ERC-1271 call and accepts only 65 bytes.
- Ruled out: unused-implementation: this address is an EOA in use (nonce 1) with a delegation, not the logic; the logic 0xcc29...1903 and the other accounts running it are their own rows.
- Ruled out: breaks-by-itself: ecrecover is called with all gas (line 149); the dossier lists no replay for this family.
- Ruled out: holdings: the card claims only the account's ETH balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
