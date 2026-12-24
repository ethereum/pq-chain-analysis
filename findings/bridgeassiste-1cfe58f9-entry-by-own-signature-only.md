---
id: bridgeassiste-1cfe58f9-entry-by-own-signature-only
format: 2
title: EQO bridge users must bridge in before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  name: BridgeAssistE
  code: verified
  code_url: https://etherscan.io/address/0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a51e8ab211c09ca612a97038cd00c131fef0dbe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to bridge before their accounts take real code; this contract cannot change, so a new one must
  accept them.
evidence_level: source
checks:
- id: recover
  source: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  file: BridgeAssistE.sol
  line: 102
  has: return signer == ecrecover(hashBridge(_amount, _nonce), sigV, sigR, sigS);
  says: verify accepts the signature only if it recovers to the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: collect
  source: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  file: BridgeAssistE.sol
  lines:
  - 75
  - 77
  has: require(verify(_sender, _amount, _nonce, sigR, sigS, sigV ), "Wrong Metamask sign!");
  says: collect pulls the user's tokens into the bridge only after verify passes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: restricted
  source: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  file: BridgeAssistE.sol
  line: 55
  has: require(msg.sender == owner, "This function is restricted to owner");
  says: restricted functions, collect among them, can be called only by the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-upgrade
  selector: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: owner
  call: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  fn: owner()(address)
  is: '0x8a51e8ab211c09ca612a97038cd00c131fef0dbe'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x8a51e8ab211c09ca612a97038cd00c131fef0dbe'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x8a51e8ab211c09ca612a97038cd00c131fef0dbe'
  is: 20
  says: the owner key has sent 20 transactions
  for:
  - evidence-2
  - what
- id: token
  call: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  fn: TKN()(address)
  is: '0x46e9fe43470fafd690100c86037f9e566e24d480'
  says: the bridged token is EQO at 0x46e9fe43
  for:
  - what
- id: token-name
  call: '0x46e9fe43470fafd690100c86037f9e566e24d480'
  fn: symbol()(string)
  is: EQO
  says: the token's symbol is EQO
  for:
  - notes
- id: held
  call: '0x46e9fe43470fafd690100c86037f9e566e24d480'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  is: '3893895493512605206478'
  says: the bridge holds 3,893.9 EQO at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  is: '0'
  says: the bridge holds no ETH
  for:
  - notes
- id: dispense
  source: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  file: BridgeAssistE.sol
  lines:
  - 83
  - 84
  has: function dispense(address _sender, uint256 _amount) public restricted returns (bool success) {
  says: the owner sends tokens out with dispense, without a signature
  for:
  - notes
- id: owner-nonce-before
  nonce: '0x8a51e8ab211c09ca612a97038cd00c131fef0dbe'
  at: 20135021
  is: 19
  says: the owner had sent 19 transactions just before block 20,135,022
  for:
  - what
- id: owner-nonce-last
  nonce: '0x8a51e8ab211c09ca612a97038cd00c131fef0dbe'
  at: 20135022
  is: 20
  says: the owner's 20th and last transaction is in block 20,135,022 (2024-06-20)
  for:
  - what
- id: collect-line
  source: '0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8'
  file: BridgeAssistE.sol
  line: 77
  has: require(TKN.transferFrom(_sender, address(this), _amount)
  says: collect moves the user's tokens into the bridge and pays the owner nothing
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
- who: r-1cfe58f9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed/what-3/justification/pattern: the owner who sends collect can call the user''s wallet
    first in the same transaction (7702 batch, or a batching owner contract via transferOwnership), so the vouch
    covers it; the card belongs with the fixed PQ-21 cards; facts: the owner, the only caller of collect, has sent
    no transaction since block 20,135,022 (2024-06-20); the notice must state that the bridge has been dormant since
    then (the card was edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeAssistE takes a user''s EQO in only when the owner calls collect with that user''s own ECDSA
    signature (check restricted, line 55); nothing the user holds is locked; about 3,893.9 unpriced EQO held, whose
    not established, and the owner can send it out with dispense. The owner, the only sender of collect, has sent
    nothing since block 20,135,022 (2024-06-20; checks owner-nonce-before, owner-nonce-last, owner-nonce). PQ-21
    INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the
    user who loses is the signer and the owner sends the checking call; the author''s third-party became no-vouch
    under that rule. The refuter objected that the owner''s transaction can call the user''s wallet first (covered);
    the interim rule decides against that until the owner rules (#3673). Corrected after the refuter: the dormancy
    is now stated with checks.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. BridgeAssistE takes a user's EQO in only when the owner calls collect with that user's own ECDSA signature (check restricted, line 55); nothing the user holds is locked; about 3,893.9 unpriced EQO held, whose not established, and the owner can send it out with dispense. The owner, the only sender of collect, has sent nothing since block 20,135,022 (2024-06-20; checks owner-nonce-before, owner-nonce-last, owner-nonce). PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the user who loses is the signer and the owner sends the checking call; the author's third-party became no-vouch under that rule. The refuter objected that the owner's transaction can call the user's wallet first (covered); the interim rule decides against that until the owner rules (#3673). Corrected after the refuter: the dormancy is now stated with checks."
  claims: "92a62c24f82a78a16c6b33e3ab6731de920e4a9431046a22a59b275d11e7ace0"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "cc7dd7c4912d9a2d5f59c1e7d0d809a4f72d7d125548572aabba460fee4170aa"
related: []
---

## What happens

This EQO bridge takes a user's tokens only when its owner submits the user's ECDSA signature. The owner sends collect and earns nothing, so a user whose account takes real code cannot vouch. The owner has sent nothing since June 2024.

## Evidence

- [collect](https://etherscan.io/address/0x1cfe58f9dc718a3fc101c22c017811e7e59b20d8#code) is owner-only and pulls a user's tokens only if the signature recovers to that user.
- [The owner](https://etherscan.io/address/0x8a51e8ab211c09ca612a97038cd00c131fef0dbe) is an account without code that has sent 20 transactions.

## Reviewer notes

### Mechanism

collect (lines 75-81) is restricted to the stored owner (lines 54-57). It calls verify (lines 100-103), which requires the nonce stored for _sender and compares _sender with ecrecover of the EIP-712 hash of (amount, nonce); only on a match does it transferFrom _sender into the bridge, bump the nonce and emit Collect. No other function takes tokens in: dispense (lines 83-87) only sends tokens out on the owner's call, transferOwnership changes the owner, the rest are views. Under EIP-8151 a user whose account has real code recovers nothing, so collect reverts with Wrong Metamask sign! and that user cannot bridge in; its tokens stay in its own wallet. The owner sends the call and earns nothing (collect moves the user's tokens into the bridge and pays the owner nothing (checks restricted, collect-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. At the block the contract holds 3,893.9 EQO (EQUOS Origin, unpriced) and no ETH; the owner can send them out with dispense. The bridge is dormant: the owner, the only sender of collect and dispense, has sent nothing since block 20,135,022 (2024-06-20); its nonce is 20 there and at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for users with code: verify has none (lines 100-103).
- Ruled out: a direct deposit: no function other than collect pulls tokens in; a plain token transfer to the contract is not recorded by it.
- Ruled out: a signature relied on before it is checked: on this chain the signature is checked only in collect, in the same call that pulls the tokens; the code shows no earlier step that relies on it.
- Ruled out: funds locked by migration: the user's tokens stay in its own wallet until collect succeeds, and the owner moves what the bridge holds with dispense, which takes no signature.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all remaining gas.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
