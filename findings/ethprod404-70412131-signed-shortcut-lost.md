---
id: ethprod404-70412131-signed-shortcut-lost
format: 2
title: ethprod404 holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Holders who move to real code lose permit only; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  name: ethprod404
  code: verified
  code_url: https://etherscan.io/address/0x7041213163e8445c24afa1c4c3514ac8a8e7a90c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x037287a8844835e663c392d7f86eb2dbf2a14a98'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  file: contracts/ERC404.sol
  line: 384
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the EIP-712 Permit digest with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  file: contracts/ERC404.sol
  lines:
  - 408
  - 412
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct-approve
  source: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  file: contracts/ERC404.sol
  line: 200
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-route
  source: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  file: contracts/ERC404.sol
  line: 168
  has: return erc20Approve(spender_, valueOrId_);
  says: approve sends an ERC-20 amount to erc20Approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  is: contract
  says: the address holds contract code at the block
  for:
  - what
- id: sel-permit
  selector: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: sel-approve
  selector: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  fn: erc20Approve(address,uint256)
  says: the runtime code has erc20Approve
  for:
  - what
- id: no-1271
  selector: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function of its own; the source asks no signer through ERC-1271
  for:
  - what
- id: supply
  call: '0x7041213163e8445c24afa1c4c3514ac8a8e7a90c'
  fn: totalSupply()(uint256)
  is: '10000000000000000000'
  says: the token has a non-zero supply in base units, held by its holders
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-70412131, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. ethprod404 (verified ERC404): supply held. Refuter agreed; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC404.sol:384-412) sets allowance only for the ecrecover signer, no 1271 branch; approve/erc20Approve (168, 200) set the same allowance for msg.sender"
  claims: "4f3b6ee65679981166d02d20398e34681cf27d1d07d5a6b1b974d62edff565c6"
related: []
---

## What happens

This ERC-404 token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7041213163e8445c24afa1c4c3514ac8a8e7a90c#code) recovers the signer with ecrecover and sets an allowance only if it equals the named owner.
- [erc20Approve](https://etherscan.io/address/0x7041213163e8445c24afa1c4c3514ac8a8e7a90c#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC404.sol, lines 360-416) checks the deadline, rejects values in the ERC-721 id range and a zero spender, then recovers the EIP-712 Permit digest with the ecrecover built-in (line 384). It reverts unless the recovered address is non-zero and equals owner_ (line 408), then writes allowance[recoveredAddress][spender_] (line 412). There is no ERC-1271 or code-size branch. erc20Approve (lines 191-205) writes allowance[msg.sender][spender_] for the caller, and approve (lines 161-172) routes non-id values to it, so a holder whose account has real code sets the same allowance by a direct call. The ecrecover built-in forwards all remaining gas, so no gas amount is fixed in the code. The owner's functions (minterc404.sol, lines 82 and 92) set ERC-721 exemptions and the token URL; none touches allowances.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: the only ecrecover is line 384 and the source has no isValidSignature; the selector check re-reads the runtime code.
- Ruled out: an unused implementation: the constructor (minterc404.sol, lines 38-62) mints the supply at deployment; there is no initializer and no delegatecall in the source.
- Ruled out: a break with nobody migrating: permit uses the ecrecover built-in, which forwards all gas, so the higher recovery price alone fails nothing.
- Ruled out: a fault in the owner's powers: setERC721TransferExempt and setTokenURI (minterc404.sol, lines 82-94) cannot move tokens or set allowances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
