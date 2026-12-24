---
id: router-fad9ad06-entry-by-own-signature-only
format: 2
title: Router users cannot bridge by signature once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the deployer relayer sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  name: router
  project: camerton
  code: verified
  code_url: https://etherscan.io/address/0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to finish their signed transfers before their account takes real code; the deployer's account
  sends them.
evidence_level: source
checks:
- id: recover
  source: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  file: router.sol
  lines:
  - 1086
  - 1096
  has: ))).recover(signature);
  says: verify recovers the signer of the transfer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  file: router.sol
  line: 1098
  has: return _nonces[ct.sender] == ct.nonce && signer == ct.sender;
  says: the recovered signer must equal the user named in the transfer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: need
  source: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  file: router.sol
  line: 1110
  has: require(verify(ct, signature), "Signature does not match");
  says: the transfer reverts when the signature does not match
  for:
  - what
- id: gate
  source: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  file: router.sol
  line: 1108
  has: require(_relayersWhitelist[msg.sender], "Sender is not whitelisted");
  says: the caller must be on the relayer list
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: ctor
  source: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  file: router.sol
  line: 1081
  has: _relayersWhitelist[msg.sender] = true;
  says: the constructor puts the deployer on the relayer list, the one write to that list in the source
  for:
  - evidence-2
  - what
- id: listed
  call: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  fn: isRelayerWhitelisted(address)(bool)
  args:
  - '0x693f7243e7577a3845364f23d856349f15571856'
  is: true
  says: the deployer's account is on the relayer list
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: refused
  call: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  data: '0x1dd0c2e1000000000000000000000000693f7243e7577a3845364f23d856349f15571856000000000000000000000000693f7243e7577a3845364f23d856349f15571856000000000000000000000000693f7243e7577a3845364f23d856349f15571856000000000000000000000000693f7243e7577a3845364f23d856349f1557185600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000260000000000000000000000000693f7243e7577a3845364f23d856349f15571856000000000000000000000000693f7243e7577a3845364f23d856349f155718560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Sender is not whitelisted
  says: a call from another address is refused before the signature is read
  from: '0x000000000000000000000000000000000000dead'
  for:
  - evidence-2
  - what
- id: pull
  source: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  file: router.sol
  lines:
  - 1118
  - 1123
  has: ct.amountFromSender));
  says: transferFrom moves the user's tokens to the router, not to the caller
  for:
  - what
  - whose
  - justification

- id: bridge
  source: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  file: router.sol
  line: 1127
  has: 'ct.bridge.call{value: amount}(callDataBridge);'
  says: the function then calls the bridge; it has no payment to the caller
  for:
  - what
  - justification

- id: left
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  at: 18406015
  is: 0
  says: the router kept no USDC after the successful transfer
  for:
  - what
- id: used
  tx: '0x0fa2ca14e8dd2448a9a41eef8af329f4050c3309c62fd7454e6f0cd03086cafb'
  to: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  ok: true
  says: the transfer succeeded
  for:
  - evidence-3
- id: before
  call: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  fn: getNonce(address)(uint256)
  args:
  - '0x693f7243e7577a3845364f23d856349f15571856'
  at: 18406014
  is: 0
  says: the deployer's account had no completed transfer before that block
  for:
  - evidence-3
- id: after
  call: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  fn: getNonce(address)(uint256)
  args:
  - '0x693f7243e7577a3845364f23d856349f15571856'
  at: 18406015
  is: 1
  says: that block's transfer named the deployer's account as the user
  for:
  - evidence-3
- id: name
  call: '0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf'
  fn: name()(string)
  is: Camerton
  says: the contract gives Camerton as its protocol name
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fad9ad06, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''loses the transfer'' is wrong: the call reverts before any token moves, and the user
    can still deposit in the bridge directly. Say that the user loses the relayed route and keeps the tokens.; what-3
    and justification: ''cannot vouch'' is too strong: the deployer''s account can batch, and could run the user''s
    wallet first. Say that the user cannot make the deployer''s transaction call its wallet first. unfixed: no-vouch
    stays.; evidence-3: the checks show that the transaction succeeded, not t (the card was edited after this answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: router: only the deployer''s account may send crossChainTransfer, which recovers the user''s
    signature. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The path is live. Refuter
    disagreed on wording only; corrected: a failed call moves no token, and the user cannot make the sender vouch
    for it.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: router: only the deployer's account may send crossChainTransfer, which recovers the user's signature. PQ-21 INFORMATIONAL, liveness, unfixed no-v"
  claims: "23c2a8ec5d058af87423ecd610f88dcb00a5662f9b4bfb5e6da7b6931518bc80"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the deployer relayer sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "5ec28e019561587d80c938858b6d56e15573388d2eb662fce801f758b40cdd71"
related: []
---

## What happens

A user signs a cross-chain token transfer, and the router accepts it when ECDSA recovers that user. The deployer's account is the one allowed sender and the function pays it no fee, so the user cannot make the sender vouch. Another user's signed transfers revert.

## Evidence

- [verify](https://etherscan.io/address/0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf#code) recovers the signer with ECDSA and requires it to equal the sender named in the transfer.
- [crossChainTransfer](https://etherscan.io/address/0xfad9ad06b75b982d2f2acf91c6b7fc26515e56bf#code) refuses callers off the relayer list; the constructor puts the deployer on it.
- [This transaction](https://etherscan.io/tx/0x0fa2ca14e8dd2448a9a41eef8af329f4050c3309c62fd7454e6f0cd03086cafb) succeeded, with the deployer's account as both user and sender.

## Reviewer notes

### Mechanism

crossChainTransfer (lines 1101-1131) requires _relayersWhitelist[msg.sender], then verify(ct, signature), which recovers the EIP-712 signer and compares it with ct.sender. It raises that user's nonce, runs an optional token permit, pulls ct.amountFromSender from the user into the router with transferFrom, and calls ct.bridge with calldata and ETH chosen by the sender. The constructor (line 1081) is the one place that writes the relayer list, so the deployer's account is the one possible sender. The function sends nothing to msg.sender: the tokens go to the router, then to the bridge; the sender spends gas and the bridge's ETH fee. ETH that reaches the router is forwarded to the owner, the same account (line 1158), so a fee refund would return to it. The path is open at the block: the deployer is on the list and there is no pause. The deployer's account holds an EIP-7702 delegation, not real code. When another user's signature stops counting, the call reverts before any token moves; the user can still use the bridge directly. The delegated sender could batch a call to the user's wallet first, but the user cannot make it do so. The deployer relayer sends the call and earns nothing (crossChainTransfer sends the tokens to the bridge and pays the caller nothing (checks gate, ctor, bridge)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify calls ECDSA recover alone (lines 1084-1099).
- Ruled out: a direct call by the user: the whitelist check comes first, and no function adds a relayer (lines 1077-1160). The deployer's account is the exception: it can sign and send its own transfer.
- Ruled out: a sender who gains from success: no payment to msg.sender in the function; after the one successful transfer the router kept no USDC.
- Ruled out: locked funds: the tokens stay in the user's wallet until the call that moves them.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
