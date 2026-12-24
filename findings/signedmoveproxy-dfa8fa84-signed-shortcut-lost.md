---
id: signedmoveproxy-dfa8fa84-signed-shortcut-lost
format: 2
title: Moss token holders whose accounts take real code lose relayed signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; the relayer sends and earns nothing; the token's own transfer stays open.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  name: SignedMoveProxy
  project: moss
  code: verified
  code_url: https://etherscan.io/address/0xdfa8fa843babace5c4f293eae5a60de750edb7d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf835e94b009fdf6f2efe627eb9d66a82a7e8ae57'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: 'Tell holders, before their accounts take real code, to use the token''s own transfer: relayed signed moves
  will fail.'
evidence_level: source
checks:
- id: recover
  source: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  file: contracts/SignedMoveProxy.sol
  lines:
  - 75
  - 76
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: isfrom
  source: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  file: contracts/SignedMoveProxy.sol
  line: 76
  has: 'require(signer == from, "SignedMoveProxy: invalid signature");'
  says: the recovered signer must be the holder whose tokens move, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: gate
  source: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  file: contracts/SignedMoveProxy.sol
  lines:
  - 24
  - 27
  has: require(hasRole(AUTHORIZED_ROLE, msg.sender)
  says: only accounts with the relayer role pass this check
  for:
  - evidence-1
  - what
- id: gated
  source: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  file: contracts/SignedMoveProxy.sol
  line: 54
  has: public  onlyAuthorizedRole {
  says: moveWithSignature is behind the relayer role check
  for:
  - evidence-1
  - what
- id: move
  source: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  file: contracts/SignedMoveProxy.sol
  line: 80
  has: IERC20Operator(tokenAddress).forcedTransfer(from, to, value);
  says: after the check the contract moves the signer's tokens on the token contract
  for:
  - evidence-3
  - what
  - whose
- id: token
  call: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  fn: tokenAddress()(address)
  is: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  says: the token this contract moves
  for:
  - project
  - what
- id: tokenset
  source: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  file: contracts/SignedMoveProxy.sol
  lines:
  - 34
  - 40
  has: tokenAddress = _tokenAddress;
  says: the token is set in the constructor; there is no setter
  for:
  - notes
- id: tname
  call: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  fn: name()(string)
  is: Moss Carbon Credit
  says: the token names itself Moss Carbon Credit
  for:
  - project
  - what
- id: role
  call: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  fn: AUTHORIZED_ROLE()(bytes32)
  is: '0x0393b4c1b6519e8b53ae0efa1ab522060a3b9f8d86d09c8a22ca6d6eea735cf7'
  says: the identifier of the relayer role
  for:
  - what
- id: rcount
  call: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0393b4c1b6519e8b53ae0efa1ab522060a3b9f8d86d09c8a22ca6d6eea735cf7'
  is: '2'
  says: two accounts hold the relayer role
  for:
  - what
- id: r0
  call: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0393b4c1b6519e8b53ae0efa1ab522060a3b9f8d86d09c8a22ca6d6eea735cf7'
  - '0'
  is: '0x70d5eadcb367bcf733fc98b441def1c7c5eec187'
  says: the first relayer
  for:
  - what
- id: r1
  call: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0393b4c1b6519e8b53ae0efa1ab522060a3b9f8d86d09c8a22ca6d6eea735cf7'
  - '1'
  is: '0x79b105581884368e1e880feb703335a16077a224'
  says: the second relayer, which sent the cited transaction
  for:
  - evidence-3
  - what
- id: admin
  call: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xf835e94b009fdf6f2efe627eb9d66a82a7e8ae57'
  says: the admin, who can grant the relayer role
  for:
  - admin
- id: towner
  call: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  fn: owner()(address)
  is: '0xf835e94b009fdf6f2efe627eb9d66a82a7e8ae57'
  says: the token's owner is the same account as this contract's admin
  for:
  - project
- id: op
  call: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  fn: isOperator(address)(bool)
  args:
  - '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  is: 'true'
  says: 'the token still lets this contract move holders'' tokens: the signed path is open'
  for:
  - what
- id: unpaused
  call: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - evidence-2
  - justification
  - what
- id: nolist
  call: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  fn: checkingAccessList()(bool)
  is: 'false'
  says: the token checks no access list, so any holder can transfer
  for:
  - evidence-2
  - justification
  - what
- id: direct
  source: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  file: ControlledToken.sol
  lines:
  - 1056
  - 1062
  has: return super.transfer(_to, _value);
  says: 'a holder moves its own tokens with transfer: no signature, only the pause and the optional access list
    are checked'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directok
  call: '0xfc98e825a2264d890f9a1e68ed50e1526abccacd'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xfebab2005035f1a4f3b0ffe656bf0fcf372d00ab'
  - '900000000000'
  is: 'true'
  says: a direct transfer of this holder's whole balance, sent by the holder of the cited transaction, succeeds
  from: '0x46301ec69fe45da6bc5d45432ce93e182968426c'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0x1224f81c1f8c54c97c230106def512e5b573b8c8e200ba486767b53336107651'
  to: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  ok: true
  says: a relayer's moveWithSignature call that succeeded
  for:
  - evidence-3
- id: no-fee
  source: '0xdfa8fa843babace5c4f293eae5a60de750edb7d9'
  file: contracts/SignedMoveProxy.sol
  lines:
  - 45
  - 83
  has: IERC20Operator(tokenAddress).forcedTransfer(from, to, value);
  says: moveWithSignature moves the holder's tokens from `from` to `to` and pays the relayer nothing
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
- who: r-dfa8fa84, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Moss''s signed-move relay for the MCO2 token: a holder signs a move, only the relayer role can send
    it, and the token''s own transfer does the same under the same pause and access list: PQ-19, INFORMATIONAL,
    liveness, no-vouch for holders who are not relayers. The path is open. The refuter agreed; nothing changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Moss's signed-move relay for the MCO2 token: a holder signs a move, only the relayer role can send it, and the token's own transfer does the same under"
  claims: "9d3c73c7f237eaf417f861a3bdb02d3467cb98c2ec7f032454a3540362c27522"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if a holder moves to real code; the relayer sends and earns nothing; the token's own transfer stays open.; checks re-ran on the node at the block"
  claims: "a3b9fb7bb10174fdb4f18cbc81e7423fa25979965487b03264ffae520134bbe2"
related: []
---

## What happens

Approved relayers can move a holder's Moss Carbon Credit tokens on the holder's ECDSA signature; the relayer earns nothing. It fails once the holder's account takes real code, and a holder who is not a relayer cannot send the call. The holder can still transfer directly on the token.

## Evidence

- [moveWithSignature](https://etherscan.io/address/0xdfa8fa843babace5c4f293eae5a60de750edb7d9#code) takes calls from approved relayers only, and the recovered signer must be the holder.
- [The token's transfer](https://etherscan.io/address/0xfc98e825a2264d890f9a1e68ed50e1526abccacd#code) lets a holder move its own tokens without a signature check.
- [A relayer's transaction](https://etherscan.io/tx/0x1224f81c1f8c54c97c230106def512e5b573b8c8e200ba486767b53336107651) moved a holder's tokens this way.

## Reviewer notes

### Mechanism

moveWithSignature (lines 45-83) is behind onlyAuthorizedRole. It builds an EIP-712 Move message (from, to, value, nonce, deadline), recovers the signer with ECDSA and requires it to equal from, then calls forcedTransfer(from, to, value) on the token. Two accounts hold the relayer role at the block; the admin can grant it to others. The token address is set in the constructor and has no setter. The token (ControlledToken) accepts forcedTransfer from its operators, and this contract is one at the block. The same token gives every holder transfer, behind the same pause and access-list checks as forcedTransfer; the token is not paused and its access list is off. Under the amended text the holder's wallet would have to run first in the relayer's transaction, which the holder does not send, so the card says no-vouch. The relayer sends the call and earns nothing: moveWithSignature moves the tokens from `from` to `to` only (check no-fee); under the owner's sender ruling the relayer is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signed move being the holder's only way out: transfer on the token needs no signature and a simulated transfer of a real signer's whole balance succeeds.
- Ruled out: a permissioned token that blocks holders: the token has an optional access list, off at the block; when on, it applies to forcedTransfer as well as transfer.
- Ruled out: a replaced token or a retired copy: the token address has no setter, and the token still lists this contract as an operator.
- Ruled out: an ERC-1271 path for signers with real code: moveWithSignature has none (lines 75-76).
- Ruled out: a holder sending the signed call itself: only role holders can; a relayer that is itself a holder could.
- Sender ruling: the relayer sends moveWithSignature and earns nothing (check no-fee); a holder who is not a relayer does not send it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the relayer sends and earns nothing; stays no-vouch.
