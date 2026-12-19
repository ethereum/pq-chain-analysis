---
id: animusregnumartifacts-683776e1-signed-shortcut-lost
format: 2
title: Signed meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: An account loses the signed path only by moving to real code, and a direct call still does the same
  act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  name: AnimusRegnumArtifacts
  code: verified
  code_url: https://etherscan.io/address/0x683776e1768fddbf1ce43e505703f2f4df64fd12#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56c844a4842f6f3d29ff4e44e06d0f5dadce2aa9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users whose accounts will take real code to call setApprovalForAll and safeTransferFrom themselves;
  the signed path stops for them.
evidence_level: source
checks:
- id: recover
  source: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  file: '@maticnetwork/pos-portal/contracts/common/NativeMetaTransaction.sol'
  lines:
  - 96
  - 103
  has: signer ==
  says: the signed check compares the named account with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  file: '@maticnetwork/pos-portal/contracts/common/NativeMetaTransaction.sol'
  lines:
  - 60
  - 62
  has: address(this).call(
  says: after the check the signed call runs on this contract with the signer appended
  for:
  - what
- id: approve
  source: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  lines:
  - 102
  - 106
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the approval of the caller
  for:
  - action
  - evidence-2
  - justification
- id: xfer
  source: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  lines:
  - 119
  - 127
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: safeTransferFrom lets the holder move its own tokens
  for:
  - action
- id: no-1271
  selector: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an account through the legacy ERC-1271 interface
  for:
  - notes
- id: live
  call: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  data: '0x0c53c51c0000000000000000000000002a4b101dbc09cc9aab0e512cf55030850529c4a900000000000000000000000000000000000000000000000000000000000000a002cbba5f2dd55569298720c6f8f028c7b135da8a6df4c84c1c8dbf9a23abecca5d48e1dfd40270ff79d6b45638d90ef9b59313ee317b0579ad89967dd42b07a2000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: executeMetaTransaction with a valid signature of a test account for setApprovalForAll succeeds
  for:
  - what
- id: refused
  call: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  data: '0x0c53c51c0000000000000000000000002a4b101dbc09cc9aab0e512cf55030850529c4a900000000000000000000000000000000000000000000000000000000000000a0609d6dc945e89afbe564151c8fccd911a76d7fd439c81f1c0308907f4a53c6bf1f312df2b7046b32cee4883c2013620902f9b2b5e092d6e8bc886191022feb98000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Signer and signature do not match
  says: the same call with another key's signature is refused
  for:
  - what
- id: direct
  call: '0x683776e1768fddbf1ce43e505703f2f4df64fd12'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2a4b101dBc09cC9aAb0e512Cf55030850529c4A9'
  is: 0x
  says: the same test account calls setApprovalForAll itself and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x683776e1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (NativeMetaTransaction.sol:96-103) compares signer == ecrecover; live/refused calls show the path runs; direct setApprovalForAll succeeds; no ERC-1271 selector."
  claims: "7dd505398145132cdcb904963af46a54bbb5baf262b8b9431daed3e59bf0b3e9"
related: []
---

## What happens

A relayer can run a call as an account when that account signs it; the signature is checked with ecrecover only. The signed path runs: one account's signature is accepted and another key's is refused. An account with real code stops being recovered; a direct setApprovalForAll still works.

## Evidence

- [verify](https://etherscan.io/address/0x683776e1768fddbf1ce43e505703f2f4df64fd12#code) compares the ecrecover result with the named account and nothing else.
- [setApprovalForAll](https://etherscan.io/address/0x683776e1768fddbf1ce43e505703f2f4df64fd12#code) acts for the caller with no signature.

## Reviewer notes

### Mechanism

recover shows the signature is checked with ecrecover and compared to the named account; exec shows the signed call is then made on this contract as that account; no-1271 and no-1271-legacy show the code has no ERC-1271 selector; approve, xfer and direct show the same acts by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for accounts with real code: no-1271 and no-1271-legacy find neither selector in the code.
- Ruled out: A closed signed path: live shows a valid signature accepted and refused shows another key's signature refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
