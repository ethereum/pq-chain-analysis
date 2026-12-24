---
id: contract-fdfbc06a-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it takes this logic as real code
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
  address: '0xfdfbc06a96b04b0873ffc90d11601466c1e92c1e'
  code: verified
  code_url: https://etherscan.io/address/0x74590823134e5523d1ab6c70b0de1bb8f840c69e#code
  copies: 3107
  family: '0x5913e38527325bf865e1c13811016c50c5855914fe3f3d273383e5f15c936ffd'
value:
  usd: 33
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before this account takes
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xfdfbc06a96b04b0873ffc90d11601466c1e92c1e'
  is: delegation
  target: '0x74590823134e5523d1ab6c70b0de1bb8f840c69e'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xfdfbc06a96b04b0873ffc90d11601466c1e92c1e'
  is: 1
  says: the account is an EOA with a nonce of 1
  for:
  - whose
- id: bnonce
  call: '0xfdfbc06a96b04b0873ffc90d11601466c1e92c1e'
  fn: nonce()(uint256)
  is: '1'
  says: the account's batch counter is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfdfbc06a96b04b0873ffc90d11601466c1e92c1e'
  is: '18000000000000000'
  says: the account holds 0.018 ETH
  for:
  - evidence-2
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdfbc06a96b04b0873ffc90d11601466c1e92c1e'
  is: '94382160451282681'
  says: the account holds about 0.094 LINK
  for:
  - evidence-2
  - what
- id: rec
  source: '0x74590823134e5523d1ab6c70b0de1bb8f840c69e'
  file: src/BatchCallAndSponsor.sol
  line: 60
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x74590823134e5523d1ab6c70b0de1bb8f840c69e'
  file: src/BatchCallAndSponsor.sol
  line: 61
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0x74590823134e5523d1ab6c70b0de1bb8f840c69e'
  file: src/BatchCallAndSponsor.sol
  line: 73
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch accepts only the account itself as caller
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
- who: r-fdfbc06a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to BatchCallAndSponsor (verified): execute runs a batch only on a
    signature recovering to the account''s own address or on a call from the account itself (lines 60, 61, 73);
    no other key, owner or ERC-1271. Re-rated LOW -> INFORMATIONAL PQ-20, funds-locked (holds 0.018 ETH and 0.094
    LINK); in use (batch nonce 1). 3,107 other addresses run the family''s code as rows of their own. Refuter agreed;
    no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed batch requires ECDSA recover == address(this) (BatchCallAndSponsor.sol:60-61), unsigned needs msg.sender == this (73); account is a 7702 delegation holding 0.018 ETH, LINK"
  claims: "1d86b4fa3164c80c291ea55a4676ffe87febb7b640949fdcd55215a58fb314dd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute(calls,sig) needs ECDSA.recover == address(this) (BatchCallAndSponsor.sol:60-61), execute(calls) needs msg.sender == this (:73); no other value path; node shows delegation, ETH and LINK"
  claims: "a8b9b5211d329aebcc10e431fd8dbe4e1898439c3f138174be419517901b33f4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 64 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "759c90d22e53011b146a3edc2aae9ab96050db3a2372552ff84bde400e50d9b6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 3,107, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "2709eff6ef91ce886b8a498b2ad0756142ff93d8c51b5ad9f78fab6fd068ca83"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so its ETH and LINK lock.

## Evidence

- [The logic](https://etherscan.io/address/0x74590823134e5523d1ab6c70b0de1bb8f840c69e#code) runs a signed batch only when ECDSA recovers the account's own address; its unsigned batch only when the account calls itself.
- [The account](https://etherscan.io/address/0xfdfbc06a96b04b0873ffc90d11601466c1e92c1e) delegates to that logic, has run one batch and holds 0.018 ETH and 0.094 LINK.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x74590823134e5523d1ab6c70b0de1bb8f840c69e (verified). execute(calls, signature) hashes the calls with the stored nonce and requires ECDSA.recover of the eth-signed hash to equal address(this) (lines 60-61). execute(calls) requires msg.sender == address(this) (line 73): the account's own transaction. Both run _executeBatch, the only path that moves value; fallback and receive only accept ETH. No stored key, owner, module or ERC-1271 path stands beside the own key. As a delegation the account keeps recovering under EIP-8151. As real code, ecrecover returns nothing for it and EIP-3607 stops it sending, so its ETH and LINK lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,108 addresses run this code.
- Ruled out: another key, owner or module: the logic stores only a nonce (line 27) and compares the recovered address with address(this) only (line 61).
- Ruled out: an ERC-1271 path: the logic has no isValidSignature and asks no contract.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: the address not in use: its batch counter is 1 and it holds ETH and LINK; the dossier records one recovery of its own address at block 24,415,982.
- Ruled out: the 3,106 other accounts delegating to this logic are their own rows; this card covers this account only.
- Copies (#3670): 3,107 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 3,108 -> 64, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 64 -> 3,107, every account on the delegate at the block (#4188).
