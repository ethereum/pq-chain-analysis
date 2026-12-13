---
id: contract-0dac7219-signed-shortcut-lost
format: 2
title: PassionToken holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Signed delegation stops for an account with real code; delegating by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  code: bytecode
  code_url: https://etherscan.io/address/0x0dac7219bd73f60eeb18763ea8186e9f42c1225b#code
  copies: 5
  family: 92c2d47aff69bb11639e1f2d30d718e5
  upgradeable: 'no'
  admin: '0xccdba85bb7fb72bc046cecc0f47d677ce985ccd3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes with a direct call from the account itself before moving that account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: name()(string)
  is: PassionToken
  says: the token is named PassionToken
  for:
  - what
- id: supply
  call: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: totalSupply()(uint256)
  is: '647'
  says: the total supply is 647 of the smallest unit
  for:
  - what
- id: sigok
  call: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 99999999999
  - 28
  - '0x31b5e715532e4b316bd52df745c797b754e69e962254a8059389e70ee4439b45'
  - '0x230dcdfdf9c65221bdcd3aa38da351d6a8260273db87b4e4c4548a44ccf9c6f9'
  from: '0x2222222222222222222222222222222222222222'
  is: []
  says: delegateBySig accepts a valid signature of a key that is not the caller
  for:
  - evidence-1
  - justification
  - what
- id: expired
  call: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 1
  - 28
  - '0x31b5e715532e4b316bd52df745c797b754e69e962254a8059389e70ee4439b45'
  - '0x230dcdfdf9c65221bdcd3aa38da351d6a8260273db87b4e4c4548a44ccf9c6f9'
  reverts_with: 'PSF::delegateBySig: signature expired'
  says: an expired signature is refused
  for:
  - what
- id: nonce
  call: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 28
  - '0x31b5e715532e4b316bd52df745c797b754e69e962254a8059389e70ee4439b45'
  - '0x230dcdfdf9c65221bdcd3aa38da351d6a8260273db87b4e4c4548a44ccf9c6f9'
  reverts_with: 'PSF::delegateBySig: invalid nonce'
  says: a signature with a wrong nonce is refused
  for:
  - what
- id: direct
  call: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x2222222222222222222222222222222222222222'
  is: []
  says: delegate works from any account by a direct call
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 function is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271b
  selector: '0x0dac7219bd73f60eeb18763ea8186e9f42c1225b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 function (0x20c13b0b) is not in the code
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0dac7219, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: delegateBySig accepts a valid signature with no ERC-1271
    path; live as read (expiry and nonce guards read); a direct delegate call still works; unverified code, a candidate
    at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig accepts a valid ECDSA signature (sigok), no ERC-1271 selector is in the code, delegate works directly (direct), and the card states the path is live."
  claims: "f5072657d7cda850af46d6e0496d4b3cfe9bb012a63d63c43bf0775cd763e226"
related: []
---

## What happens

PassionToken lets a holder delegate votes by ECDSA signature, with no ERC-1271 path. A holder whose account takes real code loses that path; a direct delegate call still works. The path is live, but the total supply is only 647 of the smallest unit.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x0dac7219bd73f60eeb18763ea8186e9f42c1225b#code) has no ERC-1271 function; a valid ECDSA signature is accepted.

## Reviewer notes

### Mechanism

sigok: delegateBySig accepts a valid ECDSA signature of a throwaway key. no1271 and no1271b: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code. direct: delegate runs from an arbitrary account. expired and nonce: the signature expiry and nonce guards revert, so they are the only guards read; supply: the total supply is 647 of the smallest unit.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a pause or owner gate on delegateBySig: the revert strings expired and nonce are the guards read (checks expired, nonce); 4 other addresses run the same code and are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
