---
id: erc20permiteverywhere-eee20efd-signed-shortcut-lost
format: 2
title: Token owners whose accounts take real code lose signed transfer permits here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a token owner moves to real code; approving the spender on the token itself stays
  open.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  name: ERC20PermitEverywhere
  code: verified
  code_url: https://etherscan.io/address/0xeee20efde3b7222561cb29b03aa62d3f1368fba2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve the spender on the token itself, or transfer directly, instead of signing a permit here, once your
  account has real code.
evidence_level: source
checks:
- id: recover
  source: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  file: src/ERC20PermitEverywhere.sol
  has: signer = ecrecover(hash, sig.v, sig.r, sig.s);
  says: the signer is recovered with ecrecover alone, and an empty answer is refused
  lines:
  - 117
  - 120
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  file: src/ERC20PermitEverywhere.sol
  has: from == _getSigner(hashPermit(permit, currentNonce[from]++), sig),
  says: the recovered signer must be the account whose tokens move
  lines:
  - 74
  - 77
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  file: src/ERC20PermitEverywhere.sol
  has: require(msg.sender == permit.spender, 'SPENDER_NOT_PERMITTED');
  says: the call is refused unless the spender named in the permit sends it
  line: 70
  for:
  - evidence-2
  - what
- id: move
  source: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  file: src/ERC20PermitEverywhere.sol
  has: _transferFrom(permit.token, from, to, amount);
  says: the tokens moved are those of the user who signed the permit
  line: 79
  for:
  - what
  - whose
- id: cancel
  source: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  file: src/ERC20PermitEverywhere.sol
  has: currentNonce[msg.sender] += increaseAmount;
  says: a signer cancels outstanding permits by a direct call
  lines:
  - 49
  - 51
  for:
  - notes
- id: open
  call: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  data: '0xf2ab51f7000000000000000000000000c028e42da8915b56e927b4405fe04a2e1e339b9a000000000000000000000000b55772467171f20b2c0a797719a579cea591be120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000b55772467171f20b2c0a797719a579cea591be12000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ca6103d9bfd2bed1220d1df2e3d14fd015e1237e9fd289d1d4c454262b93641f06d0ebeff8949f0506bd660724beddaf933cf7b2db83857a7c2ae3c6f8191e86f'
  from: '0xb55772467171f20b2c0a797719a579cea591be12'
  is: 0x
  says: at the block a permit signed by a test key for zero USDC is accepted when its named spender calls
  for:
  - what
- id: other-sender
  call: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  data: '0xf2ab51f7000000000000000000000000c028e42da8915b56e927b4405fe04a2e1e339b9a000000000000000000000000b55772467171f20b2c0a797719a579cea591be120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000b55772467171f20b2c0a797719a579cea591be12000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ca6103d9bfd2bed1220d1df2e3d14fd015e1237e9fd289d1d4c454262b93641f06d0ebeff8949f0506bd660724beddaf933cf7b2db83857a7c2ae3c6f8191e86f'
  from: '0xc028e42da8915b56e927b4405fe04a2e1e339b9a'
  reverts_with: SPENDER_NOT_PERMITTED
  says: the same permit is refused when its own signer, who is not the spender, sends it
  for:
  - evidence-2
- id: approve
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: approve(address,uint256)(bool)
  args:
  - '0xb55772467171f20b2c0a797719a579cea591be12'
  - 500000000
  from: '0x114fd0c8d57a4671e453838d3f7ca190256a31c0'
  is: true
  says: the token owner of the cited transaction can approve the same spender directly on USDC, with no signature
  for:
  - action
  - justification
  - what
- id: transfer
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xb55772467171f20b2c0a797719a579cea591be12'
  - 0
  from: '0x114fd0c8d57a4671e453838d3f7ca190256a31c0'
  is: true
  says: the same owner can call transfer on USDC directly, with no signature
  for:
  - action
- id: used
  tx: '0x3e1f315c8cf0df4a52d77c94978badf42c16cbd564b4b7dc3488597df9e760c5'
  to: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  ok: true
  says: a spender's call to this contract succeeded in block 15,175,866
  for:
  - evidence-3
- id: used-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 15175866
  to: 15175866
  topics:
  - '0x000000000000000000000000114fd0c8d57a4671e453838d3f7ca190256a31c0'
  - '0x000000000000000000000000b55772467171f20b2c0a797719a579cea591be12'
  has: 1dcd6500
  says: in that block 500 USDC (500,000,000 units) moved from the permit's signer to the spender
  for:
  - evidence-3
- id: self-permit
  call: '0xeee20efde3b7222561cb29b03aa62d3f1368fba2'
  data: '0xf2ab51f7000000000000000000000000642a2ae9b2453b837e0b133ec927f72117c830810000000000000000000000006da0065152dee0fa838d0eaddae73848351e09e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000642a2ae9b2453b837e0b133ec927f72117c83081000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b421a2b07e4d4323406789e1e40f00af2cf7d3565343ce85141da3fff6cb1046171ada49dd7dcc348812bbbd900500b48f1d3c9d6c3f16f4308d1766c6430d900'
  from: '0x642a2ae9b2453b837e0b133ec927f72117c83081'
  is: 0x
  says: a test key that names itself as spender sends its own zero-USDC permit to another recipient, and it passes
  for:
  - what
- id: via-contract
  call: '0xc9c80b162a3bba05357f4173b2be43b84a9936d3'
  data: '0xf2ab51f7000000000000000000000000642a2ae9b2453b837e0b133ec927f72117c830810000000000000000000000006da0065152dee0fa838d0eaddae73848351e09e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c9c80b162a3bba05357f4173b2be43b84a9936d3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c377936c261b760e043187d6dd36a45f75db7f86e98489b1f94fa8b2b910b3ec404eee5212c6e962cb997945b04cf809f551f752e74aa38feac16c6f368ee6e83'
  from: '0x642a2ae9b2453b837e0b133ec927f72117c83081'
  is: 0x
  override:
    '0xc9c80b162a3bba05357f4173b2be43b84a9936d3':
      code: '0x365f5f375f5f365f5f73eee20efde3b7222561cb29b03aa62d3f1368fba25af16026575f5ffd5b00'
  says: the signer calls a forwarding contract it named as spender, and its permit passes
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eee20efd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is wrong; the signer picks the spender, can name itself and send the call (it
    passes at the block), or can call a contract it named, so its code runs first and can vouch. Drop `unfixed`;
    the card is covered (fixed/), like DolaCore 0x0a00b643.; what-3: "so the owner''s account cannot vouch there"
    is false in general. Say instead: "The owner chooses the spender and can name itself, so its account can vouch
    in its own transaction."; checks: other-sender only shows that a signer who (the card was edited after this
    answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC20PermitEverywhere: a token owner signs a permit and only the spender it names can send it; approve
    and transfer do the same directly: PQ-19, INFORMATIONAL, liveness. Covered: the refuter showed that the signer
    can name itself, or a contract it calls, as spender, so its code can run first (as with DolaCore, 0x0a00b643).
    The author had no-vouch. Mine: unfixed removed, with the refuter''s two simulated calls. A permit to another
    spender that sends its own transaction still fails; the notes say so, and I raise it on the task.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ERC20PermitEverywhere: a token owner signs a permit and only the spender it names can send it; approve and transfer do the same directly: PQ-19, INFORM"
  claims: "2b0dc0b8f94068d2c4af32b0945669f7619f184796d00fab59e2a2702fe77037"
related: []
---

## What happens

A token owner signs a permit that lets a named spender move its tokens through this contract. Once the owner's account has real code, that fails unless the account vouches. The owner can name itself as spender, so its account can vouch in its own transaction. It is open; direct approvals work.

## Evidence

- [executePermitTransferFrom](https://etherscan.io/address/0xeee20efde3b7222561cb29b03aa62d3f1368fba2#code) recovers the signer with ECDSA alone and requires it to be the token owner.
- [The same function](https://etherscan.io/address/0xeee20efde3b7222561cb29b03aa62d3f1368fba2#code) refuses any caller except the spender named in the permit.
- [A spender's transaction](https://etherscan.io/tx/0x3e1f315c8cf0df4a52d77c94978badf42c16cbd564b4b7dc3488597df9e760c5) moved 500 USDC from another account with its signed permit in July 2022.

## Reviewer notes

### Mechanism

executePermitTransferFrom (lines 61-80) requires msg.sender to be permit.spender, checks the deadline and the maximum amount, then requires that the address recovered from the permit hash and the owner's current nonce equals the from argument. _getSigner (lines 117-120) calls ecrecover and refuses an empty answer; there is no ERC-1271 branch. _transferFrom (lines 122-159) then calls transferFrom on the token named in the permit, using the allowance the owner gave this contract. Once the owner's account has real code, the recovery is empty and the call reverts with INVALID_SIGNATURE. The spender loses the pull and the owner loses the signed path; no tokens are locked, because they stay in the owner's account. The contract has no owner, pause or end date, so the path is open at the block. A permit that names another spender, who sends its own transaction as in the cited one, still fails, because the signer's code has not run there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: _getSigner has only ecrecover (lines 117-120).
- Ruled out: only somebody else sends the call: the sender must be the spender, and the signer picks the spender. A test key that names itself moves tokens to another recipient by its own call, and a contract the signer calls can be the spender too, so the signer's code can run first: covered.
- Ruled out: a closed path: a permit signed by a fresh test key for zero USDC passes at the block when the named spender calls, and is refused from another sender.
- Ruled out: a fixed gas amount: the recovery is Solidity's own ecrecover, which forwards the remaining gas.
- Ruled out: a signature relied on earlier and checked again: the permit is checked in the call that uses it, and its signer can cancel it at any time with increaseNonce (lines 49-51).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
