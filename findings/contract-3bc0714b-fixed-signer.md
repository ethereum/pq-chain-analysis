---
id: contract-3bc0714b-fixed-signer
format: 2
title: BXHBridge deposits stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the lock and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bc0714b334d21ad089127e700051f5b98a176a5#code
  copies: 2
  family: 2f5e5cff5565b7a3b702c292bf4f6a0a
  upgradeable: 'no'
  admin: '0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code while deposits are wanted, or deploy a new bridge with another
  signer.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  has: 7f0000000000000000000000006132485fc632217019d3fec697f96f5ca54bd86073ffffffffffffffffffffffffffffffffffffffff1660018286868660405160008152602001604052604051610bb494939291906121e6565b6020604051602081039080840390855afa158015610bd6573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614
  says: the code calls the ecrecover precompile (address 1) with all gas and compares the result with the signer
    address pushed as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  fn: cSigner()(address)
  is: '0x6132485fC632217019d3FEC697F96f5CA54bD860'
  says: the signer is 0x6132…d860
  for:
  - action
  - justification
  - what
- id: lock-rev
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  fn: lock(address,uint256,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '1'
  - '0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a'
  - '1'
  - '1'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  from: '0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a'
  reverts_with: 'BXHBridge: Invalid signer'
  says: lock with a signature that does not recover the signer reverts, even from the owner
  for:
  - evidence-1
  - what
  - whose
- id: pull
  bytecode: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  has: 5b610d4f8933308961162f565b
  says: after the checks, lock pulls tokens from the caller (CALLER) to the bridge (ADDRESS)
  for:
  - what
  - whose
- id: signer-code
  code: '0x6132485fc632217019d3fec697f96f5ca54bd860'
  is: empty
  says: the signer account has no code
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x6132485fc632217019d3fec697f96f5ca54bd860'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: owner
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  fn: owner()(address)
  is: '0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a'
  says: the owner
  for:
  - what
- id: gov0
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  fn: getGovernor(uint256)(address)
  args:
  - '0'
  is: '0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a'
  says: the first governor is the owner
  for:
  - what
- id: govlen
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  fn: getGovernorLength()(uint256)
  is: '1'
  says: there is one governor
  for:
  - what
- id: owner-exit
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  data: '0x4c19af35000000000000000000000000be7cc12cbda6fa3948c619ccfd95ce52c3655d3a0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a'
  is: 0x
  says: withdrawEmergencyNative succeeds for the owner with no signature
  for:
  - justification
  - what
- id: owner-only
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  data: '0x4c19af35000000000000000000000000be7cc12cbda6fa3948c619ccfd95ce52c3655d3a0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: withdrawEmergencyNative is owner-only
  for:
  - justification
  - what
- id: pay-gov
  call: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  fn: pay(address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a'
  - '0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: caller is not the governor
  says: pay, which takes no signature, is governor-only
  for:
  - what
- id: no1271
  selector: '0x3bc0714b334d21ad089127e700051f5b98a176a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - notes
- id: owner-nonce
  nonce: '0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a'
  is: 18
  says: the owner is an account that has sent 18 transactions
  for:
  - notes
- id: "who-sends"
  call: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  fn: "lock(address,uint256,address,uint256,uint256,uint8,bytes32,bytes32)()"
  args: ["0x0000000000000000000000000000000000000000", "1", "0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a", "1", "1", "27", "0x1111111111111111111111111111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222222222222222222222222222"]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "BXHBridge: Invalid signer"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-3bc0714b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BXHBridge: lock accepts deposits only with a signature recovered (one ecrecover, all
    gas, result slot cleared first) to a signer fixed in the code 0x6132...d860 (no code, nonce 0); not paused;
    the owner, sole governor, withdraws without a signature. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration
    notice). Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified BXHBridge: lock accepts deposits only with a signature recovered (one ecrecover, all gas, result slot cleared first) to a signer fixed in the code 0x6132...d860 (no code, nonce 0); not p..."
  claims: "098a1b56f26f8ccbb146ac98704d36b875da7835dce3249d96883cfbc8c08bcc"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer constant tied by cSigner(), codeless, never sent; a failed lock only stops new deposits; locked tokens leave by the owner or governor with no signature (checked); no Questions"
  claims: "9562af0b0e730328eedfb25f31be7b17886528cf414a9640b759b6822ddf0ba1"
related: []
---

## What happens

BXHBridge takes a user's tokens in lock only with an ECDSA signature from one signer address fixed in its code. If that account takes real code, every lock reverts. Users cannot make it vouch. The owner, also the only governor, still moves held funds without a signature.

## Evidence

- The [runtime code](https://etherscan.io/address/0x3bc0714b334d21ad089127e700051f5b98a176a5#code) holds the signer as a constant and compares it with the ecrecover result; a wrong signature reverts lock.
- The [signer](https://etherscan.io/address/0x6132485fc632217019d3fec697f96f5ca54bd860) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. lock(token, amount, address, uint256, uint256, v, r, s) hashes LOCK_CALL_HASH_TYPE, the caller and five arguments, wraps it as an Ethereum signed message, and calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0xbc4). The result is compared with 0x6132485fc632217019d3fec697f96f5ca54bd860, pushed as a constant (PUSH32 at 0xb5b) and returned by cSigner(); a mismatch reverts with 'BXHBridge: Invalid signer'. Then msg.value must equal an argument, the caller's balance is checked, and the tokens are pulled from the caller to the bridge (transferFrom helper at 0x162f) and a Lock event is emitted. pay(token, to, amount) is governor-only and capped per token by maxPays, which the owner sets; withdrawEmergency and withdrawEmergencyNative are owner-only. None of these take a signature. The contract has no DELEGATECALL and no setter for the signer, so the key is fixed for this deployment. Amended text: users need the key's signature and lose the lock when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS then STATICCALL), so no fixed-gas-recovery issue applies to this path.
- Ruled out: a deposit path without a signature: the only function that pulls user tokens is lock; the other non-view functions are owner or governor functions.
- Ruled out: the key being unset or already a contract: cSigner() returns a nonzero address with no code at the block.
- Ruled out: an owner that cannot act: owner() is an account with 18 sent transactions, and a zero-amount withdrawEmergencyNative from it succeeds in a call at the block.
- Ruled out: copies: the dossier lists no copy addresses to compare.
- Use: no call reached it from block 24,000,000 to the block (execution traces), so lock is dormant though nothing shuts it.
- Tokens already locked never depended on this key: they leave only by the owner's or governor's direct calls, as before.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
