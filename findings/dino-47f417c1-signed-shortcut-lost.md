---
id: dino-47f417c1-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed permit needs ecrecover to return the owner; the direct approve call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  name: Dino
  code: verified
  code_url: https://etherscan.io/address/0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200#code
  copies: 1
  upgradeable: 'no'
  admin: '0x578f183a4c5453e2fffa8812264ddafbc5e2409e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: contracts/Dino.sol
  line: 25
  has: contract Dino is ERC20, Ownable
  says: the contract declaration
  for:
  - name
- id: permit-head
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  says: the permit function header
  has: function permit(
  line: 389
  for:
  - what
- id: permit-recover
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  says: permit calls the precompile at address 1 with the hash, v, r, s
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  lines:
  - 389
  - 469
  for:
  - what
- id: permit-cmp
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  says: permit reverts unless the recovered word equals owner
  has: if iszero(eq(mload(returndatasize()), owner)) {
  line: 454
  for:
  - evidence-1
  - justification
  - what
- id: permit-store
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  says: permit stores the allowance
  has: sstore(keccak256(0x2c, 0x34), value)
  line: 463
  for:
  - evidence-1
- id: permit-deadline
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  says: permit reverts when the block time is above the deadline
  has: if gt(timestamp(), deadline) {
  line: 415
  for:
  - notes
- id: approve-head
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  says: the approve header
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  line: 186
  for:
  - what
- id: approve-act
  source: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  says: approve stores the allowance of the caller
  has: sstore(keccak256(0x0c, 0x34), amount)
  line: 203
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the bytes 1626ba7e
  for:
  - justification
- id: supply
  call: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  fn: totalSupply()(uint256)
  says: total supply
  is: '722270400000000000000000'
  for:
  - what
- id: permit-ok
  call: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x96De7F5e6ec18E54903D1B2f07D456d925ab3CD2'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - '28'
  - '0x863dad9dcfe1944909b12a9aefbd7efb777c25cd9fd4810be52db806725b192f'
  - '0x25550e02fb117938f7fa928fa9d3d23aa041d053a66c594936071083ec0cffcd'
  says: permit with a throwaway owner's signature, deadline 2^256-1, runs without reverting
  is: 0x
  for:
  - what
- id: permit-bad
  call: '0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x96De7F5e6ec18E54903D1B2f07D456d925ab3CD2'
  - '0x0000000000000000000000000000000000001234'
  - '2'
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - '28'
  - '0x863dad9dcfe1944909b12a9aefbd7efb777c25cd9fd4810be52db806725b192f'
  - '0x25550e02fb117938f7fa928fa9d3d23aa041d053a66c594936071083ec0cffcd'
  says: the same signature with value 2 reverts with the InvalidPermit error
  reverts_with: '0xddafbaef'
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
- who: r-0x47f417c1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder''s signed permit needs ecrecover to return the owner; the direct
    approve call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit recovers via staticcall to precompile 1 (permit-recover, lines 389-469) and compares with owner (permit-cmp, line 454); approve is a direct, non-overridden call storing the caller's allowance (approve-head, approve-act); permit runs live at the block with a valid signature and reverts InvalidPermit on a changed value (permit-ok, permit-bad), so the signed path is live, with no pause or guard on it in Dino.sol; no 1271 selector in runtime code; totalSupply read."
  claims: "7f2a6b7602d11a51fbc67afe3db7c8682766032798697e731f7ee7d9c37f0504"
related: []
---

## What happens

permit recovers a signer with the ecrecover precompile and compares it with owner. approve sets the caller's allowance by a direct call. A valid signature passes permit; a changed value reverts. totalSupply() reads 722270400000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200#code) compares the recovered address with owner before it stores the allowance.
- [approve](https://etherscan.io/address/0x47f417c10e8cfe4fa44b90d7d5d99d022b87f200#code) stores the allowance for the caller.

## Reviewer notes

### Mechanism

permit-head, permit-recover and permit-cmp show the signed path; approve-head and approve-act show the direct call; no1271 shows the selector is absent from the runtime code; permit-ok and permit-bad show the function runs for a valid signature and reverts for a changed value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit-deadline reads the deadline guard; permit-ok runs with the largest deadline, so the deadline does not stop it. A caller-supplied deadline is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
