---
id: contract-5a521b9e-7702-own-key-only
format: 2
title: Account's funds lock if it takes its batch-call logic as real code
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
  address: '0x5a521b9e32f07dae2ba46c7d9140ba81de8ee4b1'
  code: verified
  code_url: https://etherscan.io/address/0xdb3744ed921422688ebabf1d6a67076377d8ce93#code
  copies: 566
  family: '0x3b556f8c1ca399fe6d2b3921a0afb139dea6e3105a1e17a1f7babcb5f5beff75'
value:
  usd: 385
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x5a521b9e32f07dae2ba46c7d9140ba81de8ee4b1'
  is: delegation
  target: '0xdb3744ed921422688ebabf1d6a67076377d8ce93'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x5a521b9e32f07dae2ba46c7d9140ba81de8ee4b1'
  is: 1
  says: 'the account has a nonce of 1: it is an EOA that sent a transaction'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a521b9e32f07dae2ba46c7d9140ba81de8ee4b1'
  is: '213585800000000015'
  says: the account holds 0.2136 ETH
  for:
  - evidence-3
  - what
- id: name
  source: '0xdb3744ed921422688ebabf1d6a67076377d8ce93'
  file: contracts/BatchCallAndSponsor.sol
  line: 23
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - what
- id: own
  source: '0xdb3744ed921422688ebabf1d6a67076377d8ce93'
  file: contracts/BatchCallAndSponsor.sol
  lines:
  - 60
  - 61
  has: require(signer == address(this), "Invalid signature");
  says: the signed batch runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0xdb3744ed921422688ebabf1d6a67076377d8ce93'
  file: contracts/BatchCallAndSponsor.sol
  line: 73
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned execute accepts only a call from the account itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fallback
  source: '0xdb3744ed921422688ebabf1d6a67076377d8ce93'
  file: contracts/BatchCallAndSponsor.sol
  lines:
  - 103
  - 104
  has: fallback() external payable {}
  says: fallback and receive only accept ETH
  for:
  - evidence-2
- id: no1271
  selector: '0xdb3744ed921422688ebabf1d6a67076377d8ce93'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x3701ee9677b7d2a3e339c16874536d496463709441152682c3a088c6a7b7acf2'
  to: '0x5a521b9e32f07dae2ba46c7d9140ba81de8ee4b1'
  ok: true
  says: a sponsor's transaction to this account (execute with a signature) succeeded
  for:
  - evidence-3
- id: bnonce
  call: '0x5a521b9e32f07dae2ba46c7d9140ba81de8ee4b1'
  fn: nonce()(uint256)
  is: '1'
  says: 'the account''s batch counter is 1: one batch has run'
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a521b9e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account (0.21 ETH, nonce 1) delegating to BatchCallAndSponsor: execute needs a signature
    recovering to the account itself (lines 60-61, no ERC-1271) or a call from the account (line 73, which EIP-3607
    forbids once it has real code); as real code its ETH would lock. INFORMATIONAL PQ-20; refuter agreed; two PQ-20
    cards of the same shape are filed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: BatchCallAndSponsor signed execute requires signer==address(this) (l.60-61); unsigned execute requires msg.sender==address(this) (l.73); no 1271"
  claims: "c3dc440706888ec37a1f88bd4b79ae8f443c00938c196fff940a4a735252e859"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol:60-61 requires signer == address(this), line 73 requires msg.sender == address(this), 103-104 only accept ETH; bal 0.21 ETH, tx and bnonce back the signed batch"
  claims: "5dd01bab134d9f3e5a4b2329ce4634d7dcfcd787f56354f0ed9e86e46fc84041"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 472 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "ea8deeef23333bb5436e22a86a810f859ae6353e4fa2785953be652458a01dec"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 566, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "1f228ada7baf1acd4459802079e7b42d046544152b66b0f2b616a375d26652b7"
related: []
---

## What happens

This account runs BatchCallAndSponsor logic through an EIP-7702 delegation, which keeps working. It runs calls only for a signature that recovers to the account itself, or for a call from the account. As real code it could not sign, and EIP-3607 stops it sending: its 0.21 ETH would lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xdb3744ed921422688ebabf1d6a67076377d8ce93#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned execute](https://etherscan.io/address/0xdb3744ed921422688ebabf1d6a67076377d8ce93#code) requires the caller to be the account itself; the fallback only accepts ETH.
- The [account](https://etherscan.io/address/0x5a521b9e32f07dae2ba46c7d9140ba81de8ee4b1) delegates to this logic, holds 0.21 ETH and [ran a signed batch](https://etherscan.io/tx/0x3701ee9677b7d2a3e339c16874536d496463709441152682c3a088c6a7b7acf2).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xdb3744ed921422688ebabf1d6a67076377d8ce93 (verified, no admin, no stored key). execute(Call[],bytes) (lines 49-64) hashes the nonce and the calls, recovers the signer with ECDSA (line 60) and requires it to equal address(this) (line 61); execute(Call[]) (lines 72-75) requires msg.sender == address(this). Both end in _executeBatch, the only function that moves ETH out (a call per entry, lines 96-100); fallback and receive only accept ETH (lines 103-104). The logic has no ERC-1271 branch and no stored owner. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for the account, so the signed path would fail, and the self-call path needs a call from the account, which EIP-3607 stops it sending: its ETH locks. The batch counter is 1: one signed batch ran, sent by a sponsor.

### Checks

- Header facts: this address alone, at block 26,438,999; 601 addresses run this code.
- Ruled out: a stored key or an ERC-1271 fallback in the logic: the only comparison is with address(this) (line 61); the code has no isValidSignature selector.
- Ruled out: a direct path for another party: execute(Call[]) reverts unless the caller is the account itself (line 73); fallback and receive only accept value.
- Ruled out: unused-implementation: this is a live account (nonce 1, 0.21 ETH, one signed batch run), not the logic; the other 600 addresses that run this logic are their own rows.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas; no fixed-gas call is in the code (the scanner finds one recovery and no constant gas).
- Copies (#3670): 566 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 601 -> 472, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 472 -> 566, every account on the delegate at the block (#4188).
