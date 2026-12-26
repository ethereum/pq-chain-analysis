---
id: contract-26d42364-7702-own-key-only
format: 2
title: Account's funds lock if it takes its BatchCallAndSponsor logic as real code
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
  address: '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  code: verified
  code_url: https://etherscan.io/address/0x2d3848608caaf5343b8844fde162398fc6fd6210#code
  copies: 2
  family: '0x20a9fc8683997b4b20101ce58cce437ea74f68f63cf3bfc7207598f0e8df94ff'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before taking real code at this
  address.
evidence_level: source
checks:
- id: deleg
  code: '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  is: delegation
  target: '0x2d3848608caaf5343b8844fde162398fc6fd6210'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  is: 2
  says: 'the account has nonce 2: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  is: '5000000'
  says: the account holds 5 USDT
  for:
  - evidence-3
- id: name
  source: '0x2d3848608caaf5343b8844fde162398fc6fd6210'
  file: src/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - what
- id: rec
  source: '0x2d3848608caaf5343b8844fde162398fc6fd6210'
  file: src/BatchCallAndSponsor.sol
  line: 82
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x2d3848608caaf5343b8844fde162398fc6fd6210'
  file: src/BatchCallAndSponsor.sol
  line: 83
  has: require(recovered == address(this), InvalidSignature());
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0x2d3848608caaf5343b8844fde162398fc6fd6210'
  file: src/BatchCallAndSponsor.sol
  line: 95
  has: require(msg.sender == address(this), InvalidAuthority());
  says: the unsigned batch runs only for the account itself
  for:
  - action
  - evidence-2
  - what
- id: badsig
  call: '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004131dc805140fd9f5e1a15a6286c984d7faa7782198c0a73ae103709a84d3ab7336f93335e0ca452f7a146da47e5d426bc96b270fd63ec0cda264919d24683be4f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x24dba9cb7d3ada61f15117aa0343382126b7a2cf'
  reverts_with: '0x8baa579f'
  says: a signed batch whose signature recovers another address reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: selfno
  call: '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x24dba9cb7d3ada61f15117aa0343382126b7a2cf'
  reverts_with: '0xded4370e'
  says: the unsigned batch reverts InvalidAuthority for a caller other than the account
  for:
  - evidence-2
  - what
- id: btx
  tx: '0x47e3cafeeda96441c53074d75d5286fded9585ca6ba0f508d25ed0fef2d19148'
  to: '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  ok: true
  says: a sponsor's signed batch to the account succeeded
  for:
  - evidence-3
- id: blog
  logs: '0x26d423644c9ad4bd3aeb1a85626f70d601ce738f'
  topic: '0x280bb3599696acbf79fb8ffcde81a57337b52500f789600fbb1cff9b4cbaba39'
  from: 23387073
  to: 23387073
  count: 1
  says: in that block the account logged one BatchExecuted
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
- who: r-26d42364, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA (nonce 2) delegated by EIP-7702 to the verified BatchCallAndSponsor logic, whose signed
    execute runs a sponsored batch only when the signature recovers to the account itself and whose unsigned execute
    needs a call from the account; no ERC-1271 path. Re-rated LOW to INFORMATIONAL (PQ-20, funds-locked): the delegation
    keeps working under EIP-8151; an account that took this logic as real code could neither sign nor send, locking
    its 5 USDT. Fix: keep the delegation or move to logic with another key first. Author and refuter agree; no correction
    by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol lines 70-97, nonce slot 1 at the block, and tx 0x47e3 (sponsor 0x24db calls signed execute moving 1 USDT) back every claim."
  claims: "6981ee0e080146ef3bec50b3acc396c5881d7ac85117dca894dcdfa6cad8c686"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "e000092b920aba704176f4ae53de3b98fd3928ef2616b351d9513f9f20ddb0ed"
related: []
---

## What happens

This account runs BatchCallAndSponsor logic through an EIP-7702 delegation, which keeps working. Any sponsor can run a batch signed by the account's own key, or the account calls itself. As real code it could neither sign nor send: what it holds would lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x2d3848608caaf5343b8844fde162398fc6fd6210#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x2d3848608caaf5343b8844fde162398fc6fd6210#code) runs only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x26d423644c9ad4bd3aeb1a85626f70d601ce738f) holds 5 USDT and no ETH, and [ran a sponsored batch](https://etherscan.io/tx/0x47e3cafeeda96441c53074d75d5286fded9585ca6ba0f508d25ed0fef2d19148).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x2d38...6210 (verified, no owner, no upgrade). execute(calls, signature) (lines 70-86) accepts any caller, hashes the account's storage nonce with the calls, and requires ECDSA.recover of the eth-signed hash to equal address(this) (lines 82-83). execute(calls) (lines 94-97) requires msg.sender == address(this). Fallback and receive only accept value. The logic keeps only a nonce in storage: no stored key and no ERC-1271 stand beside the own key. Sponsor 0x24db...a2cf sent 0x47e3...9148 at block 23,387,073, a signed batch that moved 1 USDT and logged BatchExecuted; the stored nonce is 1 at the block. As a delegation the account keeps signing under EIP-8151. As real code, ecrecover returns nothing for it, so signed batches fail, and EIP-3607 stops it sending, so the unsigned batch cannot be reached: the 5 USDT it holds would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: erc1271 or stored key: the logic stores only a nonce and has no isValidSignature; the recovered address is compared with address(this) only (line 83).
- Ruled out: direct path for another party: execute(calls) reverts InvalidAuthority for a caller other than the account; a signature that recovers another address reverts InvalidSignature.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas; nothing fails under EIP-8151 while the delegation stays.
- Ruled out: unused-implementation: this address is a used EOA (nonce 2, one executed batch), not the logic; 2 more addresses run this delegation and are not this card's.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL, and with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
