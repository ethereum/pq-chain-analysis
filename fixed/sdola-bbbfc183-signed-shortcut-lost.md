---
id: sdola-bbbfc183-signed-shortcut-lost
format: 2
title: sDOLA vault holders with real code lose permit but can still approve
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost for accounts that take real code; approve still works by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbbfc183d57654c268bb2656bae98bfc502b12a1'
  name: sDola
  code: verified
  code_url: https://etherscan.io/address/0xbbbfc183d57654c268bb2656bae98bfc502b12a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: recover
  source: '0xbbbfc183d57654c268bb2656bae98bfc502b12a1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbbbfc183d57654c268bb2656bae98bfc502b12a1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be nonzero and equal the owner; there is no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbbbfc183d57654c268bb2656bae98bfc502b12a1'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 70
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-permit
  selector: '0xbbbfc183d57654c268bb2656bae98bfc502b12a1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - what
- id: sel-approve
  selector: '0xbbbfc183d57654c268bb2656bae98bfc502b12a1'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - what
- id: supply
  call: '0xbbbfc183d57654c268bb2656bae98bfc502b12a1'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has no shares at the block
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
- who: r-bbbfc183, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ddd28e962f00f81a96152745fa1eeb72320299c5ec2dca6ba758b61d6efc18f4"
related: []
---

## What happens

This sDOLA vault lets a share holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block the vault has no shares.

## Evidence

- [permit](https://etherscan.io/address/0xbbbfc183d57654c268bb2656bae98bfc502b12a1#code) recovers the signer with ecrecover and requires it to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

sDola inherits solmate ERC4626 and ERC20. ERC20.permit (lines 116-160) checks the deadline, recovers the signer with ecrecover over the EIP-712 Permit digest and requires a nonzero address equal to owner (line 154), then sets the allowance. There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code gets address(0) and the call reverts with INVALID_SIGNER. ERC20.approve (lines 68-74) sets the caller's allowance with no signature, so the holder keeps the same right by a direct call. ERC4626 adds no signed path. At block 26,438,999 totalSupply() is 0: no shares exist, so the path is dormant; gov() is a contract (0x926d...9d5b) and deposits are not paused by any flag in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 116-160).
- Ruled out: a rated issue: nothing here fails under the change with nobody migrating; the recovery gets all gas and the signature is not checked later by another party.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
