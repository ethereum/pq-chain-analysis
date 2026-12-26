---
id: batchcallandsponsor-e901a731-7702-own-key-only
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
  address: '0xe901a7310e16c1e632b2f60b28af9c1be6822e28'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0x02cd3408575d5d479ef5f4f7d49aeff1def30e02#code
  copies: 680
  family: '0x21285156c5501016d879d1216e4f8ce6551a2900ebca51f243d161250832b8cc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xe901a7310e16c1e632b2f60b28af9c1be6822e28'
  is: delegation
  target: '0x02cd3408575d5d479ef5f4f7d49aeff1def30e02'
  says: the account's code is an EIP-7702 delegation to 0x02cd3408
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xe901a7310e16c1e632b2f60b28af9c1be6822e28'
  is: 12
  says: the account's nonce is 12
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe901a7310e16c1e632b2f60b28af9c1be6822e28'
  is: '253866396478000'
  says: the account holds 0.00025 ETH
  for:
  - evidence-3
  - whose
- id: name
  source: '0x02cd3408575d5d479ef5f4f7d49aeff1def30e02'
  file: contracts/Example7702.sol
  line: 23
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: rec
  source: '0x02cd3408575d5d479ef5f4f7d49aeff1def30e02'
  file: contracts/Example7702.sol
  line: 60
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x02cd3408575d5d479ef5f4f7d49aeff1def30e02'
  file: contracts/Example7702.sol
  line: 61
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x02cd3408575d5d479ef5f4f7d49aeff1def30e02'
  file: contracts/Example7702.sol
  line: 73
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - action
  - what
- id: no1271
  selector: '0x02cd3408575d5d479ef5f4f7d49aeff1def30e02'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: sig
  selector: '0x02cd3408575d5d479ef5f4f7d49aeff1def30e02'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed execute(calls, signature)
  for:
  - evidence-2
- id: used
  tx: '0xa50382e1c8fde8e55e89ba63fbb1b05b334e0cee33f029536f69d3fe55d0c99f'
  to: '0xe901a7310e16c1e632b2f60b28af9c1be6822e28'
  ok: true
  says: a signed batch sent to the account by another address succeeded
  for:
  - evidence-2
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
- who: r-e901a731, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to verified BatchCallAndSponsor logic: a batch runs only with
    a signature whose ECDSA recovery equals the account itself (Example7702.sol lines 60-61) or when the account
    calls itself (line 73); no ERC-1271 or stored key. If the account took this logic as real code it could neither
    sign nor send, so what it holds would lock; the delegation keeps working: a migration notice (PQ-20), re-rated
    from the old LOW to INFORMATIONAL, impact funds-locked. It holds nothing at the block; 3 transactions in 90
    days. The refuter agreed, and replayed the account''s signed batch both ways. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Example7702.sol:60-61 accepts only a signature recovering address(this), :73 only the account's own call; no 1271; 7702 delegation, nonce 12 and 0.00025 ETH read on node"
  claims: "9533181cc24f06f689502dd957e7408ec6549c33d7c9f646ed80c8ad375b8b8d"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "b0dc5cfb2850936de65130f87567bf8b2bc3996cc4d7e3ae5d44afe3ce7e0319"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 680, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "42a1dee798132868e1d4567b550fa45e73033c2f756b08d954f0d8c48f8180bc"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x02cd3408575d5d479ef5f4f7d49aeff1def30e02#code) runs a signed batch only when ECDSA recovers the account's own address; it has no other signature check.
- A sponsor [ran a batch](https://etherscan.io/tx/0xa50382e1c8fde8e55e89ba63fbb1b05b334e0cee33f029536f69d3fe55d0c99f) this account signed, through the signed path.
- The [account](https://etherscan.io/address/0xe901a7310e16c1e632b2f60b28af9c1be6822e28) delegates to this logic, has nonce 12 and holds 0.00025 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x02cd3408575d5d479ef5f4f7d49aeff1def30e02 (verified, contracts/Example7702.sol). execute(calls, signature) (selector 0x6171d1c9) hashes the calls with the account's stored nonce, recovers the signer with OpenZeppelin ECDSA (line 60) and requires it to equal address(this) (line 61). execute(calls) (line 73) requires msg.sender == address(this): the account's own transaction. The logic stores only a nonce; no owner, stored key, module or ERC-1271 path stands beside the own key, and fallback/receive are empty. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending, so what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 680 accounts delegate to this code.
- Ruled out: an ERC-1271 or other key path: the delegate's runtime code has no isValidSignature(bytes32,bytes) selector, and the source compares the recovered address with address(this) only (lines 60-61).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA calls the precompile through Solidity's ecrecover (ECDSA.sol line 148), which forwards all gas; the family's replay (0xcf852827..., another account of the same code) succeeds under EIP-8151 alone and fails only with the logic placed as real code. Not cited: it is another account.
- Ruled out: unused: the account was called 3 times in the 90 days before the block, including the signed batch cited (block 25,969,804), and holds ETH.
- Ruled out: other copies (693 more addresses run this code) are their own rows, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 694 -> 680, every account on the delegate at block 26,438,999 (#3670).
