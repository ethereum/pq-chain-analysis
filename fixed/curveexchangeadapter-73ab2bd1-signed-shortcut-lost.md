---
id: curveexchangeadapter-73ab2bd1-signed-shortcut-lost
format: 2
title: Curve Ren adapter users whose accounts take real code lose the signed relay
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed path, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  name: CurveExchangeAdapter
  code: verified
  code_url: https://etherscan.io/address/0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 10121
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users that relayed calls stop once their account takes real code; calling the adapter directly keeps
  working.
evidence_level: source
checks:
- id: relay-fn
  source: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  file: browser/CurveAdapterBiconomyBasic.sol
  line: 62
  has: function executeMetaTransaction(address userAddress,
  says: the adapter has a relayed-call entry point that names the user
  for:
  - what
- id: relay-verify
  source: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  file: browser/CurveAdapterBiconomyBasic.sol
  line: 66
  has: require(verify(userAddress, message, length, nonces[userAddress]
  says: the relayed call runs only if the signature verifies for the named user
  for:
  - evidence-1
  - justification
- id: recover
  source: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  file: browser/CurveAdapterBiconomyBasic.sol
  line: 88
  has: return (owner == ecrecover(hash, sigV, sigR, sigS));
  says: the signer is recovered with ECDSA and must equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  file: browser/CurveAdapterBiconomyBasic.sol
  line: 68
  has: address(this).call(abi.encodePacked(functionSignature, userAddress))
  says: the adapter calls its own function with the user appended
  for:
  - what
- id: msgsender
  source: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  file: browser/CurveAdapterBiconomyBasic.sol
  lines:
  - 115
  - 126
  has: sender = msg.sender;
  says: outside a relayed call the user is the caller
  for:
  - action
  - evidence-2
  - what
- id: direct
  source: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  file: browser/CurveAdapterBiconomyBasic.sol
  line: 432
  has: require(WBTC.transferFrom(msgSender(), address(this), _amount));
  says: swapThenBurn acts for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-73ab2bd1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve Ren adapter: executeMetaTransaction verifies a relayed ECDSA signature (verify, line 88), no
    ERC-1271; direct calls keep working; whose and project unestablished. INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover==user (CurveAdapterBiconomyBasic.sol:66,88), no 1271; direct swapThenBurn via msgSender (432) remains; all checks ok."
  claims: "83b522dc98feb1b9b0e3e2e6946982f8658f91e10c36f6cc40019727eaf0756f"
related: []
---

## What happens

The adapter lets a user swap or exit renBTC and WBTC positions through a relayed ECDSA-signed call or by calling it directly. A user whose account takes real code can no longer relay; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047#code) recovers the signer with ECDSA and requires it to equal the named user; the code never asks the user's account.
- [swapThenBurn](https://etherscan.io/address/0x73ab2bd10ad10f7174a1ad5afae3ce3d991c5047#code) acts for the caller when called directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 62-74) requires verify(userAddress, ...) (line 66), which recovers the signer with ecrecover and compares it to userAddress (line 88), then calls the adapter's own function with userAddress appended (line 68). msgSender (lines 115-126) reads that appended address when the adapter calls itself, and msg.sender otherwise, so every user function such as swapThenBurn (line 431) also works by a direct call. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its relayed calls are refused; a delegated account still recovers and the direct call is unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: neither selector is in the code, and verify has no such branch.
- Ruled out: another signed function: the only ecrecover in the source is in verify (line 88).
- Ruled out: a fixed gas amount on the recovery: the recovery is the plain ecrecover expression, not a staticcall with a gas figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
