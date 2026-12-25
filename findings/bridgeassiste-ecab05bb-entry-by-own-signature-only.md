---
id: bridgeassiste-ecab05bb-entry-by-own-signature-only
format: 2
title: LIME bridge users must bridge in before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecab05bb8215023796bda1a33514c44a6b80777d'
  name: BridgeAssistE
  code: verified
  code_url: https://etherscan.io/address/0xecab05bb8215023796bda1a33514c44a6b80777d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e02f3335e2191130684447418a6c76baf460aa6'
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
  source: '0xecab05bb8215023796bda1a33514c44a6b80777d'
  file: BridgeAssistE.sol
  line: 102
  has: return signer == ecrecover(hashBridge(_amount, _nonce), sigV, sigR, sigS);
  says: verify accepts the signature only if it recovers to the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: collect
  source: '0xecab05bb8215023796bda1a33514c44a6b80777d'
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
  source: '0xecab05bb8215023796bda1a33514c44a6b80777d'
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
  selector: '0xecab05bb8215023796bda1a33514c44a6b80777d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: owner
  call: '0xecab05bb8215023796bda1a33514c44a6b80777d'
  fn: owner()(address)
  is: '0x7e02f3335e2191130684447418a6c76baf460aa6'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x7e02f3335e2191130684447418a6c76baf460aa6'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x7e02f3335e2191130684447418a6c76baf460aa6'
  is: 222
  says: the owner key has sent 222 transactions by the block
  for:
  - evidence-2
  - what
- id: owner-nonce-earlier
  nonce: '0x7e02f3335e2191130684447418a6c76baf460aa6'
  at: 25000000
  is: 222
  says: the owner had already sent all 222 transactions by block 25,000,000
  for:
  - evidence-2
  - what
- id: token
  call: '0xecab05bb8215023796bda1a33514c44a6b80777d'
  fn: TKN()(address)
  is: '0x9d0b65a76274645b29e4cc41b8f23081fa09f4a3'
  says: the bridged token is at 0x9d0b65a7
  for:
  - what
- id: token-name
  call: '0x9d0b65a76274645b29e4cc41b8f23081fa09f4a3'
  fn: symbol()(string)
  is: LIME
  says: the token's symbol is LIME
  for:
  - what
- id: held
  call: '0x9d0b65a76274645b29e4cc41b8f23081fa09f4a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xecab05bb8215023796bda1a33514c44a6b80777d'
  is: '731537720116206743'
  says: the bridge holds 731537720116206743 base units of LIME at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xecab05bb8215023796bda1a33514c44a6b80777d'
  is: '0'
  says: the bridge holds no ETH
  for:
  - notes
- id: dispense
  source: '0xecab05bb8215023796bda1a33514c44a6b80777d'
  file: BridgeAssistE.sol
  lines:
  - 83
  - 84
  has: function dispense(address _sender, uint256 _amount) public restricted returns (bool success) {
  says: the owner sends tokens out with dispense, without a signature
  for:
  - notes
- id: collect-line
  source: '0xecab05bb8215023796bda1a33514c44a6b80777d'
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
- who: r-ecab05bb, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeAssistE: the owner-only collect pulls a user''s LIME into the bridge only when the user''s
    EIP-712 signature (chain id, per-user nonce) recovers to the user named in the call; no ERC-1271 path, no upgrade;
    dispense lets the owner move what the bridge holds. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed:
    no-vouch under the lead''s 2026-12-21 15:00 interim on #209: the signer loses and another party sends the checking
    call, which the card''s check names. Dormant: the owner''s nonce is the same at blocks 25,000,000 and 26,438,999.
    Author and refuter agree; no corrections.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-only collect needs the user's EIP-712 signature (chain id, nonce); no 1271, no upgrade; owner idle; checks ok: PQ-21 no-vouch per interim"
  claims: "3f77e0367c304771737d61f27773c1a992b514315c13e66302d0829aba384738"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "5cfb049493982a5609f060a4ed3e52a8b3f9d56d00fdd1f5ebf55d94d5359e42"
related: []
---

## What happens

This LIME bridge takes a user's tokens only when its owner submits that user's ECDSA signature. The owner sends collect and earns nothing, so a user whose account takes real code cannot vouch. The owner is idle since block 25,000,000.

## Evidence

- [collect](https://etherscan.io/address/0xecab05bb8215023796bda1a33514c44a6b80777d#code) is owner-only and pulls a user's tokens only if the signature recovers to that user.
- [The owner](https://etherscan.io/address/0x7e02f3335e2191130684447418a6c76baf460aa6) has no code and sent no transaction between blocks 25,000,000 and 26,438,999.

## Reviewer notes

### Mechanism

collect (lines 75-81) is restricted to the stored owner (lines 54-57). It calls verify (lines 100-103), which requires the nonce stored for _sender and compares _sender with ecrecover of the EIP-712 hash of (amount, nonce); only on a match does it transferFrom _sender into the bridge, bump the nonce and emit Collect. No other function takes tokens in: dispense (lines 83-87) only sends tokens out on the owner's call, transferOwnership changes the owner, the rest are views. Under EIP-8151 a user whose account has real code recovers nothing, so collect reverts and that user cannot bridge in; its tokens stay in its own wallet. The owner sends the call and earns nothing (collect moves the user's tokens into the bridge and pays the owner nothing (checks restricted, collect-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. The bridged token is LIME (0x9d0b65a7). At the block the contract holds 731537720116206743 base units of LIME (unpriced) and no ETH; the owner can send them out with dispense. The owner's nonce is 222 at block 25,000,000 and at the block, so the bridge has had no collect or dispense since block 25,000,000; a live owner key could resume it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for users with code: verify has none (lines 100-103).
- Ruled out: a direct deposit: no function other than collect pulls tokens in; a plain token transfer to the contract is not recorded by it.
- Ruled out: funds locked by migration: the user's tokens stay in its own wallet until collect succeeds, and the owner moves what the bridge holds with dispense, which takes no signature (lines 83-87).
- Ruled out: a signature relied on before it is checked: on this chain it is checked only in collect, in the same call that pulls the tokens.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all remaining gas.
- Stays no-vouch: the sender is a set party that earns nothing.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
