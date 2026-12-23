---
id: etollpass-0e39862f-signed-shortcut-lost
format: 2
title: ETollPass permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; that holder then loses permit but keeps approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e39862f4ab6c25c31d8b752cedbedb29cb04080'
  name: ETollPass
  code: verified
  code_url: https://etherscan.io/address/0xfa07e8639ee11739265caf079fb8f7d961bfe839#code
  proxy_of: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  copies: 2
  family: 43d272624a53b255b1630177be49e365
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve, not permit, from any holder account that moves to real code; an EIP-7702 delegation keeps permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-eq
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit accepts only a signature that recovers to the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-pre
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shift
  bytecode: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  has: 0b135d3f
  absent: true
  says: nor the one-bit-shifted form of that selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance through the same _approve, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-set
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 313
  - 318
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance and has no pause check
  for:
  - evidence-2
  - what
- id: pause-hook
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: contracts/ETollPass.sol
  line: 58
  has: ) internal override whenNotPaused {
  says: the pause applies to the token-transfer hook, not to approvals
  for:
  - what
- id: upgrade-auth
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: contracts/ETollPass.sol
  line: 65
  has: ) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the DEFAULT_ADMIN_ROLE can upgrade the implementation
  for:
  - what
- id: admin-grant
  source: '0xfa07e8639ee11739265caf079fb8f7d961bfe839'
  file: contracts/ETollPass.sol
  lines:
  - 28
  - 34
  has: '0xa38507992259f725780b5fa11161c178e8ce47a0'
  says: initialize grants the admin role to 0xa385…47a0 and mints it the initial supply
  for:
  - notes
- id: paused
  call: '0x0e39862f4ab6c25c31d8b752cedbedb29cb04080'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x0e39862f4ab6c25c31d8b752cedbedb29cb04080'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is one billion tokens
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
- who: r-0e39862f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running ETollPass (supply 1e27, not paused): permit accepts only an ECDSA signature equal
    to the holder, approve the direct twin; the pause covers transfers only. PQ-19 migration notice, INFORMATIONAL
    (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder, approve direct; pause hook covers transfers only; paused() false and supply minted"
  claims: "32761a3588bc2c6220ecea15f72337ee8b4998d2cf8cf23f1cd92b426577d124"
related: []
---

## What happens

ETollPass is an upgradeable token whose permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. It is not paused and its supply is minted, so permit is live.

## Evidence

- [permit](https://etherscan.io/address/0xfa07e8639ee11739265caf079fb8f7d961bfe839#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xfa07e8639ee11739265caf079fb8f7d961bfe839#code) sets the same allowance from the holder's own call, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy that runs the ETollPass code. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, consumes the holder's nonce, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover (ECDSAUpgradeable.sol, line 139), requires it to equal the holder (line 72) and calls _approve. approve (ERC20Upgradeable.sol, lines 141-144) calls the same _approve for the caller. _approve (lines 313-318) has no pause check; the pause hook sits on _beforeTokenTransfer (ETollPass.sol, line 58), so a pause would stop transfers, not permit. Guards on the signed path are the caller's deadline and the holder's own nonce; neither is contract state an owner sets. initialize grants DEFAULT_ADMIN_ROLE to 0xa385...47a0 and mints it the supply (lines 28-36); that role authorises upgrades (line 65), pause and mint. At the block the token is not paused and the full supply of 1e27 base units exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ECDSA (lines 71-72) and the implementation's bytecode holds neither 0x1626ba7e nor its one-bit shift 0x0b135d3f.
- Ruled out: a second signed function: permit is the only caller of ECDSA recovery in the implementation's source.
- Ruled out: a pause closing the signed path: _approve carries no whenNotPaused; only transfers, mints and burns go through the paused hook.
- Ruled out: whether 0xa385...47a0 still holds the admin role at the block was not read; the card names no role holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
