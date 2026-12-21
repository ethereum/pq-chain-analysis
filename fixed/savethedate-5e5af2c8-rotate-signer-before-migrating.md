---
id: savethedate-5e5af2c8-rotate-signer-before-migrating
format: 2
title: Signing owner key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A recovered address is compared with owner(); transferOwnership replaces the owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  name: SaveTheDate
  code: verified
  code_url: https://etherscan.io/address/0x5e5af2c86b9114d7884a81228d342318c54a0815#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  file: SaveTheDate.sol
  line: 1945
  has: contract SaveTheDate is
  says: the contract declaration
  for:
  - name
- id: hdr-mint
  source: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  file: SaveTheDate.sol
  line: 2454
  has: function mintDate(DateToMint calldata tokenDate
  says: mintDate header
  for:
  - what
- id: call-disc
  source: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  file: SaveTheDate.sol
  line: 2462
  has: _validateDiscount(tokenDate)
  says: the line in mintDate that calls _validateDiscount when isRandom is set and the caller is not exempt
  for:
  - what
- id: hdr-disc
  source: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  file: SaveTheDate.sol
  line: 2658
  has: function _validateDiscount(
  says: _validateDiscount header
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  file: SaveTheDate.sol
  line: 2662
  has: return (owner() == ECDSA.recover(hash, tokenDate.pass));
  says: the recovered address is compared with owner()
  for:
  - evidence-1
  - justification
  - what
- id: whole-disc
  source: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  file: SaveTheDate.sol
  lines:
  - 2658
  - 2666
  has: return (owner() == ECDSA.recover(hash, tokenDate.pass));
  says: 'the whole body of _validateDiscount: one recover and one comparison with owner()'
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  file: SaveTheDate.sol
  line: 736
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: transferOwnership is declared onlyOwner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  fn: owner()(address)
  is: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
  says: owner() at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
  is: 76
  says: the owner account has sent 76 transactions
  for:
  - what
- id: susp
  call: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  fn: suspendedSale()(bool)
  is: false
  says: suspendedSale reads false
  for:
  - what
- id: phase
  call: '0x5e5af2c86b9114d7884a81228d342318c54a0815'
  fn: salesPhase()(uint8)
  is: 1
  says: salesPhase reads 1
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5e5af2c8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A recovered address is compared with owner(); transferOwnership replaces
    the owner. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 2462 and 2658-2666 show owner() compared with one recover; onlyOwner transferOwnership, owner code/nonce and suspendedSale/salesPhase guards were read."
  claims: "293173c60dc79351add9f5cd713b8169757292192840950e6ffd8af0156030ab"
related: []
---

## What happens

mintDate calls _validateDiscount for isRandom mints from non-exempt callers; it compares the recovered address with owner(). The owner is an address with no code that has sent 76 transactions; transferOwnership, declared onlyOwner, replaces it. suspendedSale reads false; salesPhase reads 1.

## Evidence

- [_validateDiscount](https://etherscan.io/address/0x5e5af2c86b9114d7884a81228d342318c54a0815#code) compares the address recovered from the signature with owner().

## Reviewer notes

### Mechanism

hdr-mint and call-disc show mintDate calling _validateDiscount; whole-disc and cmp show its one recovery compared with owner(); setter and owner show who can replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch in the signed function: whole-disc shows the whole body of _validateDiscount.

### Questions

- Which callers pass mintDate's presale and eligibility requirements depends on caller inputs and the merkle root, which are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
