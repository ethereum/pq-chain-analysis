---
id: contract-6fdabf31-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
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
  address: '0x6fdabf31fc158a97404dbcafb95c731879b74880'
  code: verified
  code_url: https://etherscan.io/address/0xe7903020678eb75932590c007c711ead2b9fe689#code
  copies: 2
  family: '0x2d9dfdef3798d4363f843c0c6dbfe4848fc6448dbfb4fa83c5076b1df47c0e5a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x6fdabf31fc158a97404dbcafb95c731879b74880'
  is: delegation
  target: '0xe7903020678eb75932590c007c711ead2b9fe689'
  says: the account's code is an EIP-7702 delegation to 0xe7903020
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x6fdabf31fc158a97404dbcafb95c731879b74880'
  is: 6
  says: the account's nonce is 6
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6fdabf31fc158a97404dbcafb95c731879b74880'
  is: '7833229593000'
  says: the account holds 0.0000078 ETH
  for:
  - evidence-3
- id: name
  source: '0xe7903020678eb75932590c007c711ead2b9fe689'
  file: contracts/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - what
- id: nonceonly
  source: '0xe7903020678eb75932590c007c711ead2b9fe689'
  file: contracts/BatchCallAndSponsor.sol
  line: 26
  has: uint256 public nonce;
  says: the logic's only state is a nonce
  for:
  - evidence-2
- id: rec
  source: '0xe7903020678eb75932590c007c711ead2b9fe689'
  file: contracts/BatchCallAndSponsor.sol
  line: 59
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xe7903020678eb75932590c007c711ead2b9fe689'
  file: contracts/BatchCallAndSponsor.sol
  line: 60
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0xe7903020678eb75932590c007c711ead2b9fe689'
  file: contracts/BatchCallAndSponsor.sol
  line: 72
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - action
  - evidence-2
  - what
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
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fdabf31, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to the verified BatchCallAndSponsor (0xe7903020…). A signed batch
    runs only if the signer recovers to the account itself (lines 59-60), and the unsigned batch only when the account
    calls itself (line 72). There is no ERC-1271 path and no stored key. Re-rated LOW -> INFORMATIONAL PQ-20, funds-locked:
    with real code it could neither sign nor send the self-call (EIP-3607). Holds about 0.0000078 ETH; the row''s
    $1,603 is the total of the eight addresses running this code. Mirrors the filed card for 0x015a7fac. The refuter
    agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires recovery to address(this) (BatchCallAndSponsor.sol:60) or msg.sender==this (72); only state is a nonce; account is a 7702 delegation with nonce 6 and the stated balance"
  claims: "797de8a1c560c7f232c38f4ffefdc8b2bbae6b071dd4553366d4450b4e1a7093"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "6102beb1d33c7e38cbaa675a459c6cfb68a5c275cc4b9008c93357ea8a0facfa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "46ba7f80b8dd464c65f8b1aa98123a314d71497e444783efd066023324202958"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe7903020678eb75932590c007c711ead2b9fe689#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xe7903020678eb75932590c007c711ead2b9fe689#code) runs only when the account calls itself; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0x6fdabf31fc158a97404dbcafb95c731879b74880) delegates to this logic, has nonce 6 and holds 0.0000078 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xe7903020678eb75932590c007c711ead2b9fe689 (verified). execute(calls, signature) hashes the calls with the stored nonce and requires ECDSA.recover of the eth-signed hash to equal address(this) (lines 59-60). execute(calls) requires msg.sender == address(this) (line 72): the account's own transaction. The only state is a nonce (line 26); fallback and receive only accept ETH. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: another key, owner or module: the logic stores only a nonce (line 26) and compares the recovered address with address(this) only (line 60).
- Ruled out: an ERC-1271 path: none in the logic.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile; no fixed gas amount.
- Ruled out: seven other addresses run this code; their state is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 8 -> 2, every account on the delegate at block 26,438,999 (#3670).
