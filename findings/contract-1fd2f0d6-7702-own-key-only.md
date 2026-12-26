---
id: contract-1fd2f0d6-7702-own-key-only
format: 2
title: BatchCallAndSponsor account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x1fd2f0d6004c6ae19c74f8389d2cdf091369aa96"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbed2cb49c84b94ca335e000e536779d88e2a7b19#code
  proxy_of:
  copies: 5
  family: '0x35c333de0b58a3940979fadb044a6b199ffa73897fed6d98980993668ed181b0'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x1fd2f0d6004c6ae19c74f8389d2cdf091369aa96'
  is: delegation
  target: '0xbed2cb49c84b94ca335e000e536779d88e2a7b19'
  says: 'the account''s code is an EIP-7702 delegation to BatchCallAndSponsor'
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x1fd2f0d6004c6ae19c74f8389d2cdf091369aa96'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1fd2f0d6004c6ae19c74f8389d2cdf091369aa96'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: name
  source: '0xbed2cb49c84b94ca335e000e536779d88e2a7b19'
  file: src/BatchCallAndSponsor.sol
  line: 22
  has: 'contract BatchCallAndSponsor {'
  says: 'the verified logic is BatchCallAndSponsor'
  for:
  - name
  - what
- id: own
  source: '0xbed2cb49c84b94ca335e000e536779d88e2a7b19'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 59
  - 60
  has: 'require(recovered == address(this), "Invalid signature");'
  says: 'a signed batch runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  source: '0xbed2cb49c84b94ca335e000e536779d88e2a7b19'
  file: src/BatchCallAndSponsor.sol
  line: 72
  has: 'require(msg.sender == address(this), "Invalid authority");'
  says: 'an unsigned batch runs only when the account calls itself'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol requires recovered == address(this) (lines 59-60) and msg.sender == address(this) (line 72); the account holds no ETH or priced token"
  claims: "443d4b4d881b7299db499f12011ece8640364ff5f09a38097d306312e3c164ec"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://sourcify.dev/#/lookup/0xbed2cb49c84b94ca335e000e536779d88e2a7b19) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://sourcify.dev/#/lookup/0xbed2cb49c84b94ca335e000e536779d88e2a7b19) runs an unsigned batch only on the account's own call.
- The [account](https://etherscan.io/address/0x1fd2f0d6004c6ae19c74f8389d2cdf091369aa96) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xbed2cb49c84b94ca335e000e536779d88e2a7b19 (verified on Sourcify/Blockscout/Routescan, not on Etherscan). execute(calls, signature) (0x6171d1c9) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 59-60). execute(calls) (0x3f707e6b, line 72) runs a batch only when msg.sender is the account itself. The only state is the batch nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 5 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xbed2cb49c84b94ca335e000e536779d88e2a7b19)
- the delegate 0xbed2cb49c84b94ca335e000e536779d88e2a7b19 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x1fd2f0d6004c6ae19c74f8389d2cdf091369aa96: not verified
- Sourcify/Blockscout/Routescan for 0xbed2cb49c84b94ca335e000e536779d88e2a7b19: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (src/BatchCallAndSponsor.sol): the signed path compares the recovered address with address(this) (lines 59-60); the unsigned path requires msg.sender == address(this) (line 72); the only storage is the nonce.
- Ruled out: another key, owner or module: no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.
- Copies: 5 accounts delegate to 0xbed2cb49c84b94ca335e000e536779d88e2a7b19 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the Evidence now links the delegate's verified source on Sourcify; `copies` (5) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 5, every account on the delegate at block 26,650,000 (#3670).
