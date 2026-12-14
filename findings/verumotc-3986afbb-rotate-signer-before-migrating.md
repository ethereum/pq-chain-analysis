---
id: verumotc-3986afbb-rotate-signer-before-migrating
format: 2
title: VerumOTC must replace its attestor key before that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works today; once the attestor's account takes real code, no trade can be opened until the owner
  installs a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  name: VerumOTC
  code: bytecode
  code_url: https://etherscan.io/address/0x3986afbb04d56014be159b66b666c9240798aaa5#code
  copies: 1
  admin: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the attestor key with proposeConfig, then applyConfig after the 24-hour timelock, before moving
  that account to real code.
evidence_level: bytecode
checks:
- id: attestor
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: attestor()(address)
  is: '0xeD0ECdcd25996Aa2EABED7DfFDd084Aa2a9ddB48'
  says: attestor() returns this address at the block
  for:
  - evidence-1
  - justification
  - what
- id: slot3
  storage: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  slot: 3
  is: '0x000000000000000000000000ed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
  says: the attestor sits in storage slot 3, where a config change can replace it
  for:
  - evidence-1
  - what
- id: attestorcode
  code: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
  is: empty
  says: the attestor account has no code at the block, so it is a key that can later take real code
  for:
  - justification
  - what
- id: attestornonce
  nonce: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
  min: 1
  says: the attestor key has sent transactions, so it is a live key
  for:
  - notes
- id: owner
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: owner()(address)
  is: '0xeD0ECdcd25996Aa2EABED7DfFDd084Aa2a9ddB48'
  says: the owner is the same account that holds the attestor key
  for:
  - action
  - what
- id: name
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: NAME()(string)
  is: VerumOTC
  says: the contract's own name
  for:
  - name
- id: cmp
  bytecode: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  has: 6003546001600160a01b03918216911614159050
  says: the code reads slot 3, masks it to an address and compares it with the recovered address
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ec
  bytecode: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  has: 60405194855216868401526040830152606082015282805260015afa15
  says: the recovery is a STATICCALL to the ecrecover precompile that forwards all gas
  for:
  - evidence-2
  - what
- id: rev
  bytecode: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  has: 635f46c07b60e11b
  says: a failed or mismatched recovery reverts with the code's own error 0x5f46c07b
  for:
  - evidence-2
  - what
- id: applystore
  bytecode: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  has: 600380546001600160a01b03191691909416908117909355
  says: applyConfig overwrites the address in slot 3 with the pending attestor
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tradewrite
  bytecode: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  has: '828652600760205260408620'
  says: after the attestations the trade-creating call computes a key in storage mapping 7 and writes the trade
    record there
  for:
  - what
- id: getstate
  bytecode: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  has: 6007602052602060ff600b60405f20015416
  says: getState reads the trade's status byte from mapping 7, the mapping the trade-creating call writes
  for:
  - what
- id: paused
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: timelock
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: CONFIG_TIMELOCK()(uint256)
  is: 86400
  says: a config change waits 86,400 seconds before it can be applied
  for:
  - action
  - evidence-3
- id: pending
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: pendingConfig()(uint16,address,address,uint64,bool)
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - false
  says: no new attestor is waiting to be applied at the block
  for:
  - notes
- id: proposeok
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: proposeConfig(uint16,address,address)()
  args:
  - 3
  - '0x897672Cb00Fbf7aB2E8d3Dc959C342d0885Add12'
  - '0x1111111111111111111111111111111111111111'
  from: '0xeD0ECdcd25996Aa2EABED7DfFDd084Aa2a9ddB48'
  is: []
  says: the owner can queue a new attestor with proposeConfig
  for:
  - action
  - evidence-3
  - justification
  - what
- id: proposestranger
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: proposeConfig(uint16,address,address)()
  args:
  - 3
  - '0x897672Cb00Fbf7aB2E8d3Dc959C342d0885Add12'
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x30cd7471'
  says: 'another account cannot queue one: proposeConfig is owner-only'
  for:
  - evidence-3
- id: applystranger
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: applyConfig()()
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x30cd7471'
  says: applyConfig is owner-only too
  for:
  - evidence-3
- id: applypending
  call: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  fn: applyConfig()()
  from: '0xeD0ECdcd25996Aa2EABED7DfFDd084Aa2a9ddB48'
  reverts_with: '0xe610d4bb'
  says: applyConfig does nothing until a config has been queued and its wait has passed
  for:
  - notes
- id: tx
  tx: '0x5a0f35f35ca5af5442b16f41ae8f1d0ea2bbf91f1fde0ec0ea2f963ab98a7dca'
  to: '0x3986afbb04d56014be159b66b666c9240798aaa5'
  ok: true
  says: the owner's call to the contract in the 90 days before the block succeeded
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3986afbb04d56014be159b66b666c9240798aaa5'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3986afbb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VerumOTC''s trade-writing calls require a stored attestor (0xeD0E..., a live EOA with no code) and
    the helper compares the recovery with storage slot 3; the attestor is replaced only through proposeConfig and
    applyConfig, a 24-hour timelock, and the guardian only pauses, so the old note''s setGuardian is wrong. INFORMATIONAL,
    PQ-17: nothing fails unless that account takes real code, and the team can replace it first. Candidate: the
    code is unverified and the exact recovery site could not be pinned from bytecode alone, which the notes say.
    settle, refund and expire never ask the attestor, so the impact is liveness. Refuter agreed, replaying the config
    change on a fork.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The trade-writing path requires a stored attestor and compares the recovery with storage slot 3; the attestor is replaced only through proposeConfig and applyConfig under a 24-hour timelock, and the guardian only pauses. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code and says the exact recovery site could not be pinned."
  claims: "296ac53fdfe1094e03d501fa12b3803dcbae3595d6d5fc86ff4497f2f94ab0a2"
related: []
---

## What happens

VerumOTC records a trade only when its attestor signs an attestation for each party. It recovers each signer with ECDSA and reverts unless it is the stored attestor. Once the attestor has real code, no trade can be recorded until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- [attestor()](https://etherscan.io/address/0x3986afbb04d56014be159b66b666c9240798aaa5#code) returns 0xeD0ECdcd25996Aa2EABED7DfFDd084Aa2a9ddB48, the key in slot 3 that every attestation must recover to.
- [The code](https://etherscan.io/address/0x3986afbb04d56014be159b66b666c9240798aaa5#code) recovers the signer with ecrecover and reverts with error 0x5f46c07b when the result is not the attestor.
- [proposeConfig](https://etherscan.io/address/0x3986afbb04d56014be159b66b666c9240798aaa5#code) is owner-only, and applyConfig installs the new attestor after an 86,400-second wait.

## Reviewer notes

### Mechanism

One recovery exists: the ECDSA helper at 0x5db3 STATICCALLs precompile 0x01 with all gas (0x5eb5-0x5eb8). The helper at 0x5a88 takes a wallet, a deadline and a signature: it requires block.timestamp <= deadline (0x5a9b), builds the EIP-712 wallet-attestation digest over keccak256(abi.encode(WALLET_ATTESTATION_TYPEHASH 0xd04e94ac..., wallet, deadline)) with this contract's domain separator (0x4f05), recovers, and reverts with 0x5f46c07b unless the recovered address equals the address in slot 3 (0x5b34-0x5b45). Five call sites: four in the trade-creating function at 0x26a7 (0x2954, 0x2972, 0x2990, 0x29ae, one per participant) and one in the function at 0x741 (0xc14). attestor() returns slot 3 (0x1f09). applyConfig (0x4045) is owner-only and writes slot 3 from the pending config (0x4118-0x412f); proposeConfig (0x2440, owner-only) stores fee, treasury, attestor and block.timestamp+86400 in slots 5 and 6. Owner, guardian and attestor are one EOA, 0xeD0ECdcd..., with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor whose account has code: the helper's only external call is the STATICCALL to 0x01, so it never asks an account with code.
- Ruled out: a fixed or capped gas amount on the way to ecrecover: the call forwards all gas (ec).
- Ruled out: the key being unset or dead: slot 3 holds an account with no code that has sent 24 transactions (attestor, slot3, attestorcode, attestornonce).
- Ruled out: the path being closed: the contract is not paused (paused) and the owner still calls it, 4 calls in the 90 days before the block (tx).
- Ruled out: another route to replace the key: transferOwnership changes only the owner; the only write to slot 3 is applyConfig's (applystore), reached only with a pending config (applypending).
- Ruled out: a signature another party already relied on and this contract re-checks later: each attestation is supplied in the same call that uses it, so this is a notice, not that rated shape.
- Ruled out: a second signed path: the contract hands signatures to the delegate library at 0x723d78b7... (its helper 0x47597a23 asks an account with code through ERC-1271, selector 0x1626ba7e); only the attestor check lacks that.
- Ruled out: the address holding value: it holds no ETH at the block (ethbal), and settle, refund and expire do not call the attestor helper.
- Ruled out: verified source: there is none, so every claim rests on the runtime bytecode read at the block and the calls above; the card stays a candidate.
- Ruled out: a fault usable today: the only account that can sign an attestation or install a new one is the owner's own key (attestor, owner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
