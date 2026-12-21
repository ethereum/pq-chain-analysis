---
id: bsuoft-5243c496-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  name: BsuOFT
  code: verified
  code_url: https://etherscan.io/address/0x5243c4961917c33d71f1c1765f2e87e9def2f741#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a35fcb4b5d93fec172a26b2c73573be26f639be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: name
  source: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  file: contracts/BsuOFT.sol
  line: 28
  has: contract BsuOFT is Ownable, Pausable, OFT, ERC20Permit,ERC20Burnable, Fee {
  says: the contract is declared BsuOFT
  for:
  - name
- id: recover
  source: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-guard
  source: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  file: ERC20Permit.sol
  lines:
  - 61
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  file: ERC20.sol
  lines:
  - 126
  - 129
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - evidence-2
- id: approve-direct
  call: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: true
  says: approve from a holder with no signature succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: supply
  call: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0 at the block
  for:
  - what
- id: permit-live
  call: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cfe564a2610684aecc939aacc0e7801819cc6dea95e39c401075638e74a3282ab42bae5df0efd934c289bb1047e1bc71a521ece0321bf4f4b9024bc09f1cbf18e'
  is: 0x
  says: permit with a valid signature by the holder's key executes
  for:
  - notes
- id: stub-bad
  call: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xfe564a2610684aecc939aacc0e7801819cc6dea95e39c401075638e74a3282ab'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the holder, a bad signature still reverts with the invalid-signer error
  for:
  - what
- id: nostub-bad
  call: '0x5243c4961917c33d71f1c1765f2e87e9def2f741'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xfe564a2610684aecc939aacc0e7801819cc6dea95e39c401075638e74a3282ab'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: the same call without code at the holder reverts the same way
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5243c496, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and reverts unless signer == owner (ERC20Permit.sol:61-64); no isValidSignature selector; stub-bad matches nostub-bad; approve-direct succeeds."
  claims: "e027e3e511d6bc5ae85cab8c315c37106e52b51b3c2844904d068e25bd64211a"
related: []
---

## What happens

This token's permit accepts a signature only if ECDSA recovers the holder's own address; it never asks the holder's account through ERC-1271. A holder whose account takes real code loses permit; approve from the holder still works. Total supply is 0 at the block, so no one holds tokens yet.

## Evidence

- [permit](https://etherscan.io/address/0x5243c4961917c33d71f1c1765f2e87e9def2f741#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x5243c4961917c33d71f1c1765f2e87e9def2f741#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

recover and permit-guard show permit recovering the signer with ECDSA and requiring it to equal the holder. permit-live shows a valid signature by a throwaway key accepted. stub-bad and nostub-bad are the same call with a bad signature, with and without code at the holder that answers the ERC-1271 magic value: both revert with the invalid-signer error, so the code is not asked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: no-1271 and no-1271-legacy find neither selector, and stub-bad matches nostub-bad.
- Ruled out: An EIP-7702 delegation is not tested here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
