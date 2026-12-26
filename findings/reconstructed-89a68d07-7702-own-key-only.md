---
id: reconstructed-89a68d07-7702-own-key-only
format: 2
title: Reconstructed account's signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x89a68d0731f9bc419d606f1f31ead04c3fbdfdd6'
  name: Reconstructed
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3ae1f70cf6da80955936f5599d103fcf62162d10#code
  proxy_of: null
  copies: 8311
  family: '0xd137e258eb425e72a0d99b59535838c177dc4d41d01e030949703f092e91e605'
  upgradeable: null
  admin: null
value:
  usd: 0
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
  code: '0x89a68d0731f9bc419d606f1f31ead04c3fbdfdd6'
  is: delegation
  target: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  says: the account's code is an EIP-7702 delegation to 0x3ae1f70c
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x89a68d0731f9bc419d606f1f31ead04c3fbdfdd6'
  is: 11
  says: the account's nonce is 11
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89a68d0731f9bc419d606f1f31ead04c3fbdfdd6'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  file: Reconstructed.sol
  has: contract Reconstructed {
  says: the verified logic is Reconstructed
  for:
  - name
  - what
  line: 86
- id: own
  source: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  file: Reconstructed.sol
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 108
- id: self
  source: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  file: Reconstructed.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 113
- id: fwd
  source: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  file: Reconstructed.sol
  has: function forwardAllEth() external {
  says: anyone may forward the account's ETH to a fixed address
  for:
  - evidence-2
  - what
  line: 132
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
  note: "tools/verify_card.py, another model, from --prepare: Confirmed as the checker of another model family (Zhipu GLM vs Claude finder). All checks re-ran ok at block 26590000: delegation, own-key ERC-1271 acceptance and refusal of another key, and the ecrecover-under-gas check. INFORMATIONAL migration notice, no open questions."
  claims: "c6058d97db89b97ec0475a7b3cad29eedf1f5c8410151e09b6c3954b00a92bdb"
related: []
---

## What happens

This account runs Reconstructed through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself; anyone can forward its funds to a fixed address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x3ae1f70cf6da80955936f5599d103fcf62162d10#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [forward functions](https://etherscan.io/address/0x3ae1f70cf6da80955936f5599d103fcf62162d10#code) let any caller send the account's funds to an address fixed in the code.
- The [account](https://etherscan.io/address/0x89a68d0731f9bc419d606f1f31ead04c3fbdfdd6) delegates to this logic, has nonce 11 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Reconstructed 0x3ae1f70cf6da80955936f5599d103fcf62162d10 (verified). execute(calls, signature) requires ECDSA.recover to equal address(this) (line 108); execute(calls) requires msg.sender == address(this) (line 113). forwardAllEth, forwardTokens and forwardMultipleTokens (lines 132-165) let any caller send the account's ETH and tokens to an address fixed in the code (line 87), so what it holds can always leave; as real code only its own signed batches stop. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 386 new accounts delegating to 0x3ae1f70cf6da80955936f5599d103fcf62162d10; type-4 authorizations since 2026-10-20 show 467 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: funds-locked: the forward functions need no signature and send what the account holds to a fixed address.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 51 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 386 -> 8,311, every account on the delegate at block 26,590,000 (#3670); 1 left out, in another delegate's list.
