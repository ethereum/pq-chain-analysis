---
id: contract-d163cc01-fixed-signer
format: 2
title: Signed functions stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the key is fixed in the code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  code: bytecode
  code_url: https://etherscan.io/address/0xd163cc010f8f8c0c63567c43737f562b21945050#code
  copies: 1
  admin: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer key as a plain account or EIP-7702 delegation while its signed functions are needed; redeploy
  to change it.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  has: 7f000000000000000000000000923a9eae85e8c61083bd984285b72edf4113ba306001600160a01b0316816001600160a01b031614
  says: the recovered address is compared with a signer constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  has: 604051602081039080840390855afa
  says: the recovery call forwards all remaining gas
  for:
  - justification
  - what
- id: owner
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  fn: owner()(address)
  is: '0x923A9eaE85E8C61083bD984285B72edf4113ba30'
  says: the owner is the same address as the signer
  for:
  - action
  - what
- id: signer-eoa
  code: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd163cc010f8f8c0c63567c43737f562b21945050'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d163cc01, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: its signature checks compare the recovered address with a signer constant
    in the code (0x923a...ba30, also owner(), plain), recovered with all gas, no setter. Re-rated from MEDIUM to
    INFORMATIONAL PQ-17; holds 0 ETH, no calls in 90 days. Stays a candidate with its question; the refuter agreed
    and read five functions reaching the check (0x37127fed, 0x4e58ef6c, 0x7138f55b, 0x82bd57a0, 0xc465d084), each
    with a per-token nonce, still callable.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code compares the recovered address with the constant 0x923a\u2026ba30, used only once, after its single all-gas STATICCALL; the signer has no code at the block and is owner()."
  claims: "e13ea24417ed0a31000fba2f806c3250b116b419215870517fc1aecd6ba2b423"
related: []
---

## What happens

The contract recovers signatures with ECDSA and accepts them only from one signer address fixed in its code, which is also its owner. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- The [runtime code](https://etherscan.io/address/0xd163cc010f8f8c0c63567c43737f562b21945050#code) compares the recovered address with the constant 0x923a9eae85e8c61083bd984285b72edf4113ba30.

## Reviewer notes

### Mechanism

Unverified code. One STATICCALL in the runtime forwards all remaining gas (GAS before STATICCALL) in the usual ecrecover shape. Right after a recovery, the code pushes a 32-byte immutable holding 0x923a…ba30, masks both to addresses and compares them with EQ. An immutable has no setter, so only a new deployment changes the signer. That address is an account with no code at the block (nonce 76) and is also owner().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the only STATICCALL takes its gas from GAS, so no constant below the new price (PQ-14) applies.
- Ruled out: a stored, replaceable signer: the signer is a PUSH32 immutable, not a storage read.

### Questions

- Who sends the signed call: the owner, whose key signs, or someone else, who couldn't make that key vouch? The code is unverified.
- Which external functions reach the signature check, and can each still run at the block (no calls in the 90 days to the block)? The code is unverified and was not traced by function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: who sends the signed call, and so who loses when it is refused, isn't established (the census on #6011).
