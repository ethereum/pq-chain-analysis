---
id: contract-cb00fa49-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xcb00fa49575057bac0250cc12f805262b23ba7c3"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6191caaa93ba41af2e28920445615badffbe049e#code
  proxy_of:
  copies: 33
  family: '0x20235e72352d404dfad5344a049f0d91a23b76ce902bed33f68b9ce3292e6730'
  upgradeable:
  admin:
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xcb00fa49575057bac0250cc12f805262b23ba7c3'
  is: delegation
  target: '0x6191caaa93ba41af2e28920445615badffbe049e'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - what
  - name
  - whose
- id: nonce
  nonce: '0xcb00fa49575057bac0250cc12f805262b23ba7c3'
  is: 14
  says: 'the account''s transaction nonce is 14: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcb00fa49575057bac0250cc12f805262b23ba7c3'
  is: '2761056503282564'
  says: the account holds 0.00276 ETH
  for:
  - evidence-3
- id: name
  source: '0x6191caaa93ba41af2e28920445615badffbe049e'
  file: contracts/BatchCallAndSponsor.sol
  line: 23
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0x6191caaa93ba41af2e28920445615badffbe049e'
  file: contracts/BatchCallAndSponsor.sol
  lines:
  - 60
  - 61
  has: require(signer == address(this), "Invalid signature");
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x6191caaa93ba41af2e28920445615badffbe049e'
  file: contracts/BatchCallAndSponsor.sol
  line: 73
  has: require(msg.sender == address(this), "Invalid authority");
  says: an unsigned batch runs only when the account calls itself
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
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb00fa49575057bac0250cc12f805262b23ba7c3'
  is: '36855'
  says: the account holds 0.036855 USDT
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol requires recovered == address(this) (lines 60-61) and msg.sender == address(this) (line 73); the USDT balance matches the block"
  claims: "26ba5028f6edbf3d99beff08946ae93f4bd5b5281e924a00ca22bc0164df8314"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions: its funds lock.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0x6191caaa93ba41af2e28920445615badffbe049e?tab=contract) runs a signed batch only when the signature recovers the account itself.
- The [same code](https://eth.blockscout.com/address/0x6191caaa93ba41af2e28920445615badffbe049e?tab=contract) runs an unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0xcb00fa49575057bac0250cc12f805262b23ba7c3) delegates to this logic, has nonce 14 and holds 0.00276 ETH and 0.036855 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x6191caaa93ba41af2e28920445615badffbe049e (verified on Blockscout, not on Etherscan). execute(calls, signature) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 60-61). execute(calls) runs a batch only when msg.sender is the account itself (line 73). The only state is the nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 33 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x6191caaa93ba41af2e28920445615badffbe049e)
- the delegate 0x6191caaa93ba41af2e28920445615badffbe049e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xcb00fa49575057bac0250cc12f805262b23ba7c3: not verified
- Sourcify/Blockscout/Routescan for 0x6191caaa93ba41af2e28920445615badffbe049e: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 1 priced token = $4
- Etherscan getsourcecode for the delegate: no verified source; Sourcify/Blockscout/Routescan: verified as BatchCallAndSponsor, contracts/BatchCallAndSponsor.sol.
- Ruled out: another key, owner or module: the only state is the nonce, and the signed path compares the recovered address with address(this) (lines 60-61).
- Copies: 33 accounts delegate to 0x6191caaa93ba41af2e28920445615badffbe049e at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; balance check now names the priced token it holds; `copies` (33) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 33, every account on the delegate at block 26,650,000 (#3670).
