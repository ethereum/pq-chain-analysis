---
id: b4rc2-c7d7d0b8-signed-shortcut-lost
format: 2
title: B4RC2 holders lose the signed paths when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose the signed paths; the same acts stay open as direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  name: B4RC2
  code: verified
  code_url: https://etherscan.io/address/0xc7d7d0b85559e197fda080bf55d9605841cbfdfd#code
  copies: 2
  family: 00c8b406d12a49bad93bae8de98f3009
  upgradeable: 'no'
  admin: '0xcb7607867f4478c758f8fd75a099e671c6ed33bf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders an EIP-7702 delegation keeps the signed paths; real code means direct approve, delegate and
  transfer calls.
evidence_level: source
checks:
- id: code
  code: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  is: contract
  bytes: 10101
  says: the address runs 10,101 bytes of code
  for:
  - notes
- id: erc20
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 1010
  has: contract B4RC2 is ERC20, Ownable, NativeMetaTransaction, ContextMixin {
  says: the contract is an ERC20 token
  for:
  - what
- id: supply
  call: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  fn: totalSupply()(uint256)
  is: 10000007800000
  says: the token has 10,000,007.8 units in issue
  for:
  - what
  - whose
- id: permit-recover
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 1106
  has: holder == ecrecover(digest, v, r, s),
  says: permit accepts only a signature that recovers the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 1118
  has: _approve(holder, spender, wad);
  says: permit sets the holder's own allowance
  for:
  - whose
- id: permit-live
  call: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  data: '0x8fcbaf0c00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c05010209c38f89221114201251169d85c01043af23232d19cb500270fa91148e6569c5bee284891d245164d67d4614edd85e38107cf8571b1514f166762b3a2f'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  says: a fresh holder's signed permit is accepted at the block
  for:
  - evidence-1
  - justification
- id: approve-direct
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 711
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve-call
  call: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000000
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: a direct approve from the holder's address succeeds
  for:
  - what
- id: relay-recover
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 372
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the named user's signature
  for:
  - what
- id: relay-ecrecover
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  lines:
  - 421
  - 427
  has: signer == ecrecover(
  says: verify compares the named user with ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: relay-selfcall
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  lines:
  - 386
  - 388
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls this address with the signed calldata
  for:
  - evidence-2
- id: msg-sender-self
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 436
  has: if (msg.sender == address(this)) {
  says: a self-call takes its sender from the calldata
  for:
  - evidence-2
- id: msg-sender-tail
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  lines:
  - 441
  - 444
  has: '0xffffffffffffffffffffffffffffffffffffffff'
  says: the last 20 bytes of calldata are the sender
  for:
  - evidence-2
- id: relay-live
  call: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  data: '0x0c53c51c00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000a0e168623cd85d0f27f0c8ce8874555e4ddb6b391d09d76dbbf222c7f13944ad0a05303aa67715cd28c73cdc8182d7fefd7d57509303a66555b0e2b5487d84fb65000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: a fresh holder's signed relay call is executed at the block
  for:
  - evidence-2
- id: delegate-sig
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 1162
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig takes the signatory from ecrecover
  for:
  - evidence-3
  - justification
  - what
- id: delegate-apply
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 1175
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates for the recovered signatory
  for:
  - evidence-3
- id: delegate-direct
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 1134
  has: return _delegate(_msgSender(), delegatee);
  says: delegate delegates for the caller with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-live
  call: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  data: '0xc3cda520000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c2039a558da87cf457098a4eec087b3db3e9a0212936f8c3b311cc8c24b80dc357d5a56a242e954a755f58e479cad2f9fe4087292bf739f662bfdca71e6bc5dc6'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: a fresh holder's signed delegation is accepted at the block
  for:
  - evidence-3
- id: transfer-direct
  source: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  file: contracts/B4RC2.sol
  line: 686
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - what
- id: transfer-call
  call: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 0
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: a direct transfer from the holder's address succeeds
  for:
  - what
- id: no-erc1271
  bytecode: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  has: '0x1626ba7e'
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - justification
  - what
- id: not-proxy
  storage: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: owner-balance
  call: '0xc7d7d0b85559e197fda080bf55d9605841cbfdfd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb7607867f4478c758f8fd75a099e671c6ed33bf'
  is: 0
  says: the owner holds none of the token's supply
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned spec keeps an EIP-7702 delegation indicator recoverable
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7d7d0b8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: B4RC2: a PQ-19 migration notice, kept. Its three signed shortcuts — permit, the meta-transaction
    relay and delegateBySig — all recover an ECDSA address with no ERC-1271 fallback (0x1626ba7e absent from the
    10,101 bytes), and each has a direct equivalent that stays open: approve, calling the wrapped function, and
    delegate. All three signed calls and the direct calls re-ran at block 26,438,999, the EIP-1967 slot is empty,
    the owner holds none of the 10,000,007.8 units and the address holds 0 ETH. Nothing fails with nobody migrating
    (no fixed gas, no replay). INFORMATIONAL, PQ-19. The refuter agreed with no objection, noting the EIP-7702 clause
    rests on the registry''s definition of the change, not a node run.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit, the meta-transaction relay and delegateBySig all recover with ECDSA and have no ERC-1271 fallback, each has a direct equivalent (approve, calling the wrapped function, delegate) that re-ran at the block, and the address runs its own code with an empty EIP-1967 slot, holds no ETH and the owner holds none of the supply. A holder whose account takes real code loses only the signed shortcuts, which is the PQ-19 notice."
  claims: "a873bb742718e890dd5382607123ba2393a24767d17e13585ab15a7a70dd7f76"
related: []
---

## What happens

B4RC2 is an ERC20 token; a holder can approve, delegate or transfer by signing for someone else to submit. Each signed path trusts an ECDSA recovery alone. A holder whose account takes real code loses them; the same acts stay open as direct calls. An EIP-7702 delegation keeps working.

## Evidence

- `permit` (line 1106 of the [verified source](https://etherscan.io/address/0xc7d7d0b85559e197fda080bf55d9605841cbfdfd#code)) requires holder == ecrecover; `approve` (line 711) sets the same allowance with no signature.
- `executeMetaTransaction` (lines 386-388 of the [verified source](https://etherscan.io/address/0xc7d7d0b85559e197fda080bf55d9605841cbfdfd#code)) runs the signed call at this address as the named user; `verify` (lines 421-427) recovers with ecrecover.
- `delegateBySig` (line 1162 of the [verified source](https://etherscan.io/address/0xc7d7d0b85559e197fda080bf55d9605841cbfdfd#code)) recovers the signatory and delegates for it (line 1175); `delegate` (line 1134) does the same for the caller.

## Reviewer notes

### Mechanism

permit (lines 1078-1119) hashes PERMIT_TYPEHASH with getDomainSeperator(), requires holder == ecrecover(digest, v, r, s) (1106) and calls _approve(holder, spender, allowed ? max : 0) (1118). executeMetaTransaction (358-392) builds MetaTransaction(nonces[userAddress], userAddress, functionSignature) and requires verify (372), which is signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx))) (421-427); it bumps the nonce, then calls itself with abi.encodePacked(functionSignature, userAddress) (386-388), and msgSender() (435-450) returns that trailing address when msg.sender == address(this), so the wrapped function runs as the user. delegateBySig (1146-1176) recovers signatory with ecrecover (1162) and calls _delegate(signatory, delegatee) (1175). Direct equivalents: approve (707-711) sets _msgSender()'s allowance, delegate (1133-1135) delegates for _msgSender(), transfer (682-686) moves _msgSender()'s tokens, and the holder can call any wrapped function itself. No ERC-1271: 0x1626ba7e and 0x630b135d3f60e11b are absent from the runtime code and the source has no isValidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The row carried LOW; a migration notice is INFORMATIONAL (nothing is locked), so the rating changes.
- Ruled out: ERC-1271: neither selector is in the runtime code and the source has no isValidSignature, so a signer with real code has no second way in.
- Ruled out: Unused implementation: the constructor ran here (a fresh holder's permit, on the on-chain domain separator, is accepted) and the EIP-1967 slot is zero, so this is the token, not proxy logic.
- Ruled out: Dead signed paths: a fresh holder's permit, relay call and delegateBySig are accepted at the block, so the shortcuts work today.
- Ruled out: Fixed gas: all three recoveries are Solidity's ecrecover, which forwards all gas; the scanner recorded no constant-gas recovery and there is no replay, so nothing fails with nobody migrating.
- Ruled out: Signature another party holds: each signature is checked in the same call that uses it, so this is a notice, not a re-checked signature.
- Ruled out: Direct paths: approve, delegate and transfer succeed from the holder's address at the block, so nothing is locked by the migration.
- Ruled out: The row's note says a second address runs this code; the dossier names no copy, so this card states this address's own facts only.
- Ruled out: Use: the 90-day read counted no call here while the study's row counted 54; I did not re-measure logs, and nothing on the card depends on it.
- Ruled out: Supply: 10,000,007.8 units are in issue and the owner's balance is zero, so accounts other than the owner hold the token; the card does not say who they are.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
