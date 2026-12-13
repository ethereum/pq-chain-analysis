---
id: testclaim-5773303a-7702-own-key-only
format: 2
title: Rescue account logic stops accepting its own key once run as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account runs this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  name: testclaim
  code: verified
  code_url: https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb5136a6956bb5da7bce4465c194d5b60e8c8e110'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Tell users to finish rescues and keep their EIP-7702 delegation before their accounts take real code.
evidence_level: source
checks:
- id: isvalid
  source: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  file: src/testclaim.sol
  lines:
  - 300
  - 304
  has: if (_recover(hash, signature) == address(this)) return 0x1626ba7e;
  says: isValidSignature accepts only a signature that recovers to the account the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegation
  source: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  file: src/testclaim.sol
  line: 771
  has: valid := and(eq(first3, 0xef0100), eq(codeAddr, self))
  says: the relay requires the account's code to be an EIP-7702 delegation to this contract
  for:
  - action
  - evidence-2
  - justification
- id: delegation-revert
  source: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  file: src/testclaim.sol
  line: 776
  has: if (!valid) revert NotDelegatedTotestclaim();
  says: an account without that delegation is refused
  for:
  - evidence-2
- id: recover-rescue
  source: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  file: src/testclaim.sol
  line: 721
  has: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
  says: rescue proceeds only when the signature recovers to the account named in the call
  for:
  - what
  - whose
- id: execute-self
  source: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  file: src/testclaim.sol
  line: 571
  has: if (msg.sender != _SELF) revert Unauthorized();
  says: the account's sweep runs only when this contract calls it
  for:
  - what
  - whose
- id: rescue-tx
  tx: '0xf5c32d99558327c68a61ac84315a917383e1524bcf3ea3d393c4bec957e58e50'
  to: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  ok: true
  says: a real rescue call to this contract succeeded
  for:
  - evidence-3
- id: not-paused
  call: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  fn: paused()(bool)
  is: false
  says: the relay is not paused at the block
  for:
  - notes
- id: owner
  call: '0x5773303a580ebb18179aae36dc36d29d4604469c'
  fn: owner()(address)
  is: '0xb5136a6956bb5da7bce4465c194d5b60e8c8e110'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0xb5136a6956bb5da7bce4465c194d5b60e8c8e110'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5773303a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: testclaim is EIP-7702 rescue logic: its relay sweeps a delegated account''s tokens on that account''s
    own EIP-712 signature, and its isValidSignature accepts only signatures that recover to the account itself.
    PQ-20, INFORMATIONAL: nothing breaks under EIP-8151 unless an account runs this logic as real code (the relay
    requires an exact EIP-7702 delegation first). Kept as the author wrote it; the refuter agreed on every part,
    and I read the sheet''s checks. The address''s entry-by-own-signature-only row does not fit this code (nothing
    registers or admits an account) and is covered by this card.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only ecrecover == address(this) (src/testclaim.sol:302); relay requires a 7702 delegation (lines 771-776); rescue tx succeeded"
  claims: "a3fc3ecce8d09b7a0f5ccad248b5fe6285374c2f72ef1a6c9d9bb01de03b6bd2"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isvalid and delegation re-read: isValidSignature accepts only recover == address(this) and the relay requires an exact EIP-7702 delegation, so nothing breaks until real code; all checks matched"
  claims: "a3fc3ecce8d09b7a0f5ccad248b5fe6285374c2f72ef1a6c9d9bb01de03b6bd2"
related: []
---

## What happens

This EIP-7702 account logic lets a relay sweep a compromised account's tokens to a safe wallet on the account's own signature. Its ERC-1271 check accepts only signatures that recover to the account itself, so an account running it as real code gets none accepted.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code) answers valid only when the signature recovers to the account the code runs at.
- [The relay](https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code) serves only accounts whose code is an EIP-7702 delegation to this contract, which still recover.
- [A real rescue](https://etherscan.io/tx/0xf5c32d99558327c68a61ac84315a917383e1524bcf3ea3d393c4bec957e58e50) through this relay succeeded on the account's own signature.

## Reviewer notes

### Mechanism

In delegated context (address(this) != _SELF), isValidSignature (line 302) returns the ERC-1271 magic value only when _recover, a plain ecrecover with all gas forwarded (line 984), returns address(this). Under EIP-8151 that recovery is empty for an account with real code, so such an account running this logic answers every signature as invalid. The relay functions moveERC20, moveNFT and rescue run at the contract itself: each calls _verifyDelegation, which requires the account's code to be exactly the 23-byte EIP-7702 indicator pointing to this contract (lines 771-776), then recovers the account's EIP-712 signature (line 721 for rescue) and calls the account, whose execute functions accept only this contract as caller (line 571). Delegated accounts still recover under EIP-8151, so the relay is unchanged; an account with real code is refused by the delegation check whether or not EIP-8151 applies. At the block the contract is not paused and its owner is an account without code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: _recover calls ecrecover through Solidity, which forwards all gas (line 984).
- Ruled out: a break with nobody migrating: every relay recovery comes after the delegation check (lines 771-776), and EIP-8151 still recovers delegated accounts; the dossier lists no replay.
- Ruled out: a second key or a stored signer for the account: isValidSignature compares only with address(this) (line 302).
- Ruled out: the entry-by-own-signature-only row: no function here registers or admits an account; the relay recovers the account named in the call to move its own tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
