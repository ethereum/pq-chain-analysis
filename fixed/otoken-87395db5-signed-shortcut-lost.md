---
id: otoken-87395db5-signed-shortcut-lost
format: 2
title: Token permit and signed delegation stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit and signed delegation only by moving to real code; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  name: OToken
  code: verified
  code_url: https://etherscan.io/address/0x87395db52cf57892f2c71004705be1e3cf6885e5#code
  copies: 2
  family: 724b9bfe918a2ba05e77a8e57b50c1b8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code, and to call approve
  and delegate instead.
evidence_level: source
checks:
- id: permit-recover
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the typed permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the signer is owner, then sets owner's allowance
  for:
  - evidence-1
  - what
- id: dbs-delegate
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 153
  - 160
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA, checks its nonce and delegates the signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-call
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - what
- id: ecdsa-zero
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty result from ecrecover is an invalid signature, so recover reverts
  for:
  - justification
  - what
- id: approve
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 134
  - 136
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-update
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Pausable.sol
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause guard is on balance updates only, not on permit or delegateBySig
  for:
  - what
- id: ctor
  source: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  file: src/core/OToken.sol
  lines:
  - 41
  - 42
  has: _mint(_multisig, _supply);
  says: the constructor grants the admin role and mints the supply at this address
  for:
  - notes
- id: sel-permit
  selector: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: sel-dbs
  selector: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - what
- id: sel-delegate
  selector: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  fn: delegate(address)
  says: the runtime code has delegate
  for:
  - what
- id: no1271
  bytecode: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: no1271-shift
  bytecode: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no shifted form of the ERC-1271 selector
  for:
  - what
- id: paused
  call: '0x87395db52cf57892f2c71004705be1e3cf6885e5'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-87395db5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): OToken''s permit and delegateBySig check
    ECDSA only; approve and delegate do the same directly. Live: the pause guards transfers only and is off. The
    refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:61-66) and delegateBySig (Votes.sol:153-160) need ECDSA.recover to succeed; approve (ERC20.sol:127) and delegate (Votes.sol:134) stay open; paused() false"
  claims: "3af65b23153f5b503b4b92f75d1d8e84fa0c7041e940df471d6ac0883b089dda"
related: []
---

## What happens

This token lets a holder approve a spender or delegate votes by ECDSA signature, or directly with approve and delegate. Neither signed path checks the pause; transfers are not paused at the block. A holder whose account takes real code loses only the signed paths; an EIP-7702 delegation still works.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x87395db52cf57892f2c71004705be1e3cf6885e5#code) act for the address an ECDSA signature recovers; approve and delegate need no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 44-67) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before _approve. delegateBySig (Votes, lines 142-161) checks the expiry, recovers the signer, requires the signer's next nonce and moves the signer's votes. ECDSA.tryRecover (lines 148-150) treats a zero result from ecrecover as an invalid signature and recover reverts, which is what EIP-8151 returns for an account with real code. Neither path calls ERC-1271. approve (ERC20, lines 127-131) and delegate (Votes, lines 134-137) do the same for the caller with no signature. The pause guard sits only on _update (ERC20Pausable, line 30), so it stops transfers but neither permit nor delegateBySig. paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the source calls no isValidSignature, and the runtime holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a fixed gas amount: ECDSA calls ecrecover as a Solidity builtin, which forwards all gas (ECDSA line 148).
- Ruled out: a signature held and relied on later by another party: permit and delegateBySig use the signature in the same call.
- Ruled out: an implementation used only behind a proxy: the constructor grants the admin role and mints (OToken lines 36-43), so the token is set up at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
