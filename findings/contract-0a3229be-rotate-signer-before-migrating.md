---
id: contract-0a3229be-rotate-signer-before-migrating
format: 2
title: A gas paymaster needs a vouching signer once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and the owner can set another signer first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a3229be630585c91e10a3c3e8708be7192e663c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdad2628b48c4a2a862d216926b374c08581571d5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setVerifyingSigner before the signer's account takes real code.
evidence_level: executed
checks:
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: accept
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000608a84fcc050e46dcda055c9c1f2450b00c587dec8901bfa714409ac8588afa4be0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000249f0000000000000000000000000000000000000000000000000000000000000c350000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000950a3229be630585c91e10a3c3e8708be7192e663c0000000000000000000000000000000000000000000000000000ffffffffffff00000000000000000000000000000000000000000000000000000000000000001cba4412c1859f10b6fac1b93ef96c041fa0701472ed5204be088917bdf9712c451906433a9e16c5754985a99db447adb7d18ca1a62e37248e6fe6ec0986dad01b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  override:
    '0x0a3229be630585c91e10a3c3e8708be7192e663c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000013f8a8c7324ae4b44ab35b0fc99eecb86f091051'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: with the test key's address stored as the signer, a valid signature by that key returns accepted validation
    data
  for:
  - evidence-1
  - what
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: reject
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000608a84fcc050e46dcda055c9c1f2450b00c587dec8901bfa714409ac8588afa4be0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000249f0000000000000000000000000000000000000000000000000000000000000c350000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000950a3229be630585c91e10a3c3e8708be7192e663c0000000000000000000000000000000000000000000000000000ffffffffffff00000000000000000000000000000000000000000000000000000000000000001cba4412c1859f10b6fac1b93ef96c041fa0701472ed5204be088917bdf9712c451906433a9e16c5754985a99db447adb7d18ca1a62e37248e6fe6ec0986dad01b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  override:
    '0x0a3229be630585c91e10a3c3e8708be7192e663c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000000000000000000000000000000000000000000de'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature with another address stored as the signer returns the failure bit
  for:
  - evidence-1
  - what
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: gate
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000608a84fcc050e46dcda055c9c1f2450b00c587dec8901bfa714409ac8588afa4be0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000249f0000000000000000000000000000000000000000000000000000000000000c350000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000950a3229be630585c91e10a3c3e8708be7192e663c0000000000000000000000000000000000000000000000000000ffffffffffff00000000000000000000000000000000000000000000000000000000000000001cba4412c1859f10b6fac1b93ef96c041fa0701472ed5204be088917bdf9712c451906433a9e16c5754985a99db447adb7d18ca1a62e37248e6fe6ec0986dad01b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Sender not EntryPoint
  says: validation of an operation runs only when the EntryPoint is the caller
  for:
  - what
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: badsig
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000608a84fcc050e46dcda055c9c1f2450b00c587dec8901bfa714409ac8588afa4be0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000249f0000000000000000000000000000000000000000000000000000000000000c350000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000950a3229be630585c91e10a3c3e8708be7192e663c0000000000000000000000000000000000000000000000000000ffffffffffff00000000000000000000000000000000000000000000000000000000000000001b2222222222222222222222222222222222222222222222222222222222222222333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  reverts_with: 'ECDSA: invalid signature'
  says: a structurally invalid 65-byte signature reverts the validation in the recovery
  for:
  - what
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: setrotate
  data: '0x119118560000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdad2628b48c4a2a862d216926b374c08581571d5'
  is: ''
  says: the owner may set a new signer
  for:
  - action
  - justification
  - what
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: setgate
  data: '0x119118560000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot set the signer
  for:
  - action
  - evidence-2
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: owner
  fn: owner()(address)
  is: '0xdad2628B48C4a2a862d216926B374C08581571d5'
  says: the owner that may set the signer
  for:
  - evidence-2
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: signer
  fn: verifyingSigner()(address)
  is: '0xE0D2CD0A2c7036697EA45Aa41D7ece0436694813'
  says: the signer the validation compares against
  for:
  - evidence-2
  - justification
- id: signercode
  code: '0xe0d2cd0a2c7036697ea45aa41d7ece0436694813'
  is: empty
  says: the signer holds no code today
  for:
  - evidence-2
  - justification
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: ep
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the paymaster serves this EntryPoint
  for:
  - what
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: deposit
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster's deposit in the EntryPoint at the block
  for:
  - evidence-3
  - justification
- call: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  id: notpaused
  fn: paused()(bool)
  is: false
  says: the pause flag is clear at the block
  for:
  - evidence-3
- id: recovercall
  bytecode: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the recovery precompile is called with all remaining gas, not a fixed amount
  for:
  - evidence-1
- id: signerslot
  bytecode: '0x0a3229be630585c91e10a3c3e8708be7192e663c'
  has: '0x6003546001600160a01b03908116911614'
  says: the code loads the stored signer (storage slot 3) and compares it with the recovered address
  for:
  - evidence-1
- id: ep-open
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 92
  has: function handleOps(
  says: the entry point takes bundles from any caller, so the signer holder can vouch and bundle its own operation
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a3229be, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the no-vouch reason fails — the signer is the operator-side key the owner set (slot
    3, the word the validation compares), so the party that loses is the party that holds the key; per the lead''s
    2026-12-20 ruling on sorting batch D (#3673) a holder bundling its own operation counts as the holder sending
    where the entry point''s handleOps lets the holder''s wallet call it, and the version in use is v0.6 at 0x5FF1…,
    whose handleOps only the reentry guard constrains and which validates every  (the card was edited after this
    answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A verifying gas paymaster on entry point v0.6, unverified code established by executed probes at
    the block (a real test-key signature returns accepted validation data with the test key stored, another address
    trips the failure bit, a malformed signature reverts): it sponsors an operation only when the signature recovers
    to the owner-set signer in slot 3, and the owner can set a new signer by direct call. PQ-17, INFORMATIONAL migration
    notice. The census''s not-covered (no-vouch) reading corrected to covered on the refuter''s objections: the
    signer is the operator-side key and the deposit at stake is the operator''s own, so the holder can bundle its
    own operation with its wallet vouching first (the entry point''s handleOps takes any caller, cited from verified
    source); the card carries no unfixed reason and waits for the lead''s sweep to move it to fixed/. Dormant at
    the block: it holds no entry-point deposit, and the owner (which has never sent) can re-fund it. The census''s
    slot-3 claim was confirmed by state override on the getter and the accept/reject pair.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The executed accept and reject probes, the owner-gated signer rotation and the entry point's open handleOps settle the corrected covered card; its empty deposit is stated."
  claims: "f7b87a8ee1d6973c1143c53b5c63fe039487e8f67b19ad6f521f307c7ab30d05"
related: []
---

## What happens

The paymaster sponsors an operation only when a signature recovers to its stored signer. When the signer account takes real code, the recovery fails and sponsorship stops until the owner rotates the key. The operator can join a bundle with its own operation, its wallet vouching first.

## Evidence

- The validation recovers the signature and accepts only when it matches the stored signer ([code](https://etherscan.io/address/0x0a3229be630585c91e10a3c3e8708be7192e663c#code)).
- Only the owner may set the signer, and the signer is a plain key account today ([code](https://etherscan.io/address/0x0a3229be630585c91e10a3c3e8708be7192e663c#code)).
- The paymaster holds no deposit in the EntryPoint at the block and sponsors nothing until funded ([code](https://etherscan.io/address/0x0a3229be630585c91e10a3c3e8708be7192e663c#code)).

## Reviewer notes

### Mechanism

validatePaymasterUserOp runs only when the EntryPoint is the caller and the pause flag (the top byte of the owner's storage slot) is clear. It reads the operation's paymaster data as the paymaster's address, two 32-byte words for the validity window, and a 64- or 65-byte signature. It hashes the operation's sender, nonce, the hashes of its init and call data, its gas fields, the chain id, the paymaster's address and the validity window, wraps that hash with the EIP-191 signed-message prefix, and gives it to the recovery precompile with all remaining gas. When the recovered address equals the value in storage slot 3, it returns validation data with a zero authorizer (accepted); otherwise it returns the failure bit. Storage slot 3 is the value the verifyingSigner getter returns and the owner-gated setVerifyingSigner writes; storage slot 0 holds the owner with the pause flag in its top byte. At the block the owner is 0xdad2628b48c4a2a862d216926b374c08581571d5 and the signer 0xe0d2cd0a2c7036697ea45aa41d7ece0436694813, a plain key account; the EntryPoint deposit is zero and the pause flag is clear. A structurally invalid 65-byte signature reverts the validation with the recovery library's invalid-signature error, so once the signer's account holds real code under the change, the recovery returns nothing and the validation reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No second path for a signer that has code: a well-formed signature recovering another address returns the failure bit directly, without any call to the stored address.
- Ruled out: The recovery precompile is called with all remaining gas, not a fixed amount, so no fixed-gas finding sits beside this one.
- Ruled out: Not a re-checked signature: the check and its use (the gas payment) happen in the same EntryPoint transaction; nothing is delivered earlier against it.
- Ruled out: The path is not closed: the EntryPoint deposit is zero at the block, and deposit can raise it; the owner-gated signer setter still works.
- Ruled out: The address runs this code alone (no proxies or copies point at it), and its recovery path is the one tested.
- Ruled out: The amended text covers the card per the 2026-12-20 ruling on the sorting batch: the signer is the operator-side key and the deposit at stake is the operator own, so the holder can bundle its own operation with its wallet vouching first; the card carries no unfixed reason.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
