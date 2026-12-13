---
id: pendleuniethsy-c430db19-signed-shortcut-lost
format: 2
title: SY-uniETH holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; a direct approve call still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  name: PendleUniETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xc430db19339a3051192233b4c49f9ab3dc6d16b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 190
impact: liveness
action: Tell holders to use a direct approve call instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit sets the allowance only when the recovered signer is the owner, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code neither has nor calls the ERC-1271 function
  for:
  - notes
- id: not-paused
  call: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  fn: totalSupply()(uint256)
  is: '19525075291873834874'
  says: holders own 19.525 SY-uniETH
  for:
  - whose
- id: backing
  call: '0xf1376bcef0f78459c0ed0ba5ddce976f1ddf51f4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  is: '19525075291873834874'
  says: the contract holds 19.525 uniETH, the same amount as the SY supply its holders redeem
  for:
  - whose
- id: team
  source: '0xc430db19339a3051192233b4c49f9ab3dc6d16b7'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/BedRock/PendleUniETHSY.sol
  line: 7
  has: contract PendleUniETHSY is SYBase {
  says: the verified source names the contract as Pendle's SY wrapper of uniETH
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c430db19, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleUniETHSY (verified): permit checks ECDSA only, no ERC-1271; direct approve stays open;
    pause affects transfers only; holds 19.525 uniETH equal to its SY supply (users''). PQ-19, INFORMATIONAL (re-rated
    from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:49-52) requires ECDSA.recover == owner with no ERC-1271 branch; approve (PendleERC20.sol:129-133) sets msg.sender's allowance directly"
  claims: "d8f50f739346cfb03d7be449d87fdb3961fa74f35f424e8d786a77e86da407be"
related: []
---

## What happens

Pendle's SY-uniETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; approve keeps working, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc430db19339a3051192233b4c49f9ab3dc6d16b7#code) recovers the signer with ECDSA and sets the allowance only if it equals the owner.
- [approve](https://etherscan.io/address/0xc430db19339a3051192233b4c49f9ab3dc6d16b7#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin 4.x ECDSA.recover (ECDSA.sol line 139 calls the ecrecover precompile, Solidity forwarding all gas) and requires it to equal owner before _approve. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner. approve (PendleERC20.sol, lines 129-133) sets the allowance of msg.sender without a signature, so the same act stays open. The contract is not a proxy, holds 19.525 uniETH backing exactly the 19.525 SY-uniETH supply its holders own, and is not paused at the block (the pause only gates transfers through _beforeTokenTransfer, not approve or permit).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the isValidSignature(bytes32,bytes) selector is absent from the runtime code (check no-1271), and permit lines 49-52 have no other branch.
- Ruled out: a pause blocking the paths: paused() is false at the block (check not-paused), and the pause hook guards only token transfers.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards all gas (ECDSA.sol line 139); the dossier lists no replays.
- Ruled out: copies: the dossier lists none; the address is a standalone, non-proxy deployment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
