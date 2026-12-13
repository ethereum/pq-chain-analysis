---
id: lottesy10eth-0869d496-fixed-gas-recovery
format: 2
title: Lottery draws can never complete once EIP-8151 raises the recovery price
status: confirmed
severity: CRITICAL
justification: Each draw needs a signature check given a fixed 3,000 gas, which fails under EIP-8151, and the code
  cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  name: Lottesy10eth
  code: verified
  code_url: https://etherscan.io/address/0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Close ticket sales with closeIt before EIP-8151 activates; this code cannot be changed.
evidence_level: source
checks:
- id: gas
  source: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  file: Lottesy10eth.sol
  line: 961
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the signature recovery is called with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gas-bytes
  bytecode: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  has: 6001610bb8f1
  says: the runtime code calls precompile 1 with a constant 3,000 gas
  for:
  - justification
  - what
- id: callback
  source: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  file: Lottesy10eth.sol
  lines:
  - 1046
  - 1051
  has: proofVerifyFailed = true;
  says: the draw callback reverts when the oracle's proof does not verify
  for:
  - evidence-1
  - justification
  - what
- id: sale
  source: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  file: Lottesy10eth.sol
  lines:
  - 1036
  - 1044
  has: oraclize_newRandomDSQuery(delay, N, callbackGas)
  says: each ticket payment asks Oraclize for a random number with a proof
  for:
  - what
  - whose
- id: close
  source: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  file: Lottesy10eth.sol
  lines:
  - 1091
  - 1093
  has: isClosed = true;
  says: the owner can close sales
  for:
  - action
- id: open
  call: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  fn: isClosed()(bool)
  args: []
  is: false
  says: sales are open at the block
  for:
  - action
  - what
- id: owner
  storage: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  slot: '0x5'
  is: '0x0000000000000000000000001ee61945aee02b15154ab4a5824ba80ec8ed6f4e'
  says: the owner is 0x1ee61945aee02b15154ab4a5824ba80ec8ed6f4e
  for:
  - action
- id: owner-nonce
  nonce: '0x1ee61945aee02b15154ab4a5824ba80ec8ed6f4e'
  is: 102
  says: the owner is an account that has sent transactions
  for:
  - action
- id: no-proxy
  storage: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender count in March 2021
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oraclize-2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: oracle sender count in August 2021
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: count in January 2022
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-0869d496, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Lottesy 10 ETH lottery: the draw checks Oraclize''s proof with an ecrecover given a fixed 3,000
    gas (verified source), no proxy and no upgrade or setter for that call, so CRITICAL PQ-14 (fixed gas, no update
    path, whatever it holds); the oracle''s known senders have sent nothing since January 2022, which the card says.
    Re-rated from MEDIUM; sales open, holds 0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover calls precompile 1 with constant 3000 gas (Lottesy10eth.sol:961) and __callback throws on a failed proof (1046-1051); no proxy or upgrade path"
  claims: "f0b7caabc62b0e118a95c50547d5017de90c7449b52a8fde53447f12af610613"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: each ticket payment asks Oraclize for a random number with a proof, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "e46078ac7544c85cef2c4ac1b09d47288e150549e64edf88a2858a7cd4547ff0"
related: []
---

## What happens

This lottery sells tickets for ETH and draws only after checking the Oraclize oracle's signed random number. The check gives the recovery a fixed 3,000 gas, so under EIP-8151 every draw fails. Sales are open; the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x0869d49644ce3fd53dcbfa824b3794c0b4ae3774#code) calls the recovery with 3,000 gas; __callback reverts when the proof check fails.

## Reviewer notes

### Mechanism

The fallback function (sales, open while isClosed is false) asks Oraclize for random bytes with a Ledger proof. __callback (lines 1046-1051) requires the sender to be oraclize_cbAddress and reverts when oraclize_randomDS_proofVerify__returnCode is not 0. The proof check runs verifySig, which calls safer_ecrecover; that function calls precompile 1 with a constant 3,000 gas (line 961, bytes 6001610bb8f1 in the runtime code). Under EIP-8151 the recovery costs more than 3,000, the call fails, the signer comparison fails and the callback reverts, so no draw completes. There is no proxy and no upgrade function. The owner (storage slot 5, an account with 102 transactions and no code) can call closeIt to stop sales and emergencyWithdrawal to take the balance; emergencyDrawingReset only sends a new query, which fails the same way. The address held 0 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the EIP-1967 slot is empty and the code has no upgradeTo function.
- Ruled out: a handled failure: the result of the 3,000-gas call feeds the signer comparison, and a failed proof makes __callback revert (lines 1049-1051).
- Ruled out: locked funds: the owner can still withdraw with emergencyWithdrawal, and the address held 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line where each ticket payment asks for a random number (task #2225).
