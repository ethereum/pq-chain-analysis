---
id: cf-30c80b0e-signed-shortcut-lost
format: 2
title: CF token holders whose accounts take real code lose delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses delegateBySig; delegate still delegates the same
  votes directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  name: CF
  code: verified
  code_url: https://etherscan.io/address/0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25d4a65774643a1b4225ebfbd1aff646089a3545'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell CF holders whose accounts will take real code to delegate votes with delegate; delegateBySig stops
  working for them.
evidence_level: source
checks:
- id: ecrecover-sig
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  line: 965
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the delegation signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-check
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  lines:
  - 966
  - 969
  has: signatory != address(0),
  says: delegateBySig reverts when ecrecover returns no address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-by-sig
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  line: 978
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the recovered signer's votes to delegatee
  for:
  - evidence-1
  - what
- id: delegate-direct
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  lines:
  - 930
  - 932
  has: return _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 signature check
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - what
- id: supply
  call: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: minter-count
  call: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: mintersLength()(uint256)
  is: '1'
  says: one minter is recorded at the block
  for:
  - evidence-3
  - what
- id: minter-address
  call: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: minters(uint256)(address)
  args:
  - 0
  is: '0x2452022CDDFAc5DF31833A947149bbA1E24e2048'
  says: the recorded minter is 0x2452022CDDFAc5DF31833A947149bbA1E24e2048
  for:
  - evidence-3
  - what
- id: minter-flag
  call: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: isMinter(address)(bool)
  args:
  - '0x2452022CDDFAc5DF31833A947149bbA1E24e2048'
  is: true
  says: that minter is authorized to mint
  for:
  - evidence-3
  - what
- id: mint-open
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  lines:
  - 1137
  - 1140
  has: 'require(isMinter[_msgSender()], "CF: caller is not an operator for CF");'
  says: mint lets an authorized minter create tokens
  for:
  - notes
- id: cap
  call: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: cap()(uint256)
  is: '1000000000000000000000000'
  says: the minting cap is 1,000,000 CF
  for:
  - notes
- id: owner
  call: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  fn: owner()(address)
  is: '0x25D4a65774643A1b4225ebFbd1AFF646089A3545'
  says: the owner at the block is 0x25D4a65774643A1b4225ebFbd1AFF646089A3545
  for:
  - notes
- id: owner-eoa
  code: '0x25d4a65774643a1b4225ebfbd1aff646089a3545'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x25d4a65774643a1b4225ebfbd1aff646089a3545'
  min: 1
  says: the owner has sent transactions, so it is live
  for:
  - notes
- id: authorize-minter
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  lines:
  - 1142
  - 1149
  has: function authorizeMinter(address minter) public onlyOwner
  says: the owner can authorize more minters
  for:
  - notes
- id: not-proxy
  storage: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: permit-amount
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  line: 892
  has: uint256 amount;
  says: permit declares its amount variable without assigning it
  for:
  - notes
- id: permit-approve
  source: '0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c'
  file: CF.sol
  line: 922
  has: _approve(owner, spender, amount);
  says: permit approves that unassigned amount, which is always zero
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
- who: r-30c80b0e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CF token at 0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c has delegateBySig recovering the signer
    with ecrecover and delegating that account''s votes, beside a direct delegate call; no ERC-1271 path exists.
    A holder whose account takes real code loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness).
    The token is dormant at the block (totalSupply 0) but not closed: one minter is authorized and the owner is
    live. The permit function is present but broken (amount is never assigned, so it approves zero) and is not cited.
    Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ecrecover and delegates the signer's votes, delegate is the direct path, no ERC-1271 selector exists, totalSupply is 0 with one authorized minter, and the permit path is broken; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "df970cbb7d1ce2db6568aa29e9bfda30413e3d47d4e357766933845f7f8be457"
related: []
---

## What happens

CF is an ERC20 token whose delegateBySig delegates a holder's votes on an ECDSA signature; delegate does the same by direct call. A holder whose account takes real code loses delegateBySig but keeps delegate; an EIP-7702 delegation keeps working. No tokens exist yet; one minter is authorized.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c#code) recovers the signer with ecrecover, rejects a zero recovery, and delegates that account's votes.
- [delegate](https://etherscan.io/address/0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c#code) delegates the caller's own votes directly, with no signature.
- [The token](https://etherscan.io/address/0x30c80b0ef1936d461be5b7ac7ea0f630c9fcc79c#readContract) has no supply at the block, and one minter is authorized.

## Reviewer notes

### Mechanism

CF inherits ERC20Voteable. delegateBySig (CF.sol lines 943-979) hashes the EIP-712 Delegation struct, recovers signatory with ecrecover (line 965), reverts when signatory is address(0) (lines 966-969), checks the nonce and expiry, then calls _delegate(signatory, delegatee) (line 978). delegate (lines 930-932) calls _delegate(_msgSender(), delegatee). There is no ERC-1271 branch, and the runtime code holds neither isValidSignature selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so delegateBySig reverts for such a holder, while an EIP-7702 delegation still recovers. At the block totalSupply is 0, one minter 0x2452022CDDFAc5DF31833A947149bbA1E24e2048 is authorized (isMinter true, mintersLength 1), the cap is 1,000,000 CF, and the owner 0x25D4a65774643A1b4225ebFbd1AFF646089A3545 is an account with no code (nonce 26) that can authorize or revoke minters. permit (lines 883-924) also recovers the holder, but its local uint256 amount (line 892) is never assigned and is passed to _approve (line 922), so permit approves zero and is not a working signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with real code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch (CF.sol lines 943-979).
- Ruled out: a failure with nobody migrating: delegateBySig calls ecrecover directly with all remaining gas, there is no fixed gas amount, and the dossier lists no replay; nothing here fails at activation.
- Ruled out: permit as a working signed path: permit declares uint256 amount without assigning it (line 892) and approves that amount (line 922), so it always sets an allowance of zero; only delegateBySig works.
- Ruled out: the signed path closed for good: totalSupply is 0 at the block, but one minter is authorized and mint (lines 1137-1140) lets it mint up to the 1,000,000 CF cap; the token is dormant, not closed.
- Ruled out: a proxy or a copy: the EIP-1967 implementation slot is empty, and the dossier gives this address alone with no copies.
- Ruled out: a loss beyond the signed path: delegate (lines 930-932) reaches the same delegation without a signature, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
