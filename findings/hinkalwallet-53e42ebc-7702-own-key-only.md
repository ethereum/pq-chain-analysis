---
id: hinkalwallet-53e42ebc-7702-own-key-only
format: 2
title: HinkalWallet account's signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x53e42ebc5a370916fa38d6e8719445b61d34d3f8'
  name: HinkalWallet
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6#code
  proxy_of: null
  copies: 308
  family: '0x46304659cfd01342249b886ff7d86e54c91775cef3c93d832ea4875376ab3e33'
  upgradeable: null
  admin: null
value:
  usd: 100
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x53e42ebc5a370916fa38d6e8719445b61d34d3f8'
  is: delegation
  target: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  says: the account's code is an EIP-7702 delegation to 0xb24043eb
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x53e42ebc5a370916fa38d6e8719445b61d34d3f8'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53e42ebc5a370916fa38d6e8719445b61d34d3f8'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x53e42ebc5a370916fa38d6e8719445b61d34d3f8'
  is: '100356669'
  says: the account holds 100 USDC
  for:
  - evidence-3
- id: name
  source: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  file: HinkalWallet.sol
  has: contract HinkalWallet is Transferer, IHinkalWallet {
  says: the verified logic is HinkalWallet
  for:
  - name
  - what
  line: 10
- id: own
  source: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  file: HinkalWallet.sol
  has: addr == address(this);
  says: its ERC-1271 answer accepts only the account's own key
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 55
- id: emp
  source: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  file: HinkalWallet.sol
  has: if (msg.sender != emporium) {
  says: a fixed emporium contract may call the account's functions
  for:
  - evidence-2
  - what
  line: 22
- id: call
  source: '0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6'
  file: HinkalWallet.sol
  has: '(success, err) = endpoint.call{value: value}(data);'
  says: the emporium can make any call from the account
  for:
  - evidence-2
  - what
  line: 33
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed as the checker of another model family (Zhipu GLM vs Claude finder). All checks re-ran ok at block 26590000: delegation, own-key ERC-1271 acceptance and refusal, nonce and balance. INFORMATIONAL migration notice, no open questions."
  claims: "661150848dc05adf1f4935eeb40f3afe3318925d81dcdc7d8aadc98b336de0eb"
related: []
---

## What happens

This account runs HinkalWallet through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer accepts only its own key; a fixed emporium contract can make any call from it. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6#code) answers ERC-1271 requests only for signatures that recover the account itself.
- Its [emporium](https://etherscan.io/address/0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6#code) can make any call from the account with no signature of the account.
- The [account](https://etherscan.io/address/0x53e42ebc5a370916fa38d6e8719445b61d34d3f8) delegates to this logic, has nonce 1 and holds 0 ETH and 100 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to HinkalWallet 0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6 (verified). isValidSignature (lines 45-56) answers yes only when ECDSA recovers address(this) (line 55). callHinkalWallet (lines 28-34) lets the fixed emporium make any call from the account (line 33), with no signature of the account; so as real code only its ERC-1271 answers stop. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 59 new accounts delegating to 0xb24043ebdc72ddc1923ec749cfbdfbeff3fc82f6; type-4 authorizations since 2026-10-20 show 90 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: funds-locked: the emporium's callHinkalWallet moves value without the account's signature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 55 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 59 -> 308, every account on the delegate at block 26,590,000 (#3670).
