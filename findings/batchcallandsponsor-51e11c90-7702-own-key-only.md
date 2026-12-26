---
id: batchcallandsponsor-51e11c90-7702-own-key-only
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
  address: '0x51e11c90791fa843a160f51faf176e1c2abb9b5f'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7#code
  copies: 1178
  family: '0x2ac7266739da8b55ecaad65db8d7f2f22f10ade34a21cb47b888689e857987e0'
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x51e11c90791fa843a160f51faf176e1c2abb9b5f'
  is: delegation
  target: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x51e11c90791fa843a160f51faf176e1c2abb9b5f'
  is: 5
  says: 'the account''s transaction nonce is 5: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51e11c90791fa843a160f51faf176e1c2abb9b5f'
  is: '3977102796118538'
  says: the account holds 0.00398 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51e11c90791fa843a160f51faf176e1c2abb9b5f'
  is: '1701000'
  says: the account holds 1.701 USDT
  for:
  - evidence-3
- id: count
  storage: '0x51e11c90791fa843a160f51faf176e1c2abb9b5f'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: the logic's batch nonce at this account is 10
  for:
  - evidence-2
- id: tx
  tx: '0x3dec56b0dd64cc5567881bfb333fce644f51cfdcd1412d94c06f423c910bc857'
  to: '0x51e11c90791fa843a160f51faf176e1c2abb9b5f'
  ok: true
  says: a sponsor's signed execute call to this account succeeded
  for:
  - evidence-2
- id: name
  source: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  file: contracts/AA/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  file: contracts/AA/BatchCallAndSponsor.sol
  lines:
  - 66
  - 67
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  file: contracts/AA/BatchCallAndSponsor.sol
  line: 79
  has: require(msg.sender == address(this), "Invalid authority");
  says: an unsigned batch runs only when the account calls itself
  for:
  - action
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
- who: r57-51e11c90, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA with an EIP-7702 delegation to the verified BatchCallAndSponsor logic, which runs a batch
    only on a signature recovering the account itself or on the account''s own call, with no ERC-1271 path. The
    account holds 0.00398 ETH and 1.70 USDT, nonce 5, batch counter 10 (a sponsor called the signed execute in 0x3dec56b0).
    Re-rated LOW to INFORMATIONAL, PQ-20 (migration notice, funds-locked if it took this logic as real code); keeping
    the delegation avoids it. name BatchCallAndSponsor from the delegate''s verified source. Refuter agrees; no
    corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegation to verified BatchCallAndSponsor accepting only own-key signatures or self-calls; holdings read; checks re-run ok"
  claims: "a9de5bd2cde15bafac9504690c7aabc9911007e605b1fb68df25b36c68b427b5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks re-run; source checks not (only Blockscout has it, no answer). Copies is now 1,178, each account read on the node."
  claims: "30f57a0ecfc43524b1374ffd8b45299f7b5c13736e38fa66a31bff47eea1e9c6"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7#code) runs a signed batch only when the signature recovers the account itself.
- A [sponsored batch](https://etherscan.io/tx/0x3dec56b0dd64cc5567881bfb333fce644f51cfdcd1412d94c06f423c910bc857) used this path; the account has run 10 batches so far.
- The [account](https://etherscan.io/address/0x51e11c90791fa843a160f51faf176e1c2abb9b5f) delegates to this logic, has nonce 5 and holds 0.00398 ETH and 1.70 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7 (verified). execute(calls, signature) (lines 51-70) hashes the batch with the stored nonce, chain id and address(this), recovers the signer with ECDSA and requires it to equal address(this) (lines 66-67). execute(calls) (lines 78-81) runs a batch only when msg.sender is the account itself. The only state is the batch nonce (slot 0, 10 at the block); there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,178 accounts delegate to this code.
- Ruled out: another key, owner or module: the contract's only state is the nonce, and every signed path compares the recovered address with address(this) (lines 66-67).
- Ruled out: a break under EIP-8151 alone: the family's replay of 0x596ecb7f… (another account on the same logic) succeeds under eip8151 and reverts only with the logic placed as real code; ECDSA.recover forwards all gas to the precompile, so no fixed gas amount.
- Ruled out: other accounts delegating to the same logic (1,179 in the family) are their own rows; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1,179 -> 1,178, every account on the delegate at block 26,438,999 (#3670).
