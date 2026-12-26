---
id: evaicollateral-8341ee2a-own-signature-only-exit
format: 2
title: Bridged EVAI claims fail once a user's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a user's account takes real code; the owner sends the call and earns nothing, and the user can't vouch."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  name: EvaiCollateral
  code: verified
  code_url: https://etherscan.io/address/0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Tell bridge users to finish claiming bridged EVAI before moving their accounts to real code.
evidence_level: source
checks:
- id: only-owner
  source: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  file: EvaiCollateral.sol
  line: 106
  has: 'require(msg.sender == owner,"EvaiCollateral: Caller is not owner");'
  says: only the owner can call bridgeFromBEP20
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  slot: 1
  is: '0x000000000000000000000000330f68252614491af5d9a1f13710ed1a4af7d5ff'
  says: the owner slot holds the account 0x330f68252614491af5d9a1f13710ed1a4af7d5ff
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x330f68252614491af5d9a1f13710ed1a4af7d5ff'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x330f68252614491af5d9a1f13710ed1a4af7d5ff'
  is: 373
  says: the owner account has sent 373 transactions
  for:
  - evidence-2
- id: not-owner
  call: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  fn: bridgeFromBEP20(bytes32,address,uint256,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000beef'
  - 0
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'EvaiCollateral: Caller is not owner'
  says: a stranger's call to bridgeFromBEP20 reverts at the owner check
  for:
  - evidence-2
  - justification
  - what
- id: message
  source: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  file: EvaiCollateral.sol
  lines:
  - 108
  - 109
  has: _txhash,_from,tokens,nonce
  says: the signed message binds the transaction hash, the user, the amount and the nonce
  for:
  - evidence-1
  - what
- id: verify-recover
  source: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  file: EvaiCollateral.sol
  line: 111
  has: require(recoverSigner(message,signature) == _from,"Wrong Address");
  says: the recovered address must equal _from, the user paid
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  file: EvaiCollateral.sol
  line: 131
  has: return ecrecover(message,v,r,s);
  says: recoverSigner returns ecrecover(message,v,r,s) only
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: payout
  source: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  file: EvaiCollateral.sol
  line: 114
  has: evaiETHToken.transferFrom(address(this), _from,tokens);
  says: the tokens are transferred from the contract to _from
  for:
  - evidence-1
  - what
  - whose
- id: locked
  call: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  fn: getLockedTokens()(uint256)
  is: '0'
  says: the contract holds no EVAI at the block
  for:
  - what
- id: token-balance
  call: '0x50f09629d0afdf40398a3f317cc676ca9132055c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  is: '0'
  says: the EVAI token balance of the contract is zero
  for:
  - what
- id: token
  storage: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  slot: 0
  is: '0x00000000000000000000000050f09629d0afdf40398a3f317cc676ca9132055c'
  says: the collateral token is 0x50f09629d0afdf40398a3f317cc676ca9132055c
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x50f09629d0afdf40398a3f317cc676ca9132055c'
  fn: symbol()(string)
  is: EVAI
  says: the collateral token is EVAI
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: amended EIP-8151 returns nothing for real code unless the account vouches; a 7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-pay
  source: '0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba'
  file: EvaiCollateral.sol
  line: 114
  has: evaiETHToken.transferFrom(address(this), _from,tokens);
  says: bridgeFromBEP20 pays only the signed user _from and pays the owner nothing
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
- who: r-8341ee2a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: EvaiCollateral 0x8341ee2a (verified, not a proxy): bridgeFromBEP20 is owner-only (EvaiCollateral.sol
    106), builds a prefixed hash of txhash, _from, tokens and nonce, requires recoverSigner == _from with ecrecover
    only, then transfers EVAI from the contract to _from. No ERC-1271 path. PQ-16 migration notice, INFORMATIONAL,
    impact funds-locked, unfixed: no-vouch under the lead''s 2026-12-21 15:00 interim (#209): the user _from whose
    signature is required loses, only the owner sends the call, and the contract never calls the user''s account.
    Owner slot 1 is 0x330f6825..., no code, nonce 373; a stranger''s call reverts at the owner check. At the block
    getLockedTokens() and EVAI balanceOf are both 0. Refuter agreed with no objection; reviewer note reworded after
    settle (the owner is configured).'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-only bridgeFromBEP20 with ecrecover==_from, no ERC-1271 path, owner live with no code, no other card covers it."
  claims: "95aa3511cb31a52f3007314ecedeb70ca1639d5b305cf38e62e1b638ed66618d"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-only bridgeFromBEP20 with ecrecover==_from, no ERC-1271 path, owner live with no code, no other card covers it."
  claims: "95aa3511cb31a52f3007314ecedeb70ca1639d5b305cf38e62e1b638ed66618d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeFromBEP20 is owner-only, needs the signature of _from and pays only _from; no fee and no other exit, so the sender loses nothing by a failure: no-vouch"
  claims: "8d3fd34001fb2b71ba937813aa9417717277fa0c4883fa6cf12072dfd9bf905b"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "6a83da1edabb5b4d29285c446e42c608acfca8f8dc4d169c020a6c90f532a503"
related: []
---

## What happens

It holds no EVAI at the block and pays collateral only on the owner's call with the user's ECDSA signature. The owner is a set party and earns nothing by the call. A user whose account has real code cannot be paid: recovery is empty and tokens stay locked; an EIP-7702 delegation still recovers.

## Evidence

- [bridgeFromBEP20](https://etherscan.io/address/0x8341ee2a46c7cedbde24578e3f7c99c7779a99ba#code) is owner-only and releases EVAI to `_from` only when ecrecover returns `_from`, with no ERC-1271 path.
- [owner](https://etherscan.io/address/0x330f68252614491af5d9a1f13710ed1a4af7d5ff) is an account with no code (373 transactions); a stranger's call to bridgeFromBEP20 reverts at the owner check.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

bridgeFromBEP20 (EvaiCollateral.sol 105-116) reverts unless msg.sender is the owner (106). It builds message = prefixed(keccak256(abi.encodePacked(_txhash, _from, tokens, nonce))) (108-109, 118-122), rejects a transaction already processed (110), and requires recoverSigner(message, signature) == _from (111). recoverSigner splits a 65-byte signature (135-152) and returns ecrecover(message, v, r, s) (124-132). It then transfers the EVAI token from the contract to _from (113-114). No ERC-1271 path. Under EIP-8151 ecrecover returns nothing when _from has real code (an EIP-7702 delegation still recovers), so the comparison fails and the release reverts. Only the owner can send the call (106), and it earns nothing: bridgeFromBEP20 transfers the tokens to the signed user _from (check owner-pay), so the owner loses nothing if the check fails and no-vouch stays under the owner's sender ruling. The verified source defines only getLockedTokens (view, 101-103), bridgeFromBEP20 (105-116) and the public processedTransactions getter; no other function moves tokens. At the block it holds 0 EVAI (getLockedTokens 0; EVAI balanceOf 0), and the owner slot holds 0x330f68252614491af5d9a1f13710ed1a4af7d5ff, an account with no code and 373 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: none. recoverSigner only calls ecrecover (line 131) and the runtime code has no 0x1626ba7e selector.
- Ruled out: Another exit for the tokens: none. The verified source defines only getLockedTokens (view, 101-103) and bridgeFromBEP20 (105-116); the runtime exposes only their selectors and the public processedTransactions getter (0x8b266c41). No owner sweep or transfer function exists.
- Ruled out: Wrong code or proxy: this address is the verified EvaiCollateral itself; no DELEGATECALL or upgrade selector; no copies in the dossier.
- Ruled out: Key state: the owner slot is set to 0x330f68252614491af5d9a1f13710ed1a4af7d5ff, an account with no code and nonce 373; the gate is msg.sender == owner, and the owner is configured.
- Ruled out: Holds nothing: the card says only that the contract holds no EVAI at the block (getLockedTokens() and EVAI balanceOf both 0); it does not claim the contract holds no other asset.
- Ruled out: Fixed-gas path (PQ-14): not present; ecrecover is called with the gas the call forwards, with no fixed or capped amount.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the owner sends and earns nothing; stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

