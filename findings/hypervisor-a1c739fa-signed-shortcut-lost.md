---
id: hypervisor-a1c739fa-signed-shortcut-lost
format: 2
title: Permit approvals depend on an ECDSA recovery of the owner
status: confirmed
severity: INFORMATIONAL
justification: permit approves after an ECDSA recovery equal to the owner argument; approve is a separate direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  name: Hypervisor
  code: verified
  code_url: https://etherscan.io/address/0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5#code
  copies: 4
  family: 899dcee02cad8fdb5c41b32726182718
  upgradeable: 'no'
  admin: '0x3e738bef54e64be0c99759e0c77d9c72c5a8666e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: contracts/Hypervisor.sol
  says: the contract declaration line
  has: contract Hypervisor is IVault
  line: 27
  for:
  - name
- id: permit-head
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  says: permit is declared here
  has: function permit(address owner, address spender
  line: 40
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  says: the whole permit body calls the ECDSA library's recover
  has: ECDSA.recover(hash, v, r, s)
  lines:
  - 40
  - 62
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  says: permit reverts when the block time is past its deadline argument
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  line: 42
  for:
  - notes
- id: match
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  says: permit requires the recovered address to equal the owner argument
  has: require(signer == owner,
  line: 58
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  says: permit raises the owner's nonce
  has: _nonces[owner].increment();
  line: 60
  for:
  - notes
- id: act
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  says: permit approves the spender for the owner
  has: _approve(owner, spender, value);
  line: 61
  for:
  - justification
  - what
- id: ecrecover
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  says: the library's recover calls ecrecover
  has: address signer = ecrecover(hash, v, r, s);
  line: 67
  for:
  - evidence-1
  - justification
  - what
- id: approve-head
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  says: approve is declared here
  has: function approve(address spender, uint256 amount)
  line: 134
  for:
  - evidence-2
- id: approve-act
  source: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  says: approve approves the spender for the message sender
  has: _approve(_msgSender(), spender, amount);
  line: 135
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() reads 0 here
  for:
  - what
- id: valid
  call: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b83632a242ec286971d1b7bce899920ae8c4c2eb53efc989c4d3398dd88e2309929454dab1cd79ded3c765bd3f5e3f3ee7efcbcae79770daf5f96d42571a4e177'
  is: 0x
  says: permit with a throwaway key's valid signature returns
  for:
  - what
- id: changed
  call: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b83632a242ec286971d1b7bce899920ae8c4c2eb53efc989c4d3398dd88e2309929454dab1cd79ded3c765bd3f5e3f3ee7efcbcae79770daf5f96d42571a4e177'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts with that message
  for:
  - what
- id: changed-code
  call: '0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b83632a242ec286971d1b7bce899920ae8c4c2eb53efc989c4d3398dd88e2309929454dab1cd79ded3c765bd3f5e3f3ee7efcbcae79770daf5f96d42571a4e177'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the changed call reverts the same way when the owner address holds code that answers the ERC-1271 magic
    value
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
- who: r-0xa1c739fa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit approves after an ECDSA recovery equal to the owner argument; approve
    is a separate direct call.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:40-62) recovers via ECDSA (ecrecover, ECDSA.sol:67), requires signer == owner (l.58) then _approve; direct approve (ERC20.sol:134-135) remains."
  claims: "830da1e9f1bbaf34d8d07e3ad9d33677f20df62da301f8936d672cad5df4459b"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner argument before it approves the spender. totalSupply() reads 0. A valid permit signature returns; the same call with a changed value reverts. Neither ERC-1271 selector is in the code.

## Evidence

- [permit](https://etherscan.io/address/0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5#code) recovers the signer through ECDSA and requires it to equal the owner argument.
- [approve](https://etherscan.io/address/0xa1c739fa2fdfdd7049e385d60d4921ef7226daa5#code) approves the spender for the message sender.

## Reviewer notes

### Mechanism

permit-head, permit-body and match show the signed path: ECDSA.recover, then equality with the owner argument; act approves. ecrecover shows the recovery call. approve-head and approve-act show the direct twin. deadline and nonce show the guards read; valid, changed and changed-code show the path runs for a valid signature and reverts the same way for a changed value with or without code at the owner address. no-1271 and no-1271-legacy show neither selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 branch: no-1271 and no-1271-legacy read both selectors absent, and changed-code reverts as changed does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
