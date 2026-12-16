---
id: playaverse-3e3643be-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ECDSA and compares it with the owner; the direct approve is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  name: Playaverse
  code: verified
  code_url: https://etherscan.io/address/0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ab112ecb27425ae8321785d3e90bf5a9d85e179'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: contracts/Playaverse.sol
  line: 9
  has: contract Playaverse is
  says: the contract declaration line
  for:
  - name
- id: permit-fn
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 49
  has: function permit(
  says: permit header
  for:
  - justification
  - what
- id: permit-ecdsa
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 49
  - 68
  has: ECDSA.recover(hash, v, r, s)
  says: permit body recovers the signer with ECDSA
  for:
  - justification
  - what
- id: recover-ecrecover
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 132
  - 157
  has: ecrecover(hash, v, r, s)
  says: the recover overload calls ecrecover
  for:
  - what
- id: permit-compare
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: require(signer == owner
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 67
  has: _approve(owner, spender, value);
  says: permit sets the allowance
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(
  says: approve header
  for:
  - justification
  - what
- id: approve-act
  source: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 138
  has: _approve(owner, spender, amount);
  says: approve sets the allowance for the caller
  for:
  - what
- id: supply
  call: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: no1271
  selector: '0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no 1626ba7e selector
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
- who: r-0x3e3643be, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the signer with ECDSA and compares it with the owner; the
    direct approve is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20Permit.sol:49-68) recovers via ECDSA.recover, requires signer == owner, calls _approve; direct approve (ERC20.sol:136-138) declared; no 1271 selector; no pause guard in source."
  claims: "35343562dc1a96322e7b9896d6bd3b1e67e97db15efc0d92c0cfeee33b1c4f66"
related: []
---

## What happens

Permit recovers the signer with ECDSA and compares it with the owner argument, then sets the allowance. The holder's direct approve call is declared. totalSupply() reads 0. The runtime code has no 1626ba7e selector.

## Evidence

- [permit](https://etherscan.io/address/0x3e3643be30e0ff7fa5112a50b09faac2f11c9b0a#code) compares the recovered address with owner and then calls _approve.

## Reviewer notes

### Mechanism

permit-fn and permit-ecdsa show the signed function and its recovery call; recover-ecrecover shows the recovery; permit-compare and permit-approve show the comparison and the approval; approve-fn and approve-act show the direct call; no1271 reads the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply shows totalSupply() reads 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
