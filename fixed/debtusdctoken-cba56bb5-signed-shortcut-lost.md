---
id: debtusdctoken-cba56bb5-signed-shortcut-lost
format: 2
title: DebtUSDC holders whose accounts take real code lose permit; approve stays
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed approval; approve stays open, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcba56bb5fecc6a3d35393f8dffdd28af02ef1748'
  name: DebtUSDCToken
  project: usual
  code: verified
  code_url: https://etherscan.io/address/0xe2d2903ee7e9305412c272af73844c3edc32f443#code
  proxy_of: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  copies: 2
  family: f978c660eac5c16425c1750392610bbf
  upgradeable: 'yes'
  admin: '0x747380cec551b8055558e00323ecd23cd78428b3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that permit stops for an account that takes real code, and that approve from that account still
  works.
evidence_level: source
checks:
- id: inherits
  source: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  file: src/token/DebtUSDC.sol
  line: 32
  has: contract DebtUSDCToken is ERC20PausableUpgradeable, ERC20PermitUpgradeable, IDebtUSDC {
  says: the token inherits OpenZeppelin's permit
  for:
  - what
- id: team
  source: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  file: src/token/DebtUSDC.sol
  line: 31
  has: /// @author  Usual Tech team
  says: the verified source names Usual as its author
  for:
  - project
  - what
- id: permit-recover
  source: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-gas
  source: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin with no fixed gas amount
  for:
  - notes
- id: impl-slot
  storage: '0xcba56bb5fecc6a3d35393f8dffdd28af02ef1748'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  says: the proxy's EIP-1967 implementation is the verified DebtUSDCToken code
  for:
  - evidence-3
  - what
- id: in-use
  call: '0xcba56bb5fecc6a3d35393f8dffdd28af02ef1748'
  fn: name()(string)
  is: DebtUSDC
  says: 'the proxy was initialized: the token has a name'
  for:
  - what
- id: supply
  call: '0xcba56bb5fecc6a3d35393f8dffdd28af02ef1748'
  fn: totalSupply()(uint256)
  is: '0'
  says: no DebtUSDC is in circulation at the block
  for:
  - what
- id: mint
  source: '0xe2d2903ee7e9305412c272af73844c3edc32f443'
  file: src/token/DebtUSDC.sol
  lines:
  - 108
  - 118
  has: $.registryAccess.onlyMatchingRole(DEBT_USDC_MINT_ROLE);
  says: mint issues new tokens when the caller holds the registry's mint role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cba56bb5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Usual''s DebtUSDC proxy: permit recovers with ECDSA only and must match the owner, beside approve
    for the caller; no supply at the block, and the registry''s mint role can issue more, so it is dormant. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer to be the owner (permit-recover, permit-owner); approve sets the caller's allowance (approve); the proxy runs this code (impl-slot); team named (team)"
  claims: "f82001db7f8ba1876191c5b9b7e5e9c636393a977b97838a467e585b8e63b31f"
related: []
---

## What happens

Usual's DebtUSDC token lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. No DebtUSDC is in circulation at the block; the registry's mint role can issue more.

## Evidence

- [permit](https://etherscan.io/address/0xe2d2903ee7e9305412c272af73844c3edc32f443#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xe2d2903ee7e9305412c272af73844c3edc32f443#code) sets the caller's own allowance and takes no signature.
- The [token's proxy](https://etherscan.io/address/0xcba56bb5fecc6a3d35393f8dffdd28af02ef1748#code) runs this code.

## Reviewer notes

### Mechanism

The proxy delegates to DebtUSDCToken, which inherits OpenZeppelin 5 ERC20PermitUpgradeable. permit (lines 47-70) checks the deadline, hashes the EIP-712 struct with the owner's next nonce, recovers the signer with ECDSA.recover (the ecrecover builtin, all gas forwarded) and reverts unless the signer equals the owner named in the call; it then calls _approve(owner, spender, value). approve (lines 143-147) calls the same _approve for msg.sender with no signature. _approve does not pass through _update, so the pause, which guards _update, stops neither path. The guards on the signed path are the signature's own deadline and the owner's nonce; no contract-wide flag, window or cap. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; it still approves directly. mint, burn, burnFrom, pause and unpause check a registry role against msg.sender and recover nothing. At block 26,438,999 the proxy is initialized (name() is DebtUSDC) and totalSupply is 0, so the path is dormant, not closed: mint (lines 108-118) can issue new tokens to holders who could then permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: permit accepts only signer == owner (lines 64-67) and asks no ERC-1271 interface; a holder with real code cannot sign here.
- Ruled out: direct-path: approve (ERC20Upgradeable lines 143-147) gives the same allowance by a direct call, so this is a notice, not a lock.
- Ruled out: breaks-by-itself: ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 142), which forwards all gas; no fixed gas amount, and the dossier lists no replay for this family.
- Ruled out: rechecked-later: the permit is checked in the same call that uses it; no other party holds a signature checked later.
- Ruled out: pause: ERC20PausableUpgradeable guards _update (transfers, mint, burn), not _approve, so neither permit nor approve depends on the pause.
- Ruled out: unused-implementation: this address is the EIP-1967 proxy, not the implementation, and it is initialized: name() through the proxy reads DebtUSDC at the block.
- Ruled out: copies: the dossier counts 2 addresses with this code but lists none in `copies`; the other address is not reviewed on this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
