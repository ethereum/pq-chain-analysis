---
id: gobbybidenzelda100emu-4a6025ef-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit signatures come from ecrecover with no ERC-1271 selector in the code; the direct approve is
  declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  name: GobbyBidenZelda100Emu
  code: verified
  code_url: https://etherscan.io/address/0x4a6025ef87df31ef0dd28876f8408b3a9799ccef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: decl
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: src/WETH.sol
  has: contract GobbyBidenZelda100Emu is Ownable, ERC20
  says: the contract declaration
  line: 33
  for:
  - name
- id: permit-head
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: function permit(
  says: permit is declared here
  line: 328
  for:
  - what
- id: permit-body
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: pop(staticcall(gas(), 1, 0, 0x80, 0x20, 0x20))
  says: permit's body calls address 1 with the signature
  lines:
  - 328
  - 394
  for:
  - what
- id: recover
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: Prepare the ecrecover calldata.
  says: the call data prepared for ecrecover
  lines:
  - 370
  - 375
  for:
  - justification
  - what
- id: compare
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the returned address is compared with owner
  line: 381
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: if gt(timestamp(), deadline) {
  says: a block time after the deadline reverts
  line: 343
  for:
  - what
- id: store
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores value in the allowance slot
  lines:
  - 385
  - 388
  for:
  - evidence-1
- id: approve-head
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: function approve(address spender, uint256 amount)
  says: approve is declared here
  line: 146
  for:
  - justification
  - what
- id: approve-act
  source: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  file: lib/solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores amount in the allowance slot
  lines:
  - 146
  - 160
  for:
  - what
- id: no-1271
  selector: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code has no 0x1626ba7e selector
  for:
  - justification
  - what
- id: valid
  call: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  data: '0xd505accf0000000000000000000000005c957be5246ed6cd8bc269e081349749ad0c5058000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c23929f0b21200ed839674dd4758c9538a563cbf179977272a077d95dd97a34a467797781c379a68eb74719a0c333d311f2913ec42866eba5f623f9bd43f30afd'
  says: permit with the signature of a throwaway address, value 1 and the largest deadline runs
  is: 0x
  for:
  - what
- id: changed
  call: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  data: '0xd505accf0000000000000000000000005c957be5246ed6cd8bc269e081349749ad0c5058000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c23929f0b21200ed839674dd4758c9538a563cbf179977272a077d95dd97a34a467797781c379a68eb74719a0c333d311f2913ec42866eba5f623f9bd43f30afd'
  reverts_with: '0xddafbaef'
  says: the same signature with value 2 reverts with that data
  for:
  - what
- id: nonce
  call: '0x4a6025ef87df31ef0dd28876f8408b3a9799ccef'
  fn: nonces(address)(uint256)
  args:
  - '0x5C957Be5246Ed6CD8bc269e081349749AD0c5058'
  says: the throwaway address's nonce reads 0
  is: '0'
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
- who: r-0x4a6025ef, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit signatures come from ecrecover with no ERC-1271 selector in the code;
    the direct approve is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit (ERC20.sol 328-394, not overridden in WETH.sol) recovers via staticcall to address 1 and compares with owner (381); valid call runs with nonce 0 and the largest deadline, changed value reverts InvalidPermit (0xddafbaef); no 0x1626ba7e selector; direct approve declared and stores the allowance for msg.sender (146-160), the same act. Live state shown by the valid call."
  claims: "b0b1c9d871e321e4d1dae5453df86cdd8471a6021d3766a55b24d200ffac65dd"
related: []
---

## What happens

permit recovers the signer with ecrecover and compares the recovered address with owner. A valid signature with the largest deadline runs; a changed value reverts. The holder's direct approve call is declared. The code has no ERC-1271 selector.

## Evidence

- [permit](https://etherscan.io/address/0x4a6025ef87df31ef0dd28876f8408b3a9799ccef#code) compares the recovered address with owner, then stores the allowance.

## Reviewer notes

### Mechanism

permit-body, recover and compare show the recovery and the comparison; store the allowance write; approve-head and approve-act the direct twin; no-1271 the absent selector; valid, changed, deadline and nonce the guards read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no-1271 reads absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
