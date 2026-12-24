---
id: contract-b57dda84-7702-own-key-only
format: 2
title: Reconstructed account's signatures stop if it moves to real code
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
  address: '0xb57dda84e58a31f8527354d19edd73d0c4b164b0'
  code: verified
  code_url: https://etherscan.io/address/0x3ae1f70cf6da80955936f5599d103fcf62162d10#code
  copies: 8311
  family: '0xd137e258eb425e72a0d99b59535838c177dc4d41d01e030949703f092e91e605'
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
  code: '0xb57dda84e58a31f8527354d19edd73d0c4b164b0'
  is: delegation
  target: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  says: the account's code is an EIP-7702 delegation to 0x3ae1f70c
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xb57dda84e58a31f8527354d19edd73d0c4b164b0'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb57dda84e58a31f8527354d19edd73d0c4b164b0'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  source: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  file: Reconstructed.sol
  line: 108
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch must recover to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  file: Reconstructed.sol
  line: 113
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch runs only when the account calls itself
  for:
  - what
- id: fwd
  source: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  file: Reconstructed.sol
  line: 132
  has: function forwardAllEth() external {
  says: anyone may forward the account's ETH to a fixed address
  for:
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
- who: r-b57dda84, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor, not blocking: receive() forwards incoming ETH at once, so the account normally holds no ETH;
    the card might say so; the source comment warns delegators'' keys are likely leaked; whose-money of delegators
    is not established by any check'
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegating to the verified Reconstructed logic: execute(calls, signature) requires
    ECDSA.recover == address(this) (line 108), so the account''s own key is the only signed path; as real code it
    could not send. INFORMATIONAL PQ-20 as filed (sibling card shape); refuter agreed. Minor: whose=users rests
    on the account being the holder''s own (it holds 0 ETH); the source comment about leaked delegator keys is not
    investigated here.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: account delegates via 7702 to Reconstructed; execute requires recovered == address(this) (line 108); forward functions fixed target; checks ok"
  claims: "88acd4170e3a8a3de993acff7e08d042691babdd0a4751dc0903de82b219ec57"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 8,311, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "8dbc3cccf0bd5fe5aba9fd261c84b1ed5b60ca3b242580c9852ea4ec21f6d3a6"
related: []
---

## What happens

This account runs Reconstructed through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself; anyone can forward its funds to a fixed address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x3ae1f70cf6da80955936f5599d103fcf62162d10#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [forward functions](https://etherscan.io/address/0x3ae1f70cf6da80955936f5599d103fcf62162d10#code) let any caller send the account's funds to an address fixed in the code.
- The [account](https://etherscan.io/address/0xb57dda84e58a31f8527354d19edd73d0c4b164b0) delegates to this logic, has nonce 2 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Reconstructed 0x3ae1f70cf6da80955936f5599d103fcf62162d10 (verified). execute(calls, signature) requires ECDSA.recover to equal address(this) (line 108); execute(calls) requires msg.sender == address(this) (line 113). forwardAllEth, forwardTokens and forwardMultipleTokens (lines 132-165) let any caller send the account's ETH and tokens to an address fixed in the code (line 87), so what it holds can always leave; as real code only its own signed batches stop. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Header facts: this address alone, at block 26,438,999; 8,311 accounts delegate to this code at block 26,590,000.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only (lines 108, 113).
- Ruled out: an ERC-1271 path: the logic has none.
- Ruled out: funds-locked: the forward functions need no signature and send what the account holds to a fixed address; the account holds 0 ETH at the block.
- Ruled out: a fault in this address that EIP-8151 itself triggers: the account is a delegation, which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 7,954 -> 8,311, every account on the delegate at block 26,590,000 (#3670); 1 left out, in another delegate's list.
