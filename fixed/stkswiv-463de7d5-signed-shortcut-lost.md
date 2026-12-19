---
id: stkswiv-463de7d5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ecrecover and asks no ERC-1271; the holder's own approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  name: stkSWIV
  code: verified
  code_url: https://etherscan.io/address/0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x939df81633a09e4aca740a5964fa3b1149d98ca7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  file: stkSWIV.sol
  line: 1573
  has: contract stkSWIV is ERC20 {
  says: the contract is named stkSWIV and inherits the ERC20 that holds permit
  for:
  - name
- id: permit-head
  source: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  file: stkSWIV.sol
  line: 160
  has: function permit(
  says: the signed function is permit
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  file: stkSWIV.sol
  lines:
  - 160
  - 190
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the whole permit function recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  file: stkSWIV.sol
  line: 184
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be nonzero and equal owner, else INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  file: stkSWIV.sol
  line: 186
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance of the recovered address
  for:
  - notes
- id: approve-head
  source: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  file: stkSWIV.sol
  line: 67
  has: function approve(address spender, uint256 amount) public returns (bool) {
  says: approve takes a spender and an amount and no signature
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  file: stkSWIV.sol
  line: 68
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  for:
  - evidence-2
- id: no1271
  bytecode: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is absent from the runtime code
  for:
  - justification
  - what
- id: good
  call: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x2022a02192705f2715c8446dc04432aa4bfe9fc92408e1d75860df8ad3953e23'
  - '0x5d2ea21e934781bc8d1571adbc37c207e13ec13fa2ea2373e7a57f48fd3277dc'
  is: null
  says: permit run with a signature by the owner's key (a throwaway key) does not revert
  for:
  - what
- id: bad
  call: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xa70c13c095675f19ac219e1e4823ec4e8ca388c67193e57d9919ae7ae346c681'
  - '0x7c9d20c7a995b63c6ec1493c485b456a3c33eede854341082845dc4ada254c9e'
  reverts_with: INVALID_SIGNER
  says: the same permit call with a signature by another key reverts with INVALID_SIGNER
  for:
  - what
- id: bad-stub
  call: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xa70c13c095675f19ac219e1e4823ec4e8ca388c67193e57d9919ae7ae346c681'
  - '0x7c9d20c7a995b63c6ec1493c485b456a3c33eede854341082845dc4ada254c9e'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: the same call, with code at owner that returns the ERC-1271 magic value, reverts with INVALID_SIGNER as
    well
  for:
  - justification
  - what
- id: approve-stub
  call: '0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called from an address that holds code returns true
  for:
  - justification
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
- who: r-0x463de7d5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ecrecover and asks no ERC-1271; the holder''s own approve
    call remains.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves backed: permit (lines 160-190) recovers with ecrecover, compared to owner at 184; approve (67-68) is the unsigned twin; no1271 absent; bad vs bad-stub differ only in owner code; approve-stub returns true from code. Source read: permit and approve have no pause or other guard, and stkSWIV overrides neither (only ERC20 at line 4 defines them), so the path is live."
  claims: "837cdcef5a64257ec5197c1e40aa58e9fb7b9e21ca2edb4eac1574065f17ca86"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal owner. A bad signature reverts with INVALID_SIGNER even if owner holds code answering ERC-1271. The holder's own approve call returns true from an address that holds code. A valid signature from a fresh key is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f#code) recovers the signer with ecrecover and requires it to equal owner.
- [approve](https://etherscan.io/address/0x463de7d52bf7c6849ab3630bb6f999ea0e03ed9f#code) takes no signature argument and sets the caller's allowance.

## Reviewer notes

### Mechanism

permit-body: the whole permit function recovers with ecrecover; permit-cmp: the recovered address must equal owner; permit-act: it then sets the allowance of the recovered address. good: a valid signature from a fresh key is accepted. bad and bad-stub: a signature by another key reverts the same way with and without code at owner that answers the ERC-1271 magic value. no1271: the selector 0x1626ba7e is absent from the runtime code. approve-head, approve-act and approve-stub: the direct call sets the caller's allowance and returns true from an address that holds code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: bad and bad-stub differ only in the code at owner and revert the same way; no1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
