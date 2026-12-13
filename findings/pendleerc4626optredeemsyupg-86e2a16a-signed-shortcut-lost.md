---
id: pendleerc4626optredeemsyupg-86e2a16a-signed-shortcut-lost
format: 2
title: SY USUALX holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86e2a16a5abc67467ce502e3dab511c909c185a8'
  name: PendleERC4626OptRedeemSYUpg
  code: verified
  code_url: https://etherscan.io/address/0x48b115fc8f59f32233f93019e38aa2b36901af1b#code
  proxy_of: '0x48b115fc8f59f32233f93019e38aa2b36901af1b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x48b115fc8f59f32233f93019e38aa2b36901af1b'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x48b115fc8f59f32233f93019e38aa2b36901af1b'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x48b115fc8f59f32233f93019e38aa2b36901af1b'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-builtin
  source: '0x48b115fc8f59f32233f93019e38aa2b36901af1b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all gas
  for:
  - what
- id: mint
  source: '0x48b115fc8f59f32233f93019e38aa2b36901af1b'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver, so the tokens are users'
  for:
  - whose
- id: pause-transfers
  source: '0x48b115fc8f59f32233f93019e38aa2b36901af1b'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause sits on the transfer hook, not on permit or approve
  for:
  - notes
- id: impl
  storage: '0x86e2a16a5abc67467ce502e3dab511c909c185a8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000048b115fc8f59f32233f93019e38aa2b36901af1b'
  says: the proxy runs the implementation whose source the card cites
  for:
  - evidence-1
  - what
- id: not-paused
  call: '0x86e2a16a5abc67467ce502e3dab511c909c185a8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x86e2a16a5abc67467ce502e3dab511c909c185a8'
  fn: totalSupply()(uint256)
  is: 93843841097669716839227
  says: shares are outstanding at the block
  for:
  - notes
- id: backing
  call: '0x06b964d96f5dcf7eae9d7c559b09edce244d4b8e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86e2a16a5abc67467ce502e3dab511c909c185a8'
  is: 93843841097669716839227
  says: the address holds yield-token shares equal to the SY supply
  for:
  - notes
- id: owner
  call: '0x86e2a16a5abc67467ce502e3dab511c909c185a8'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner who can pause transfers is set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-86e2a16a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the SY USUALX proxy (Pendle, verified) accepts permit
    only on an ECDSA signature recovering to the holder, with no ERC-1271 path; approve sets the same allowance
    directly, and the pause covers only transfers. In use (about 93.8k SY outstanding). Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f663ae5fcb596a6d3efa8c4e37ae4549735da257d35d909ef0a51410dc521ea7"
related: []
---

## What happens

This token's permit sets an allowance when the holder's ECDSA signature recovers to the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x48b115fc8f59f32233f93019e38aa2b36901af1b#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running PendleERC4626OptRedeemSYUpg (name SY USUALX). permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (OpenZeppelin, which calls the ecrecover builtin with all gas, line 139), requires the recovered address to equal owner (line 52) and calls _approve(owner, spender, value). approve (PendleERC20Upg.sol, lines 144-148) calls the same _approve for msg.sender. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner only; approve is unaffected. The pause, which only the owner 0x2ad6…f31e can set, guards transfers, mints and burns through the transfer hook (SYBaseUpg.sol line 178), not approvals; paused() is false at the block and 93,843,841,097,669,716,839,227 base units of shares are outstanding, backed by the same amount of the yield token held by the address, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55), and the verified source has no isValidSignature.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 139).
- Ruled out: an unused address: this is the proxy users call; it runs the implementation, is not paused and has shares outstanding at the block.
- Ruled out: a signature held by another party: permit only sets the holder's own allowance in the same call, and the holder can do the same with approve.
- Ruled out: a pause on the signed path: the pause sits on the transfer hook (SYBaseUpg.sol line 178), and the token is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
