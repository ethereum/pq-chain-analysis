---
id: cnhctoken-9293c7b4-signed-shortcut-lost
format: 2
title: CNHC holders with real code transfer by signature only through a vouching wallet
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the router sends and earns the 60 CNHC fee, so it calls the wallet first."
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
action: Call a holder's wallet to vouch before sending its signed transfer; a holder can still transfer directly.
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
  says: the holder pays the router fee to tx.origin, which is the router when it sends the transaction
  for:
  - justification
  - what
- id: fee-rate
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: routerFee()(uint256)
  args: []
  is: '60000000'
  says: the router fee is 60,000,000 base units (60 CNHC at 6 decimals) at the block
  for:
  - justification
  - what
- id: fee-decimals
  call: '0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0'
  fn: decimals()(uint8)
  args: []
  is: '6'
  says: the token has 6 decimals
  for:
  - justification
- id: router-eoa
  code: '0xd7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  is: empty
  says: the registered router has no code, so its transactions set tx.origin to itself
  for:
  - justification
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
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the router sends the call and earns the 60 CNHC router fee at the block, so it can call the holder's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the router sends and earns the 60 CNHC fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "a8308385da432079f50d40dfab7e88df34b89fb21ddba5dc8f369fb5918b876b"
related: []
---

## What happens

CNHC lets a holder sign a token transfer that a registered router sends for a 60 CNHC fee. The router sends the call and earns that fee, so it can call the holder's wallet first; the wallet vouches for the signature. The path is open; direct transfers still work.

## Evidence

- [transferFromByRouterEach](https://etherscan.io/address/0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0#code) moves tokens only when the address recovered from the signature is the holder named in the call.
- [transferFromByRouter](https://etherscan.io/address/0x9293c7b4b4fb90fb3ee76f7c6189aa841e57e5c0#code) refuses any sender that is not a registered router.
- [A router's call in February 2021](https://etherscan.io/tx/0x6de265294296c0b3919462f32e8634ac86ec7c62a8333cfd15ec275a157f7587) moved one holder's CNHC twice, each time with a 60 CNHC fee to the router.

## Reviewer notes

### Mechanism

transferFromByRouter (CNHCToken.sol 197-211, onlyRouter) loops over the transfers and calls transferFromByRouterEach (ERC20WithFeeAndRouter.sol 102-106, also onlyRouter), which calls ecrecover through getVerifySignatureResult (124-126) and compares the result with _from, the holder named in the call. A mismatch has no else branch: the transfer is skipped and the call does not revert. On a match _transferFromByRouter (108-121) moves _from's tokens to _to and routerFee to tx.origin. Once the holder's account has real code, ecrecover returns the zero address, which is not _from. An EIP-7702 delegation still recovers. The sender must be a registered router; the router sends the call and earns the 60 CNHC router fee at the block (routerFee() is 60,000,000 at 6 decimals, and tx.origin is the router when it sends; checks fee-rate, fee-decimals, router-fee, router-eoa), so it loses the fee if the signature fails and can call the holder's wallet first; covered by the amended EIP-8151. A holder that is itself a router can send the call and vouch. Without a signature the holder can call transfer (CNHCToken.sol 58-66), or approve a spender. The code cannot be upgraded in place; the owner can add or remove routers, and can call deprecate, which forwards calls to a successor token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: getVerifySignatureResult only calls ecrecover (lines 124-126).
- Ruled out: a closed path: at the block the token is neither paused nor deprecated, and one account is shown to be a registered router. The code emits no event when a router is added, so other routers may exist and are not listed here.
- Ruled out: another party that relies on the signature later: the transfer and the router's fee are settled in the same call that checks it.
- Ruled out: other batch functions as signed paths: transferFromByBatch spends an allowance and checks no signature. The cited transaction is a transferFromByRouter call (selector 0xb8464760).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a replay as evidence: the dossier lists none for this contract, so the card rests on the verified source.
- Covered by the amended text: the router sends and earns the 60 CNHC fee at the block (checks fee-rate, router-fee, router-eoa).
- Ruled out: a holder that is itself a router: the known router holds 120 CNHC and could send its own signed transfer and vouch in it; the card is about the others.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the router sends and earns the 60 CNHC fee, so it calls the holder's wallet first; covered by the amended text, moves to fixed/.
