---
id: contract-442ddc89-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x442ddc891b431a19c28585bc5bc27daccda34228'
  code: verified
  code_url: https://etherscan.io/address/0x5731889c08a2bb36fa8ae15f90a71bec8320eb78#code
  copies: 3
  family: '0xeaa04171a63fb041040f5f0e713fd8fec1eaadf513e78f73e45a50eb7741315b'
value:
  usd: 55
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the USDC out, before giving this account real code.
evidence_level: source
checks:
- id: deleg
  code: '0x442ddc891b431a19c28585bc5bc27daccda34228'
  is: delegation
  target: '0x5731889c08a2bb36fa8ae15f90a71bec8320eb78'
  says: the account's code is an EIP-7702 delegation to the BatchCallAndSponsor logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x5731889c08a2bb36fa8ae15f90a71bec8320eb78'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 82
  - 83
  has: require(recovered == address(this), InvalidSignature());
  says: the signed batch runs only when the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5731889c08a2bb36fa8ae15f90a71bec8320eb78'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
- id: direct
  source: '0x5731889c08a2bb36fa8ae15f90a71bec8320eb78'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 94
  - 96
  has: require(msg.sender == address(this), InvalidAuthority());
  says: the unsigned batch runs only when the account calls itself
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x442ddc891b431a19c28585bc5bc27daccda34228'
  is: '55001600'
  says: the account holds 55.0016 USDC
  for:
  - action
  - evidence-2
  - what
  - whose
- id: bnonce
  call: '0x442ddc891b431a19c28585bc5bc27daccda34228'
  fn: nonce()(uint256)
  is: '4'
  says: 'the account''s batch nonce is 4: four batches have run through the logic'
  for:
  - evidence-2
- id: batchtx
  tx: '0xd36aaa92bb316c5b10e85d228da8107f9685af5b0aad4eae56bdfc8addd158ce'
  to: '0x442ddc891b431a19c28585bc5bc27daccda34228'
  ok: true
  says: a batch transaction to the account succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-442ddc89, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to BatchCallAndSponsor: a signed batch runs only when the recovered
    signer is the account itself, otherwise the account must call; no ERC-1271, no second key. As a delegation it
    keeps working; if it took this logic as real code, its 55 USDC would stay. A migration notice: INFORMATIONAL
    PQ-20 (was LOW). The 3 other accounts on this code are not covered. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires recovered == address(this) (src/BatchCallAndSponsor.sol:82-83), no ERC-1271 or stored key; node: 7702 delegation to that logic, 55.0016 USDC, nonce 4, tx ok"
  claims: "490b840db56b25e15f2a68ec58774087b45b897bd819312842421ef1f2ecd004"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "fa05d7abb388ab4b79683a205a59cf2dee12e5a4cb937960fe3313a746678079"
related: []
---

## What happens

This account delegates to batch logic that runs calls when they carry the account's own ECDSA signature, or when the account calls itself. The delegation keeps working. If the account took this logic as real code, its signatures stop counting and the USDC it holds is locked.

## Evidence

- [execute](https://etherscan.io/address/0x5731889c08a2bb36fa8ae15f90a71bec8320eb78#code) recovers the signer with ECDSA and requires it to be the account itself.
- The [account](https://etherscan.io/address/0x442ddc891b431a19c28585bc5bc27daccda34228) is delegated to that logic, holds 55 USDC and has run 4 batches.
- A [batch](https://etherscan.io/tx/0xd36aaa92bb316c5b10e85d228da8107f9685af5b0aad4eae56bdfc8addd158ce) sent to the account succeeded.

## Reviewer notes

### Mechanism

The address is an account whose code is an EIP-7702 delegation to BatchCallAndSponsor. execute(calls, signature) hashes the stored batch nonce, the calls and the chain id, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover builtin, all gas forwarded) and requires it to equal address(this), then runs the calls and increments the nonce. execute(calls) runs the calls only when msg.sender is the account itself. Under EIP-8151 the delegation still recovers, so nothing changes while the account keeps it. If the account installed this logic as real code, the recovery would return nothing for it and the signed path would fail; the direct path needs the account to be the caller, which an account with real code and no validation logic cannot arrange by sending a transaction. Its USDC would then have no way out.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 path or a stored second key: the logic has none; the only comparison is recovered == address(this) (line 83).
- Ruled out: a break with nobody migrating: the recovery is OpenZeppelin's ecrecover builtin with no fixed gas, and an EIP-7702 delegation still recovers under EIP-8151.
- Ruled out: the direct path as an exit after migration: execute(calls) requires msg.sender == address(this) (line 95), which needs the account itself to call.
- Ruled out: the three other addresses running this code were not read; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
