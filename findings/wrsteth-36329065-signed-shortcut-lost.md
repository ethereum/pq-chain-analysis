---
id: wrsteth-36329065-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover and compares with owner; approve needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36329065407eb354709454baf693070f931b84dc'
  name: wrstETH
  code: verified
  code_url: https://etherscan.io/address/0x36329065407eb354709454baf693070f931b84dc#code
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
- id: name
  source: '0x36329065407eb354709454baf693070f931b84dc'
  file: wrstETH.sol
  says: the contract is declared wrstETH
  line: 1087
  has: contract wrstETH is xERC4626, ReentrancyGuard {
  for:
  - name
- id: permit-hdr
  source: '0x36329065407eb354709454baf693070f931b84dc'
  file: wrstETH.sol
  says: header of permit
  line: 118
  has: function permit(
  for:
  - what
- id: permit-body
  source: '0x36329065407eb354709454baf693070f931b84dc'
  file: wrstETH.sol
  says: the whole permit body recovers with ecrecover
  lines:
  - 118
  - 162
  has: ecrecover(
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x36329065407eb354709454baf693070f931b84dc'
  file: wrstETH.sol
  says: the recovered address is compared with owner
  line: 156
  has: recoveredAddress == owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x36329065407eb354709454baf693070f931b84dc'
  file: wrstETH.sol
  says: permit writes the allowance of the recovered address
  line: 158
  has: allowance[recoveredAddress][spender] = value;
  for:
  - notes
- id: approve-hdr
  source: '0x36329065407eb354709454baf693070f931b84dc'
  file: wrstETH.sol
  says: header of approve
  line: 70
  has: function approve(address spender, uint256 amount)
  for:
  - justification
  - what
- id: approve-act
  source: '0x36329065407eb354709454baf693070f931b84dc'
  file: wrstETH.sol
  says: approve writes the caller's allowance
  line: 71
  has: allowance[msg.sender][spender] = amount;
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x36329065407eb354709454baf693070f931b84dc'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x36329065407eb354709454baf693070f931b84dc'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: totalSupply() reads 0
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36329065407eb354709454baf693070f931b84dc'
  is: '0'
  says: the ETH balance reads 0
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
- who: r-0x36329065, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover and compares with owner; approve needs no
    signature.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit body (118-162) has ecrecover(, line 156 compares recoveredAddress == owner, approve header and line 71 write the caller allowance, selector 1626ba7e absent, totalSupply() reads 0. No second signed function (single ecrecover at line 132; depositWithSignature only calls asset.permit)."
  claims: "54cd5bd97fa64b19f3eb31785928bd72d37c6ea0668f071ed9096f5f6a934264"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal owner. The runtime code lacks selector 1626ba7e. approve writes the caller's allowance without a signature. totalSupply() reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x36329065407eb354709454baf693070f931b84dc#code) compares the ecrecover result with owner.
- [approve](https://etherscan.io/address/0x36329065407eb354709454baf693070f931b84dc#code) writes the caller's allowance.

## Reviewer notes

### Mechanism

permit-hdr, permit-body, permit-cmp and permit-act show the signed path: ecrecover of the permit hash is compared with owner, then the allowance of the recovered address is written. approve-hdr and approve-act show the direct call. no1271 shows the selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code.
- Ruled out: Holdings: eth reads 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
