---
id: deposit-0b9359be-signed-shortcut-lost
format: 2
title: Relayed USDC deposits stop for depositors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost, and only for a depositor that moves its account to real code; direct
  deposits stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  name: Deposit
  code: verified
  code_url: https://etherscan.io/address/0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x639611f2902c6b9d3e96fd681a333fb6e61e3bd4'
value:
  usd: 501
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell depositors whose accounts take real code to call deposit directly, with a USDC authorization signed
  through ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  file: BasicMetaTransaction.sol
  line: 94
  has: address signer = ecrecover(hash, sigV, sigR, sigS);
  says: the relayed call's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  file: BasicMetaTransaction.sol
  line: 95
  has: require(signer != address(0), "Invalid signature");
  says: an empty recovery reverts the relayed call
  for:
  - justification
  - what
- id: match
  source: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  file: BasicMetaTransaction.sol
  line: 96
  has: return (owner == signer);
  says: the recovered address must be the user named in the call
  for:
  - evidence-1
  - what
- id: relay
  source: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  file: BasicMetaTransaction.sol
  lines:
  - 57
  - 59
  has: address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  file: Deposit.sol
  lines:
  - 50
  - 63
  has: return msg.sender;
  says: outside a relayed call, the depositor is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  file: Deposit.sol
  line: 38
  has: IUSDC(usdc).transferWithAuthorization(_msgSender(), address(this), amount, validAfter, validBefore, nonce_,
    signature);
  says: deposit pulls USDC from the depositor with a USDC transfer authorization
  for:
  - action
  - evidence-2
  - what
- id: credit
  source: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  file: Deposit.sol
  lines:
  - 33
  - 34
  has: userDeposits[_msgSender()] += amount;
  says: each deposit is credited to the depositor
  for:
  - whose
- id: usdc
  call: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the token is USDC
  for:
  - action
  - what
- id: usdc1271
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: SignatureChecker.sol
  lines:
  - 43
  - 46
  has: return isValidERC1271SignatureNow(signer, digest, signature);
  says: USDC's implementation asks a signer that has code through ERC-1271
  for:
  - action
  - justification
  - what
- id: usdcimpl
  storage: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd'
  says: USDC's proxy runs the implementation whose source is cited
  for:
  - action
  - what
- id: balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  is: '501260000'
  says: the contract holds 501.26 USDC
  for:
  - evidence-3
  - whose
- id: total
  call: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  fn: totalDeposits()(uint256)
  is: '501260000'
  says: recorded deposits are 501.26 USDC, all it holds
  for:
  - evidence-3
  - whose
- id: owner
  call: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  fn: owner()(address)
  is: '0x639611f2902c6b9d3e96fd681a333fb6e61e3bd4'
  says: the owner who alone can withdraw
  for:
  - notes
- id: owner-eoa
  code: '0x639611f2902c6b9d3e96fd681a333fb6e61e3bd4'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x639611f2902c6b9d3e96fd681a333fb6e61e3bd4'
  is: 5
  says: the owner has sent five transactions
  for:
  - notes
- id: relaytx
  tx: '0x9e206ace27dc9ae7b09ce8d1b294fcb0e4cfa7f90d81538fa35faf1878d98a65'
  to: '0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac'
  ok: true
  says: a relayed deposit through executeMetaTransaction succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b9359be, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Deposit contract: the relayed deposit accepts only the depositor''s ECDSA signature; the depositor
    can still call deposit directly (USDC transferWithAuthorization asks an account with code through ERC-1271).
    PQ-19, INFORMATIONAL (re-rated from LOW); 501.26 USDC credited to depositors. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ecrecover and requires a match (BasicMetaTransaction.sol:94-96); deposit (Deposit.sol:26-40) works directly via msg.sender, USDC's _requireValidSignature uses ERC-1271 for code"
  claims: "9dd3bb54f274b3a0f3f6cc74e748d32dbcaea3d9ab88e6db664e070635f8176e"
related: []
---

## What happens

This contract takes USDC deposits, sent by the depositor or relayed for it on the depositor's ECDSA signature. A depositor whose account takes real code loses the relayed path; a direct call still works, with USDC checking its signature through ERC-1271. An EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac#code) recovers the signer with ECDSA and runs the call only if it is the user named.
- [deposit](https://etherscan.io/address/0x0b9359bef56cf8d43f7c29a6e7efbe0bba76a4ac#code) also works as a direct call: it pulls USDC from the caller with transferWithAuthorization.
- A [relayed deposit](https://etherscan.io/tx/0x9e206ace27dc9ae7b09ce8d1b294fcb0e4cfa7f90d81538fa35faf1878d98a65) succeeded; the contract holds 501.26 USDC, equal to its recorded deposits.

## Reviewer notes

### Mechanism

executeMetaTransaction (BasicMetaTransaction.sol, lines 35-68) calls verify (lines 82-97): it hashes nonce, contract, chain id and the call data with the eth_sign prefix, recovers the signer with ecrecover, requires a non-zero result and compares it with userAddress. It then calls the contract itself with userAddress appended; Deposit._msgSender (Deposit.sol, lines 50-64) reads that appended address when the caller is the contract, else returns msg.sender. deposit (lines 26-40) credits userDeposits[_msgSender()] and totalDeposits and pulls the amount from _msgSender() with USDC's transferWithAuthorization(bytes signature). USDC's implementation checks that signature with SignatureChecker.isValidSignatureNow, which asks a signer that has code through ERC-1271 and recovers with ECDSA otherwise. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify reverts with 'Invalid signature' for that user; the direct call to deposit is unaffected. withdraw (line 42) is owner-only; the owner is an account with no code and nonce 5 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in verify for a user with code: lines 82-97 have none.
- Ruled out: a fixed gas amount for the recovery: verify uses Solidity's ecrecover, which forwards the available gas.
- Ruled out: a transaction that fails under the change with nobody migrating: the dossier lists no replays for this code; the failed transaction 0x2300d071…de9 ran out of its own 38,599 gas limit today, before any EIP-8151 effect.
- Ruled out: the contract being a proxy or implementation: the tool reads no proxy, and it holds its own USDC and deposit records.
- Ruled out: a lock: users have no withdraw function by design; only the owner withdraws (line 42), and that path takes no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
