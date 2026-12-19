---
id: claimtoken-25d0d42a-sender-gas-limits
format: 2
title: PAXG claims with gas limits set before EIP-8151 can run out of gas
status: candidate
severity: LOW
justification: Claims whose limit was estimated before activation can run out of gas; the user sending each claim
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  name: ClaimToken
  code: verified
  code_url: https://etherscan.io/address/0x25d0d42aa7125a2daba83721db7684d09b3b327d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92fdb80697375244631ce69af3eb1e5f10dbd824'
value:
  usd: 12
  whose: operator
  basis: held
activity:
  txs_90d: 833
impact: liveness
action: Estimate claimToken gas limits again after EIP-8151 activates, and resend any claim that ran out of gas.
evidence_level: executed
checks:
- id: entry
  source: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  file: ClaimToken.sol
  lines:
  - 550
  - 565
  has: function claimToken(
  says: claimToken is external and checks the claim's signature for msg.sender
  for:
  - action
  - what
- id: rec
  source: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  file: ClaimToken.sol
  line: 71
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with plain ecrecover, no gas amount in code
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  file: ClaimToken.sol
  lines:
  - 616
  - 619
  has: ECDSA.recover(ethSignedMessageHash, signature) == signer,
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: pay
  source: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  file: ClaimToken.sol
  lines:
  - 584
  - 585
  has: token.transfer(msg.sender, amount);
  says: a valid claim sends the token to the caller and marks the id used
  for:
  - evidence-1
  - what
- id: id-after
  source: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  file: ClaimToken.sol
  line: 585
  has: ids[id] = true;
  says: the id is marked used only at the end of a claim that succeeds, so a reverted claim can be resent
  for:
  - action
- id: withdraw
  source: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  file: ClaimToken.sol
  lines:
  - 629
  - 632
  has: function withdrawTokens(IERC20 token) public onlyOwner {
  says: the owner can withdraw the contract's whole token balance at any time
  for:
  - whose
- id: signer
  call: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  fn: signer()(address)
  is: '0xcabbd661ee99bd943d8ca2a9c53358f883bdf70f'
  says: the signer is set at the block
  for:
  - what
- id: pax
  call: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  fn: PaxAddress()(address)
  is: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  says: the token it pays is PAXG
  for:
  - what
- id: owner
  call: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  fn: owner()(address)
  is: '0x92fdb80697375244631ce69af3eb1e5f10dbd824'
  says: the owner at the block
  for:
  - whose
- id: owner-nonce
  nonce: '0x92fdb80697375244631ce69af3eb1e5f10dbd824'
  min: 1
  says: the owner key has sent transactions and is live
  for:
  - whose
- id: tx
  tx: '0x28217c6a4fc94189a174434b2533e422f4b87cefef72f7fd2cc45a5c62190f34'
  to: '0x25d0d42aa7125a2daba83721db7684d09b3b327d'
  ok: true
  says: a real claim sent directly to this contract succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x773ad326441642c4b6651542de35dc16ced6be1a'
  is: empty
  says: the claim's sender, who received the PAXG, has no code and set its own gas limit
  for:
  - evidence-2
  - justification
- id: today
  replay: '0x28217c6a4fc94189a174434b2533e422f4b87cefef72f7fd2cc45a5c62190f34'
  run: today
  ok: true
  says: the claim passes when replayed under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: fail
  replay: '0x28217c6a4fc94189a174434b2533e422f4b87cefef72f7fd2cc45a5c62190f34'
  run: eip8151
  ok: false
  says: the same claim runs out of gas under EIP-8151 with its sender's limit
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25d0d42a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ClaimToken: claimToken checks the signer with plain ecrecover forwarding all gas; the cited claim
    0x28217c (93,214 limit, 949 spare) runs out of gas under EIP-8151 at its sender''s limit, while a claim with
    a normal limit passes. LOW PQ-18, kept a candidate (no eip8151_more_gas replay). The signer''s notice is the
    separate confirmed card claimtoken-25d0d42a-rotate-signer-before-migrating. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec and cmp (ClaimToken.sol:71, 616-619) use plain ecrecover with no gas amount; the tx check and the dossier's replays show the claim fails only on its limit"
  claims: "774739516a4b6f1ab48e65b7f2eda04bb54de340b3531205e8c0451e9a28d470"
related: []
---

## What happens

This contract pays PAXG to a user who sends a claim signed by its signer key, recovered with ecrecover and given all remaining gas. A real claim that set its limit 949 gas above what it used runs out of gas when replayed under EIP-8151.

## Evidence

- [claimToken](https://etherscan.io/address/0x25d0d42aa7125a2daba83721db7684d09b3b327d#code) checks the signer's signature with plain ecrecover, no gas amount in code, then sends PAXG to the caller.
- [A real claim](https://etherscan.io/tx/0x28217c6a4fc94189a174434b2533e422f4b87cefef72f7fd2cc45a5c62190f34) set a 93,214 gas limit and used 92,265; replayed under EIP-8151 it runs out of gas.

## Reviewer notes

### Mechanism

claimToken (lines 550-589) is open to any caller: it builds the hash of PaxAddress, msg.sender, id, amount and expiredAt, and verifyClaimTokenSignature (598-620) requires ECDSA.recover of its eth-signed form to equal the stored signer (617). The library calls Solidity's plain ecrecover (line 71), which forwards all remaining gas to the precompile; no gas amount is fixed in code. After the id, expiry and balance checks it transfers PAXG (PaxAddress 0x4580...af78 at the block) to msg.sender (584) and marks the id used (585), so a claim that runs out of gas reverts whole and its id stays unused; it can be resent while its signature has not expired. The users who receive the tokens send their own claims and set their own limits: 0x28217c... from 0x773a...be1a (no code) set 93,214 and used 92,265, and the replay under EIP-8151 runs out of gas at 93,214. Another claim, 0xe3ecf8..., passes under EIP-8151 using 112,465 instead of 109,365, 3,100 more, because its sender left more spare gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: line 71 is Solidity's plain ecrecover, which forwards all remaining gas.
- Ruled out: a bundled step checking the same signer: 0x28217c... calls this contract directly and its receipt logs only the PAXG transfer and this contract's TokenClaimed event.
- Ruled out: a dormant path: signer() is set to 0xcabb...f70f at the block and 116 claims recovered it in the two weeks to block 26,434,986.
- Ruled out: the signer key's migration notice (the owner 0x92fd...d824, nonce 23, can replace it with setSigner, lines 591-594) is a separate issue and is not folded into this card.
- Ruled out: other addresses: the study lists this address as the only one running this code.

### Questions

- A replay of 0x28217c6a4fc94189a174434b2533e422f4b87cefef72f7fd2cc45a5c62190f34 under eip8151_more_gas would show that more gas fixes it and how much more it uses; the dossier holds none, so that rests on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
