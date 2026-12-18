---
id: contract-b8c3b7a2-signed-shortcut-lost
format: 2
title: 1INCH yVault holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working only for a holder who moves to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8c3b7a2a618c552c23b1e4701109a9e756bab67'
  project: yearn-finance
  label: 'Yearn: yCRV/1Inch Vault'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8c3b7a2a618c552c23b1e4701109a9e756bab67#code
  copies: 18
  family: 0ec7b785411cb075dc7a62cdfd46a34d
value:
  usd: 4866
  whose: users
  basis: held
activity:
  txs_90d: 236
impact: liveness
action: Tell share holders whose accounts take real code to call approve instead of signing a permit.
evidence_level: source
checks:
- id: forwarder
  bytecode: '0xb8c3b7a2a618c552c23b1e4701109a9e756bab67'
  has: 73986b4aff588a109c09b50a03f42e4110e29d353f5af4
  says: the address delegate-calls the fixed implementation 0x986b4aff588a109c09b50a03f42e4110e29d353f
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-ec
  source: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  file: Vyper_contract.vy
  line: 749
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature that recovers the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  file: Vyper_contract.vy
  line: 750
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  file: Vyper_contract.vy
  lines:
  - 667
  - 679
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: shares
  source: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  file: Vyper_contract.vy
  line: 860
  has: 'shares: uint256 = self._issueSharesForAmount(recipient, amount)'
  says: deposits issue shares to the depositor, so the vault's assets belong to its users
  for:
  - what
  - whose
- id: token
  call: '0xb8c3b7a2a618c552c23b1e4701109a9e756bab67'
  fn: token()(address)
  is: '0x111111111117dc0aa78b770fa6a738034120c302'
  says: the vault's token is 1INCH
  for:
  - what
  - whose
- id: held
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb8c3b7a2a618c552c23b1e4701109a9e756bab67'
  is: '71101802889992403115602'
  says: the vault holds 71,101.80 1INCH at the block
  for:
  - what
  - whose
- id: supply
  call: '0xb8c3b7a2a618c552c23b1e4701109a9e756bab67'
  fn: totalSupply()(uint256)
  is: '66482783161224731137368'
  says: 66,482.78 vault shares are outstanding at the block
  for:
  - notes
- id: shutdown
  call: '0xb8c3b7a2a618c552c23b1e4701109a9e756bab67'
  fn: emergencyShutdown()(bool)
  is: 'false'
  says: the vault is not in emergency shutdown
  for:
  - notes
- id: full-gas
  bytecode: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  has: 60015afa
  says: the precompile is called with all remaining gas
  for:
  - notes
- id: team
  source: '0x986b4aff588a109c09b50a03f42e4110e29d353f'
  file: Vyper_contract.vy
  line: 5
  has: '@author yearn.finance'
  says: the verified source the vault runs names yearn.finance as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8c3b7a2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The 1INCH yVault at this address is a Vyper forwarder
    to Yearn''s vault 0x986b4aff (0.3.2); its permit (line 749) accepts only an ECDSA signature that recovers the
    owner, with no ERC-1271 path, while approve (lines 667-679) works directly. It holds 71,101.80 1INCH with 66,482.78
    shares outstanding. Project yearn-finance rests on the implementation''s @author line. The refuter agreed, with
    no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == owner (Vyper_contract.vy:749) with no ERC-1271; approve (line 677) sets the caller's allowance directly; forwarder and state checks pass"
  claims: "dad69238c1f51b8d7b58dfd0ec87a52bc21f390afd87c9d99b753bddb38ff4ec"
related: []
---

## What happens

This Yearn vault holds its users' 1INCH and lets a share holder approve a spender by calling approve or by signing a permit. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x986b4aff588a109c09b50a03f42e4110e29d353f#code), the code this vault runs, requires `ecrecover(digest, v, r, s) == owner`, with no other check for the owner.
- [approve](https://etherscan.io/address/0x986b4aff588a109c09b50a03f42e4110e29d353f#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 51-byte Vyper forwarder that delegate-calls a fixed target, 0x986b4aff588a109c09b50a03f42e4110e29d353f, the verified Yearn Token Vault (API 0.3.2). Through it the vault is named 1INCH yVault (yv1INCH), its token is 1INCH, 66,482.78 shares are outstanding and it holds 71,101.80 1INCH, equal to totalAssets; emergencyShutdown is false. permit (lines 712-753) builds the EIP-712 digest with the owner's nonce, unpacks r, s, v and asserts ecrecover(digest, v, r, s) == owner (line 749), then sets allowance[owner][spender] (line 750). approve (line 677), increaseAllowance and decreaseAllowance set the caller's own allowance without a signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. The precompile is called with all remaining gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit's only owner check is line 749.
- Ruled out: another signed function: line 749 is the only ecrecover in the source.
- Ruled out: a break with nobody migrating: the implementation calls the precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), not a fixed amount.
- Ruled out: a signature checked again later: a permit only sets an allowance in the same call; nobody relies on the signature afterwards.
- Ruled out: an unused address: the vault has 66,482.78 shares outstanding and holds 1INCH; emergencyShutdown is false, and permit does not depend on it.
- Ruled out: the implementation itself: it was initialized as a separate vault with another token (0xa3d87fffce63b53e0d54faa1cc983b7eb0b74a9c); this card covers only this forwarder address and its own state. Other copies of the code are their own rows.
- Ruled out: stating proxy_of: the forwarder keeps its target in its code, not in a storage slot or a getter, so the bytecode check 'forwarder' backs it in the mechanism only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
