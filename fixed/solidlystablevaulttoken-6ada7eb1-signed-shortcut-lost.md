---
id: solidlystablevaulttoken-6ada7eb1-signed-shortcut-lost
format: 2
title: Vault token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  name: SolidlyStableVaultToken
  code: verified
  code_url: https://etherscan.io/address/0x6ada7eb156077d83713f83262d33450e2b0558c6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  file: contracts/TarotERC20.sol
  line: 136
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the permit signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  file: contracts/TarotERC20.sol
  line: 138
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be non-zero and equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-entry
  source: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  file: contracts/TarotERC20.sol
  lines:
  - 147
  - 167
  has: _approve(owner, spender, value);
  says: permit sets the owner's allowance after the signature check
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  file: contracts/TarotERC20.sol
  lines:
  - 84
  - 87
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: approve-sel
  selector: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - action
  - what
- id: no-1271
  selector: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a holder with code
  for:
  - what
- id: no-upgrade
  selector: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: gas-all
  bytecode: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  has: 81900390910190855afa1580156140b757
  says: the staticcall before the INVALID_SIGNATURE check forwards all remaining gas (GAS, STATICCALL)
  for:
  - notes
- id: init-domain
  call: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0cf7260d5e6d72a38fe3382812c76dc34e7a8adc5396e1f81885033f06eae16e'
  says: the domain separator is set, so _initialize ran and permit is live
  for:
  - what
- id: supply
  call: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  fn: totalSupply()(uint256)
  is: 5879
  says: the vault token's total supply at the block is 5,879 units
  for:
  - what
- id: zero-bal
  call: '0x6ada7eb156077d83713f83262d33450e2b0558c6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the 1,000-unit minimum locked at the zero address on the first mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ada7eb1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Vault token (verified), initialized; supply beyond the minimum, holders not identified, whose empty. Refuter
    agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (TarotERC20.sol:136-140, 147-167); approve sets msg.sender's allowance directly (84-87); no 1271; DOMAIN_SEPARATOR set, so live"
  claims: "bf02ad6d31405e6231a853edca354bb5004e1ba6dc400103dee3f49ea7a8569e"
related: []
---

## What happens

This vault token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit only; approve stays open, and an EIP-7702 delegation still works. Its supply is 5,879 units, 1,000 of them the minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x6ada7eb156077d83713f83262d33450e2b0558c6#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x6ada7eb156077d83713f83262d33450e2b0558c6#code) sets the caller's own allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (TarotERC20.sol, lines 147-167) calls _checkSignature (lines 109-141): it requires the deadline, builds the EIP-712 digest over DOMAIN_SEPARATOR and nonces[owner]++, recovers with ecrecover (line 136) and requires a non-zero result equal to the owner argument (lines 137-140); then _approve(owner, spender, value). approve (lines 84-87) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. Under EIP-8151 a holder whose account has real code no longer recovers, so only its permit stops; an EIP-7702 delegation still recovers. No other function of SolidlyStableVaultToken.sol or PoolToken.sol recovers a signature. DOMAIN_SEPARATOR is non-zero at the block, so the vault was initialized and permit is live. totalSupply is 5,879 and balanceOf(0x0) is 1,000, so 4,879 units sit with other accounts (not identified here). The ecrecover staticcall forwards all remaining gas (GAS then STATICCALL in the runtime code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas (GAS then STATICCALL, check gas-all), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature(bytes32,bytes) selector and _checkSignature (lines 109-141) has no code-size branch.
- Ruled out: a signature checked later after another party relied on it: permit uses the signature in the same call that checks it.
- Ruled out: an upgrade path: the code has no upgradeTo(address) selector and the tool reads upgradeable no.
- Ruled out: the msg.sender == tx.origin gate on getReward and reinvest (lines 328, 333) is not filed on its own; it is not a signed path.
- Ruled out: a dormant vault holding only the 1,000-unit minimum: totalSupply is 5,879 against 1,000 at the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
