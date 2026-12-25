---
id: myexchange-0af97009-entry-by-own-signature-only
format: 2
title: Exchange users lose order execution if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; its side is paid the tokens, so the operator calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0af97009a925a77fc565a1b965dc91ab5171e18b'
  name: MyExchange
  code: verified
  code_url: https://etherscan.io/address/0x0af97009a925a77fc565a1b965dc91ab5171e18b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to have their orders executed before their account takes real code; only the operator sends execute.
evidence_level: source
checks:
- id: exec
  source: '0x0af97009a925a77fc565a1b965dc91ab5171e18b'
  file: MyExchange.sol
  lines:
  - 53
  - 54
  has: if (msg.sender != operator) revert NotOperator();
  says: execute can be sent only by the operator
  for:
  - evidence-1
  - what
- id: op
  source: '0x0af97009a925a77fc565a1b965dc91ab5171e18b'
  file: MyExchange.sol
  lines:
  - 16
  - 17
  has: address public immutable operator;
  says: the operator is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: op-val
  call: '0x0af97009a925a77fc565a1b965dc91ab5171e18b'
  fn: operator()(address)
  args: []
  is: '0xA31c3100FE687A85979427b1eb8379ab85Fcd6af'
  says: the operator is 0xA31c3100FE687A85979427b1eb8379ab85Fcd6af at the block
  for:
  - evidence-3
- id: rec
  source: '0x0af97009a925a77fc565a1b965dc91ab5171e18b'
  file: MyExchange.sol
  line: 118
  has: return ecrecover(digest, v, r, s);
  says: _recover calls ecrecover directly
  for:
  - evidence-1
  - evidence-2
  - what
- id: cmp
  source: '0x0af97009a925a77fc565a1b965dc91ab5171e18b'
  file: MyExchange.sol
  line: 84
  has: if (signer == address(0) || signer != o.AIRDROPRECEIVER) revert BadSignature();
  says: the recovered signer must equal the order's AIRDROPRECEIVER
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x0af97009a925a77fc565a1b965dc91ab5171e18b'
  file: MyExchange.sol
  line: 87
  has: _safeTransferFrom(o.HAVETOKEN, signer, receiver, o.AMOUNT);
  says: execute pulls the signer's tokens to the receiver
  for:
  - evidence-3
  - what
- id: "pays"
  source: "0x0af97009a925a77fc565a1b965dc91ab5171e18b"
  file: "MyExchange.sol"
  line: 87
  has: "_safeTransferFrom(o.HAVETOKEN, signer, receiver, o.AMOUNT);"
  says: "the user's tokens go to the receiver set at deployment"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0af97009, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MyExchange, verified source: users sign trade orders; execute requires msg.sender == operator (an
    immutable), recovers the user with ecrecover and requires it to equal o.AIRDROPRECEIVER, then transfers the
    user''s tokens by safeTransferFrom. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: only the immutable
    operator sends execute, so a user whose account takes real code cannot vouch and loses the order; tokens stay
    in its wallet. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires the immutable operator as caller and requires ecrecover to equal o.AIRDROPRECEIVER; checks pass."
  claims: "b4eac81bde12e3e5af092875078ce971d256f1c79149b4bd3c1b9437f2ca645a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator sends the call and its side is paid the tokens, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The operator sends the call and its side is paid the tokens, so by the sender ruling it can call the user's wallet first: covered."
  claims: "53b8d78fb8068dc0034310a77e897621f371bed43d6c0bf090e16ecf6ceeb236"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exec shows only the operator sends and pays shows the user's tokens go to the receiver set at deployment, so the sender's side is paid: covered"
  claims: "53b8d78fb8068dc0034310a77e897621f371bed43d6c0bf090e16ecf6ceeb236"
related: []
---

## What happens

Users sign trade orders that pull their USDC or DAI; execute must recover the user with ecrecover. The operator sends the call and its side is paid the tokens, so it loses if the signature fails and can call the user's wallet first, which vouches.

## Evidence

- [execute](https://etherscan.io/address/0x0af97009a925a77fc565a1b965dc91ab5171e18b#code) requires msg.sender to be the immutable operator and calls _recover on the signature.
- [_recover](https://etherscan.io/address/0x0af97009a925a77fc565a1b965dc91ab5171e18b#code) returns ecrecover(digest, v, r, s) and execute requires it to equal AIRDROPRECEIVER.
- [execute](https://etherscan.io/address/0x0af97009a925a77fc565a1b965dc91ab5171e18b#code) pulls the user's tokens by transferFrom; the operator is 0xA31c3100FE687A85979427b1eb8379ab85Fcd6af at the block.

## Reviewer notes

### Mechanism

execute starts with if (msg.sender != operator) revert NotOperator(); operator is immutable and equals 0xA31c3100FE687A85979427b1eb8379ab85Fcd6af at the block. It checks the deadline and allowed tokens, computes the EIP-712 digest, rejects a used digest, recovers signer = _recover(digest, signature) (which calls ecrecover), and reverts unless signer == o.AIRDROPRECEIVER. It then transfers the order's USDC or DAI amounts from the signer to receiver by transferFrom. The operator sends the call and its side is paid the tokens, so it loses by a failure and can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the user: execute requires msg.sender == operator.
- Ruled out: Tokens stay in the user's wallet under allowance and move only when execute passes.
- Ruled out: State at the block: an unused digest before its deadline is open to the operator.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
