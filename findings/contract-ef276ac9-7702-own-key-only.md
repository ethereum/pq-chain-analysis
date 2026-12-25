---
id: contract-ef276ac9-7702-own-key-only
format: 2
title: KentuckyDelegate account's funds lock if it takes its account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef276ac9af9acea86ae1ab38223b6a65fb661326'
  code: verified
  code_url: https://etherscan.io/address/0xa34995732725b87aa889a31af23dac5029ec019a#code
  copies: 36
  family: '0xaa82ac61891de0485d90843d9c734538eab1ce9f9ac641720e023d17854b425e'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before this account takes
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xef276ac9af9acea86ae1ab38223b6a65fb661326'
  is: delegation
  target: '0xa34995732725b87aa889a31af23dac5029ec019a'
  says: the account's code is an EIP-7702 delegation to the verified KentuckyDelegate logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xef276ac9af9acea86ae1ab38223b6a65fb661326'
  is: 1
  says: the account is an EOA with a nonce of 1
  for:
  - whose
- id: knonce
  call: '0xef276ac9af9acea86ae1ab38223b6a65fb661326'
  fn: nonce()(uint256)
  is: '13'
  says: the account's relayed-intent counter is 13
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef276ac9af9acea86ae1ab38223b6a65fb661326'
  is: '500000000000000'
  says: the account holds 0.0005 ETH
  for:
  - evidence-2
  - what
- id: aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xef276ac9af9acea86ae1ab38223b6a65fb661326'
  is: '2332905765354170'
  says: the account holds about 0.0023 AAVE
  for:
  - evidence-2
  - what
- id: own
  source: '0xa34995732725b87aa889a31af23dac5029ec019a'
  file: contracts/KentuckyDelegate.sol
  line: 299
  has: if (signer != address(this)) revert InvalidOwnerSignature();
  says: an intent counts only if its signature recovers to the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: verify
  source: '0xa34995732725b87aa889a31af23dac5029ec019a'
  file: contracts/KentuckyDelegate.sol
  line: 206
  has: _verifyIntent(intent, ownerSig);
  says: smartExecute checks the owner's intent signature before the call
  for:
  - evidence-1
  - what
- id: self
  source: '0xa34995732725b87aa889a31af23dac5029ec019a'
  file: contracts/KentuckyDelegate.sol
  line: 146
  has: if (msg.sender != address(this)) revert OnlySelf();
  says: the direct functions accept only the account itself as caller
  for:
  - action
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef276ac9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to KentuckyDelegate (verified): its relayed calls count only signatures
    recovering to the account''s own address (line 299), and its direct calls need the account itself as sender
    (onlySelf, line 146), which EIP-3607 stops once it has real code; no stored key, guardian or ERC-1271. Re-rated
    LOW -> INFORMATIONAL PQ-20, funds-locked (holds 0.0005 ETH and about 0.0023 AAVE; dust counts). Refuter agreed
    (a replay showed the call succeeds under EIP-8151 and reverts once the account is real code); no correction
    by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyIntent needs signer == address(this) (KentuckyDelegate.sol:299); other functions are onlySelf (:146); no isValidSignature; delegation and balances re-read"
  claims: "77a54219413ff199e3db90466f7ecb1d34f11d80e3934a6b430ab7e453719041"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 36, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "51cbf24552b6db804b2e8736d4ff0edc7054f63cbdcbeb56c2be2b4f2bb6e6f9"
related: []
---

## What happens

This account runs KentuckyDelegate logic, whose relayed calls need a signature that recovers to the account's own address. As real code its own signatures stop counting and it cannot send transactions to make its direct calls, so its ETH and tokens lock; the EIP-7702 delegation keeps working.

## Evidence

- [The logic](https://etherscan.io/address/0xa34995732725b87aa889a31af23dac5029ec019a#code) runs a relayed call only if the intent recovers to the account itself; its other calls accept only the account as caller.
- [The account](https://etherscan.io/address/0xef276ac9af9acea86ae1ab38223b6a65fb661326) delegates to that logic, has run 13 relayed calls and holds 0.0005 ETH and some AAVE.

## Reviewer notes

### Mechanism

smartExecute and smartExecuteBatch (lines 197-272) call _verifyIntent (lines 279-300), which recovers the owner signature with ECDSA and reverts unless the recovered address equals address(this). The relayer's own signature (lines 330-345) is only compared with msg.sender and authorises no act of the account. execute, executeBatch, transferC2F, transferWithFee, recordFee, recordFeesBatch and emitOperation are onlySelf (line 146): only the account itself can call them. Once the account has real code, EIP-8151 makes the recovery of its own address return nothing and EIP-3607 stops it sending transactions, so no path moves its funds. As an EIP-7702 delegation, recovery still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 accounts delegate to this code.
- Ruled out: a stored owner or second key: the logic's only storage is the intent counter (line 125); the oracle is an immutable price feed, not a signer.
- Ruled out: an ERC-1271 path: the logic has no isValidSignature and asks no contract.
- Ruled out: the relayer's signature: it is checked against the caller and cannot authorise the account's acts (lines 330-345).
- Ruled out: the address not in use: 13 relayed calls (nonce() 13), last call at block 26,349,880 per the dossier.
- Ruled out: breaks-by-itself: plain recover with all gas; replays 0xeaeb8f78 and 0x582d5997 pass under EIP-8151 alone.
- Ruled out: the 36 other addresses running this logic are their own rows; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 37 -> 36, every account on the delegate at block 26,438,999 (#3670).
