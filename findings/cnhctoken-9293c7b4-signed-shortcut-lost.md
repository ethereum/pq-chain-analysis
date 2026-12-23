---
id: cnhctoken-9293c7b4-signed-shortcut-lost
format: 2
title: CNHC holders who are not routers lose signed transfers once they have code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a direct transfer by the holder stays open.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  name: CNHCToken
  code: verified
  code_url: https://etherscan.io/address/0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8e71e5b78113adca7fb5f61992cdc80f8abdfae'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders to switch from router-sent signed transfers to direct transfers before their accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  file: ERC20WithFeeAndRouter.sol
  line: 125
  has: return ecrecover(getSha3Result(_from,_to,_value), _v, _r, _s);
  says: the signer is recovered with ecrecover and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  file: ERC20WithFeeAndRouter.sol
  lines:
  - 102
  - 106
  has: if(getVerifySignatureResult(_from,_to,_value, _r, _s, _v) == _from){
  says: the transfer happens only when the recovered address is the named holder; there is no else branch, so a
    mismatch is skipped
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  file: ERC20WithFeeAndRouter.sol
  lines:
  - 133
  - 136
  has: 'require(_routers[msg.sender], ''ERC20WithFeeAndRouter: caller is not the router'');'
  says: onlyRouter refuses every sender that is not a registered router
  for:
  - action
  - evidence-2
  - what
- id: batch
  source: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  file: CNHCToken.sol
  line: 197
  has: uint8[] memory _v) public onlyRouter{
  says: transferFromByRouter carries the onlyRouter modifier
  for:
  - evidence-2
- id: move
  source: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  file: ERC20WithFeeAndRouter.sol
  lines:
  - 108
  - 121
  has: _transfer(_from, _to, sendAmount);
  says: the tokens moved are the named holder's
  for:
  - what
  - whose
- id: router-fee
  source: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  file: ERC20WithFeeAndRouter.sol
  lines:
  - 117
  - 119
  has: _transfer(_from,tx.origin,routerFee);
  says: the holder pays the router fee to the account that sent the transaction
  for:
  - what
- id: direct
  source: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  file: CNHCToken.sol
  lines:
  - 58
  - 66
  has: return super.transfer(recipient, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: direct-works
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000000
  from: '0x67f27b01992f83958cdab233138542c552346b00'
  is: true
  says: the holder of the cited transaction can move 1 CNHC by a direct transfer at the block
  for:
  - action
  - justification
  - what
- id: holder
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67f27b01992f83958cdab233138542c552346b00'
  is: 1408379400
  says: the holder of the cited transaction still holds 1,408.3794 CNHC at the block
  for:
  - whose
- id: not-router
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: isRouter(address)(bool)
  args:
  - '0x67f27b01992f83958cdab233138542c552346b00'
  is: false
  says: that holder is not a registered router
  for:
  - what
- id: holder-refused
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: transferFromByRouter(address[],address[],uint256[],bytes32[],bytes32[],uint8[])
  args:
  - []
  - []
  - []
  - []
  - []
  - []
  from: '0x67f27b01992f83958cdab233138542c552346b00'
  reverts_with: caller is not the router
  says: the same holder is refused when it calls the signed path itself
  for:
  - evidence-2
  - what
- id: router
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: isRouter(address)(bool)
  args:
  - '0xd7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  is: true
  says: this account is a registered router at the block
  for:
  - what
- id: unpaused
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: current
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: deprecated()(bool)
  is: false
  says: the token has not been replaced by a successor at the block
  for:
  - what
- id: used
  tx: '0x6de265294296c0b3919462f32e8634ac86ec7c62a8333cfd15ec275a157f7587'
  to: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  ok: true
  says: a transferFromByRouter call sent by the router on 2021-02-09 succeeded
  for:
  - evidence-3
- id: used-logs
  logs: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000067f27b01992f83958cdab233138542c552346b00'
  from: 11819708
  to: 11819708
  count: 4
  says: 'four transfers left the one holder in that block: two payments and two router fees'
  for:
  - evidence-3
- id: used-fee
  logs: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000067f27b01992f83958cdab233138542c552346b00'
  - '0x000000000000000000000000d7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  from: 11819708
  to: 11819708
  count: 2
  has: 0000000000000000000000000000000000000000000000000000000003938700
  says: two of them paid 60 CNHC each to the router
  for:
  - evidence-3
- id: router-registered
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: isRouter(address)(bool)
  args:
  - '0xd7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  is: true
  says: the cited router is registered at the block
  for:
  - what
- id: router-holds
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  is: 120000000
  says: that router itself holds 120 CNHC at the block, so it is also a holder
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9293c7b4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: too broad. Router 0xd7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0 is registered and holds
    120 CNHC, so it can send its own signed transfer and vouch in it. Say: Only a router can send the call, so a
    holder who is not a router cannot vouch in it. Back it with isRouter and balanceOf of that router.; title: same
    limit. Say for example: CNHC holders who are not routers lose signed transfers once they have code (the card
    was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CNHC: a holder signs a transfer, only a registered router sends it, and transfer does the same directly:
    PQ-19, INFORMATIONAL, liveness, no-vouch for holders who are not routers. The path is open. Mine after the refuter''s
    objection: the known router holds CNHC itself and can send its own signed transfer, so the title and the sentence
    on vouching speak of the others.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. CNHC: a holder signs a transfer, only a registered router sends it, and transfer does the same directly: PQ-19, INFORMATIONAL, liveness, no-vouch for h"
  claims: "cd60119d18152688edada59001e98db414371ed504a393c8ad6adb157b8c4830"
related: []
---

## What happens

CNHC lets a holder sign a token transfer that a registered router sends for a fee. If the holder's account has real code, the signature no longer matches and the transfer is skipped. Only routers can send it, so other holders cannot vouch. The path is open; direct transfers still work.

## Evidence

- [transferFromByRouterEach](https://etherscan.io/address/0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0#code) moves tokens only when the address recovered from the signature is the holder named in the call.
- [transferFromByRouter](https://etherscan.io/address/0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0#code) refuses any sender that is not a registered router.
- [A router's call in February 2021](https://etherscan.io/tx/0x6de265294296c0b3919462f32e8634ac86ec7c62a8333cfd15ec275a157f7587) moved one holder's CNHC twice, each time with a 60 CNHC fee to the router.

## Reviewer notes

### Mechanism

transferFromByRouter (CNHCToken.sol 197-211, onlyRouter) loops over the transfers and calls transferFromByRouterEach (ERC20WithFeeAndRouter.sol 102-106, also onlyRouter), which calls ecrecover through getVerifySignatureResult (124-126) and compares the result with _from, the holder named in the call. A mismatch has no else branch: the transfer is skipped and the call does not revert. On a match _transferFromByRouter (108-121) moves _from's tokens to _to and routerFee to tx.origin. Once the holder's account has real code, ecrecover returns the zero address, which is not _from. An EIP-7702 delegation still recovers. The signer is the one who loses, and the sender must be a router, so a holder that is not a router cannot run its own code first in that transaction: no-vouch. A holder that is itself a router can send the call and vouch. Without a signature the holder can call transfer (CNHCToken.sol 58-66), or approve a spender. The code cannot be upgraded in place; the owner can add or remove routers, and can call deprecate, which forwards calls to a successor token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: getVerifySignatureResult only calls ecrecover (lines 124-126).
- Ruled out: a closed path: at the block the token is neither paused nor deprecated, and one account is shown to be a registered router. The code emits no event when a router is added, so other routers may exist and are not listed here.
- Ruled out: another party that relies on the signature later: the transfer and the router's fee are settled in the same call that checks it.
- Ruled out: other batch functions as signed paths: transferFromByBatch spends an allowance and checks no signature. The cited transaction is a transferFromByRouter call (selector 0xb8464760).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a replay as evidence: the dossier lists none for this contract, so the card rests on the verified source.
- Ruled out: a holder that is itself a router: the known router holds 120 CNHC and could send its own signed transfer and vouch in it; the card is about the others.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
