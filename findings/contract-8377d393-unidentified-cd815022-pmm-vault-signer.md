---
id: contract-8377d393-unidentified-cd815022-pmm-vault-signer
format: 2
title: PMM vault signs orders for a forged operator key; owner Safe can empty it
status: confirmed
severity: LOW
justification: The 2-of-5 owner Safe can unflag the operator with one setting; it cannot call setOperator itself.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  code: decompiled
  code_url: code/0xa8e68a7f3071f558cd361468c59fda71e402d48220b2a3338b462070e5491cb1.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
value:
  usd: 315195
  whose: operator
  basis: held
activity:
  txs_90d: 4101
impact: funds-loss
action: Unflag the ECDSA operator with setOperator before migrating, then move the inventory with multiSend.
evidence_level: bytecode
checks:
- id: unset
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  data: '0x558a729700000000000000000000000026979b49c7ddaf0cbdc48923f57cec2eaaae65f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  is: 0x
  says: a call from the owner Safe to setOperator(0x26979b49, false) succeeds at the block
  for:
  - action
  - justification
- id: op-cannot-set
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  data: '0x558a729700000000000000000000000026979b49c7ddaf0cbdc48923f57cec2eaaae65f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  reverts_with: '0x118cdaa700000000000000000000000026979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  says: the operator itself cannot call setOperator (owner only)
  for:
  - justification
- id: code
  code: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  is: contract
  bytes: 11390
  says: the vault holds contract code
  for:
  - what
- id: sel-isvalidsig
  selector: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: isValidSignature(bytes32,bytes)
  says: the vault exposes the ERC-1271 check
  for:
  - evidence-1
  - what
- id: errsig
  bytecode: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  has: '65727220736967'
  says: the signature check reverts with 'err sig' when the recovered signer is not an operator
  for:
  - evidence-1
  - what
- id: sel-setoperator
  selector: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: setOperator(address,bool)
  says: setOperator is in the code
  for:
  - evidence-2
  - justification
  - what
- id: sel-isoperator
  selector: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: isOperator(address)
  says: the vault keeps an operator list
  for:
  - evidence-1
  - what
- id: sel-multisend
  selector: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: multiSend(address[],address)
  says: multiSend sends the vault's tokens out
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: ownererr
  bytecode: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  has: 118cdaa7
  says: owner-only functions revert with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - justification
  - whose
- id: owner
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the owner is 0x91fd0998
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: safecode
  code: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  is: contract
  says: the owner is a contract (a Safe proxy)
  for:
  - justification
- id: threshold
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must sign
  for:
  - action
  - evidence-2
  - justification
- id: version
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is Safe 1.4.1
  for:
  - evidence-2
- id: op
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: isOperator(address)(bool)
  args:
  - '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  is: 'true'
  says: the key recovered in recent orders is an operator
  for:
  - what
- id: opcode
  code: '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  is: empty
  says: that operator is a plain key with no code
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (bytecode, proxy slots, Safe reads, deployer siblings, token flows)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: RefuterB44b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Re-rated for consistency with siblings 0xdd4bdbbb and 0x807cf9a7: the PMM vault''s operator key
    is ECDSA and forgeable, but the 2-of-5 owner Safe''s setOperator (checked live from the Safe) can unflag it,
    closing the forgeable path by a setting: LOW (previously settled MEDIUM on the reading that setOperator only
    swaps keys). Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: a real order's signature passes, and is refused with one digit changed or the operator unflagged; the 2-of-5 owner Safe can unflag it and take the inventory out."
  claims: "c1cd67c0e0c557abcc5a312afbd59498c5d848d35b346778198aeefc455f8776"
related: []
---

## What happens

This vault holds a market maker's inventory and signs PMM orders as an ERC-1271 maker. It accepts an order when an ECDSA signature recovers an operator the owner set, so a quantum attacker who recovers an operator key can approve orders that move its tokens.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code) returns the magic value only for a signature from a listed operator.
- [multiSend and setOperator](https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code) are owner-only; the owner is a 2-of-5 Safe 1.4.1.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) checks the signature length ('sig len less than 66', 'wrong length'), recovers the signer with ECDSA and requires it in the operator mapping read by isOperator ('err sig'); a 130-byte form also carries a deadline and a taker that must be tx.origin or whitelisted ('err sig 2'), which a forger satisfies by sending the transaction himself. Operators are set by setOperator. multiSend(address[],address), setOperator, transferOwnership and the PMM approval function revert with OwnableUnauthorizedAccount (0x118cdaa7) unless the caller is owner(), a Safe 1.4.1 with threshold 2 of 5 owners. The operator seen recovering in the last two weeks (0x26979b49) is an EOA with no code and is listed as operator. The vault is not a proxy, so the scheme cannot change in place; the owner can empty it with one transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the vault is not a proxy (tool facts), so the fix is moving the inventory, not an upgrade.
- Ruled out: an operator that is a contract asked through ERC-1271: the vault only recovers ECDSA (decompiled isValidSignature).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
