---
id: rtistiqcore-386ee3ec-signed-shortcut-lost
format: 2
title: Rtistiq holders whose accounts take real code lose the operator's signed calls
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  name: RtistiqCore
  project: rtistiq
  code: verified
  code_url: https://etherscan.io/address/0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbadb357cef6e1100404575a293ab2bb4ebd0bc7e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders, before they take real code, to transfer or approve by direct call; an approved plain account
  can still sign burns.
evidence_level: source
checks:
- id: recover
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  line: 2125
  has: address sigOwner = _hash.recover(_signature);
  says: transferArtworkOwnership recovers the signer with ECDSA
  for:
  - evidence-1
- id: recover-is-holder
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 2127
  - 2128
  has: require(_from == sigOwner, "Signature verification Failed");
  says: the recovered address must be the account the token is moved from, which must own it or be approved for
    it
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 2073
  - 2075
  has: return _signer == sigOwner;
  says: verifySignature, used by the approve, clear, burn and metadata calls, recovers with ECDSA and compares with
    the named account
  for:
  - justification
  - what
- id: ecrecover
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 2020
  - 2021
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is ecrecover, and an empty answer reverts
  for:
  - justification
  - what
- id: gate-transfer
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  line: 2112
  has: public onlyOwner whenNotPaused
  says: only the contract's owner can send transferArtworkOwnership
  for:
  - evidence-1
  - what
  - justification

- id: gate-approve
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 2137
  - 2141
  has: public onlyOwner whenNotPaused
  says: only the contract's owner can send artworkApprove, which checks the named account's signature
  for:
  - what
- id: gate-clear
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 2150
  - 2151
  has: public onlyOwner whenNotPaused
  says: only the contract's owner can send artworkClearApproval, which checks the named account's signature
  for:
  - notes
- id: gate-burn
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 2162
  - 2165
  has: public onlyOwner whenNotPaused
  says: only the contract's owner can send burnArtworkToken, which checks the named account's signature
  for:
  - action
  - what
- id: burn-approved
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  line: 2164
  has: require(_isApprovedOrOwner(_from, _tokenId)
  says: the account whose signature burns a token is its owner or the account approved for it
  for:
  - action
- id: gate-meta
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 2173
  - 2176
  has: public onlyOwner whenNotPaused
  says: only the contract's owner can send updateArtworkMetadata, which checks the named account's signature
  for:
  - notes
- id: owner
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  fn: owner()(address)
  is: '0xbadb357cef6e1100404575a293ab2bb4ebd0bc7e'
  says: one account, not a token holder, is the contract's owner at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xbadb357cef6e1100404575a293ab2bb4ebd0bc7e'
  is: 2114
  says: that account has sent 2,114 transactions, so its key exists
  for:
  - notes
- id: owner-quiet
  nonce: '0xbadb357cef6e1100404575a293ab2bb4ebd0bc7e'
  is: 2113
  at: 13500000
  says: it had sent 2,113 of them by block 13,500,000, so it sent one since
  for:
  - notes
- id: unpaused
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: base-unpaused
  call: '0xe3fe7965f978acfc4a98182a71d2decf6ab59bd8'
  fn: paused()(bool)
  is: false
  says: the contract that stores the tokens is not paused either
  for:
  - what
- id: in-use
  call: '0xe3fe7965f978acfc4a98182a71d2decf6ab59bd8'
  fn: getTokenContract()(address)
  is: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  says: the contract that stores the tokens takes changes from this address
  for:
  - what
- id: base
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  fn: getBaseContract()(address)
  is: '0xe3fe7965f978acfc4a98182a71d2decf6ab59bd8'
  says: this contract keeps its tokens in that contract
  for:
  - notes
- id: base-owner
  call: '0xe3fe7965f978acfc4a98182a71d2decf6ab59bd8'
  fn: owner()(address)
  is: '0xbadb357cef6e1100404575a293ab2bb4ebd0bc7e'
  says: the same account owns the contract that stores the tokens
  for:
  - notes
- id: minted
  storage: '0xe3fe7965f978acfc4a98182a71d2decf6ab59bd8'
  slot: 2
  is: '0x000000000000000000000000000000000000000000000000000000000000054c'
  says: the token counter stands at 1,356
  for:
  - notes
- id: minted-then
  storage: '0xe3fe7965f978acfc4a98182a71d2decf6ab59bd8'
  slot: 2
  at: 13500000
  is: '0x000000000000000000000000000000000000000000000000000000000000054c'
  says: the counter was already 1,356 at block 13,500,000, so nothing was minted since
  for:
  - notes
- id: holder
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  fn: ownerOf(uint256)(address)
  args:
  - '9'
  is: '0x49f3cdb8af1312d3ac83ea984f6044d495d6eeb9'
  says: token 9 exists and belongs to an account other than the operator
  for:
  - whose
- id: signed-open
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  data: '0x81662c8e111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000002222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004133fd9c84a5ed6d0a709d01ad3373c655865b496d650fe9606345cc1f9d7576f52ab4489092d1228ff3404fb0f1f0eb835b813d3d47a0e90129b3eec35da964741c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xbadb357cef6e1100404575a293ab2bb4ebd0bc7e'
  is: '0x000000000000000000000000000000000000000000000000000000000000054d'
  says: a call with a valid signature passes the signature check when the operator sends it, so signed calls run
    at the block
  for:
  - what
- id: signed-wrong
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  data: '0xe3f7fc460000000000000000000000000000000000000000000000000000000000000009222222222222222222222222222222222222222222222222222222222222222200000000000000000000000049f3cdb8af1312d3ac83ea984f6044d495d6eeb9000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ac0b165675c103b83aad0c80e726ccc67a0a02aa83c4f0336a76f29fb6febecc7a6d62641bd9c50ce8633c132bffb8d1f534108e29875e21dbe5cb8c0d0b70991b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xbadb357cef6e1100404575a293ab2bb4ebd0bc7e'
  reverts_with: Signature verification Failed
  says: the operator's transfer of token 9 reaches the signature check and is refused when the signature gives another
    address than the holder
  for:
  - evidence-1
  - what
- id: signed-other
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  data: '0xe3f7fc460000000000000000000000000000000000000000000000000000000000000009222222222222222222222222222222222222222222222222222222222222222200000000000000000000000049f3cdb8af1312d3ac83ea984f6044d495d6eeb9000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ac0b165675c103b83aad0c80e726ccc67a0a02aa83c4f0336a76f29fb6febecc7a6d62641bd9c50ce8633c132bffb8d1f534108e29875e21dbe5cb8c0d0b70991b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x49f3cdb8af1312d3ac83ea984f6044d495d6eeb9'
  reverts_with: 'Ownable: caller is not the owner'
  says: the holder of token 9 cannot send the signed transfer itself
  for:
  - evidence-1
  - what
- id: direct-transfer
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  data: '0x23b872dd00000000000000000000000049f3cdb8af1312d3ac83ea984f6044d495d6eeb9000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000009'
  from: '0x49f3cdb8af1312d3ac83ea984f6044d495d6eeb9'
  is: 0x
  says: the holder of token 9 can transfer it by its own call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-approve
  call: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000009'
  from: '0x49f3cdb8af1312d3ac83ea984f6044d495d6eeb9'
  is: 0x
  says: the holder of token 9 can approve another account by its own call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-code
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 1880
  - 1885
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the caller and no signature
  for:
  - evidence-2
- id: approve-code
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  lines:
  - 1829
  - 1835
  has: _canOperate(_msgSender(), owner);
  says: approve checks the caller and no signature
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: name
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  line: 2052
  has: RtistiqToken("Rtistiq", "RQT"
  says: the verified source names the collection Rtistiq
  for:
  - project
- id: owner-pay
  source: '0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4'
  file: RtistiqCore.sol
  line: 2129
  has: _transfer(_from, _to, _tokenId);
  says: transferArtworkOwnership moves the token to the recipient and pays the owner nothing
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
- who: r-386ee3ec, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: transferArtworkOwnership does not require the signature of the account the token
    leaves; it also accepts the signature of the account approved for that token (lines 2127-2128 and 1890). It
    should say: reverts unless the signature recovers to the account named in the call, which must own the token
    or be approved for it. (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RtistiqCore, an ERC-721 whose signed transfer, approve, clear, burn and metadata calls are onlyOwner:
    the holder (or an account approved for the token) signs, the operator 0xbadb357c sends, and the holder loses
    those calls once its account takes real code. PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim):
    the holder''s own attempt to send reverts at the owner check. transferFrom and approve stay open by direct call.
    Open at the block, quiet since 2021. The refuter objected that an approved account''s signature counts too;
    the reader corrected What happens and the first Evidence bullet.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. RtistiqCore, an ERC-721 whose signed transfer, approve, clear, burn and metadata calls are onlyOwner: the holder (or an account approved for the token)"
  claims: "bf4a500aadd041659fb326dc5185ea17b99f280f091a3d3c04769133a6e2e2de"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "699abf0798b69ed1cfc31e184538115104af80cc305f456b26af67530f8c9f01"
related: []
---

## What happens

Rtistiq's operator moves, approves or burns a token on its holder's or an approved account's signature; only the operator can send those calls. They are open now. The owner is a set party that earns nothing; no-vouch stays. The holder can still transfer or approve by its own call.

## Evidence

- [transferArtworkOwnership](https://etherscan.io/address/0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4#code) can be sent only by the contract's owner and reverts unless the signature is that of the token's owner or an account approved for it.
- [transferFrom and approve](https://etherscan.io/address/0x386ee3ec211659a01042c47eaa2cc5b91ca05fa4#code) check the caller, not a signature, so a holder can use them directly.

## Reviewer notes

### Mechanism

transferArtworkOwnership (2106-2130) recovers the signer and requires it to equal _from, who must own the token or be approved for it. artworkApprove, artworkClearApproval, burnArtworkToken and updateArtworkMetadata (2132-2177) do the same through verifySignature (2056-2076). All are onlyOwner and whenNotPaused; the owner is one account, 0xbadb357c. With real code at the signer the recovery is empty and ECDSA.recover reverts (2020-2021). The owner sends the call and earns nothing (the owner is paid nothing; transferArtworkOwnership moves the token from the holder to the recipient (check owner-pay)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Direct paths: transferFrom, safeTransferFrom and approve check msg.sender (approve to the zero address clears an approval). Burning and metadata updates have no direct call, but they accept the approved account's signature, so a holder with real code can approve a plain account that then signs; the operator still has to send that call. Tokens are stored in the base contract 0xe3fe7965, which takes changes from this address; its owner, the same account, can point it at a new token contract. State: open, but quiet. The counter stands at 1,356 since before block 13,500,000, and the owner has sent one transaction since that block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Stays no-vouch: the owner sends the call and earns nothing (the owner is paid nothing; transferArtworkOwnership moves the token from the holder to the recipient (check owner-pay)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.
- Ruled out: a closed or retired path: neither contract is paused, the base contract still trusts this address, and a signed call sent by the operator passes at the block.
- Ruled out: one's own signature as the only way out: transfers and approvals succeed by the holder's direct call, simulated for token 9.
- Ruled out: an entry that needs the holder's signature: createArtworkToken checks the signer the operator names, and the recipient is a separate argument, so a recipient with real code can still be given a token.
- Ruled out: an ERC-1271 path: none in the source, and its selector is not in the code.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards all gas.
- Ruled out: a signature relied on before it is checked: each signature is checked in the call that uses it.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
