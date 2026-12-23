---
id: depositer-f32cbb9d-rotate-signer-before-migrating
format: 2
title: Payout signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the bouncer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  name: Depositer
  label: 'deployed by dotmoovs: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9821f6f7a268acee08e61e8c49200357cfcdccf8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setBouncer with a new key before the current bouncer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  file: Depositer.sol
  lines:
  - 715
  - 728
  has: ecrecover(
  says: withdraw recovers the signer with ecrecover and requires it to equal the stored bouncer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  file: Depositer.sol
  line: 737
  has: moovContract.safeTransfer(msg.sender, amountToTransfer);
  says: withdraw pays MOOV to the caller after the signature check
  for:
  - what
- id: deposit
  source: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  file: Depositer.sol
  line: 697
  has: moovContract.safeTransferFrom(msg.sender, address(this), _amount);
  says: any user can deposit MOOV into the contract
  for:
  - notes
- id: ownerpull
  source: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  file: Depositer.sol
  line: 756
  has: function withdrawFunds(uint256 _amount) external onlyOwner {
  says: the owner can take MOOV out without a signature
  for:
  - notes
- id: rotate
  source: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  file: Depositer.sol
  lines:
  - 746
  - 750
  has: function setBouncer(address _bouncer) external onlyOwner {
  says: setBouncer lets the owner replace the bouncer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bouncer
  storage: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  slot: '0x1'
  is: '0x0000000000000000000000000000000171591d6d64273c6ad3af1c8b909d372afc7b3663'
  says: slot 1 holds the bouncer 0x71591d6d64273c6ad3af1c8b909d372afc7b3663 packed with the active flag set
  for:
  - action
  - evidence-1
  - what
- id: active
  call: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  fn: active()(bool)
  is: true
  says: payments are switched on at the block
  for:
  - evidence-1
- id: owner
  call: '0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e'
  fn: owner()(address)
  is: '0x9821f6f7a268acee08e61e8c49200357cfcdccf8'
  says: the owner that can replace the bouncer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x9821f6f7a268acee08e61e8c49200357cfcdccf8'
  is: 111
  says: the owner account has sent 111 transactions
  for:
  - evidence-2
- id: owner-code
  code: '0x9821f6f7a268acee08e61e8c49200357cfcdccf8'
  is: empty
  says: the owner account has no code, so it can send the setBouncer transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f32cbb9d, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Payout signer must rotate its key before its account takes real code. Depositer pays MOOV to a user
    only when its stored bouncer key signed the amount with ECDSA. If the bouncer''s account takes real code, withdrawals
    stop until the owner sets a new bouncer; an EIP-7702 delegation keeps working. Have the owner call setBouncer
    with a new key before the current bouncer''s account takes real code. INFORMATIONAL PQ-17 (confirmed), kept
    from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money it
    is).'
related: []
---

## What happens

Depositer pays MOOV to a user only when its stored bouncer key signed the amount with ECDSA. If the bouncer's account takes real code, withdrawals stop until the owner sets a new bouncer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e#code) recovers the signer with ecrecover and compares it with the stored bouncer; payments are switched on.
- [setBouncer](https://etherscan.io/address/0xf32cbb9dd78fb1a1025ad79304238c2e31f2b57e#code) lets the owner, an account that has sent 111 transactions and has no code, replace the key.

## Reviewer notes

### Mechanism

withdraw (Depositer.sol, lines 704-740) hashes the contract address, the caller and the new cumulative total, recovers the signer with ecrecover over the Ethereum signed-message hash and requires it to equal the private variable bouncer (lines 715-728), then pays the difference in MOOV to the caller (737). The signature is checked in the same call that uses it, so nobody holds it for later. setBouncer (746-750) is onlyOwner and replaces bouncer. At the block bouncer is 0x7159...3663 (storage slot 1, packed with active = 1); that key is an account with no code that has never sent a transaction. The owner 0x9821...ccf8 is an account with no code and 111 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a bouncer with code: withdraw has none (lines 704-740); bouncer is compared as an address only.
- Ruled out: a direct path for users without a signature: withdraw is the only function that pays users; the owner's withdrawFunds (756-758) pays only the owner.
- Ruled out: signature checked later on chain (voucher, channel): no, it is checked in the same call that pays.
- Ruled out: dormancy or a closed path: active is true at the block and the owner can toggle it (752-754); the bouncer is set.
- Ruled out: a real withdraw (tx 0x2eae4f20d1fbf1380fd8971b56cb6c08a81ca2c5ec8292db6d3eccae08b3a470, sender gas limit 90,000, used 89,309) reverts in the EIP-8151 replay with no key moving to code: a sender-gas-limits notice may sit beside this one; not cited here.
- Ruled out: copies of this code: none in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
