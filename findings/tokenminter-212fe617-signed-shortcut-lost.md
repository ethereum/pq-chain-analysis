---
id: tokenminter-212fe617-signed-shortcut-lost
format: 2
title: Approval-for-all signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's own signed approval stops; the direct approval call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  name: TokenMinter
  code: verified
  code_url: https://etherscan.io/address/0x212fe617ba1641cc84302687a4fbc83f13584a8b#code
  copies: 3
  family: 9e6353b372888e3eead5ac26cf424be6
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant approvals with setApprovalForAll before moving the account to real code, and stop relying on permit
  signatures.
evidence_level: source
checks:
- id: name
  source: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  file: TokenMinter.sol
  line: 1717
  has: contract TokenMinter is ERC721OBackwardCompatible, UsingRegistry {
  says: the contract is named TokenMinter
  for:
  - notes
- id: recover
  source: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  file: TokenMinter.sol
  line: 926
  has: recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  file: TokenMinter.sol
  line: 930
  has: require(_holder == recoveredAddress, "Signer address is invalid");
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - what
- id: grant
  source: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  file: TokenMinter.sol
  line: 935
  has: operators[_holder][_spender] = _allowed;
  says: a valid permit sets the holder's operator approval for all tokens
  for:
  - what
- id: direct
  source: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  file: TokenMinter.sol
  line: 877
  has: operators[msg.sender][_operator] = _approved;
  says: setApprovalForAll sets the same approval from the caller with no signature
  for:
  - action
  - justification
  - what
- id: direct-call
  call: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x00000000000000000000000000000000000000b0'
  - true
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: []
  says: setApprovalForAll succeeds when called by an account
  for:
  - action
  - what
- id: live
  call: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  fn: permit(address,address,uint256,uint256,bool,bytes)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - 0
  - 0
  - true
  - '0x9d23e953ba921384b50026563834ac349bf92ded009972c83bced1c6d634336156d8a6566d16826bb18361ea7e56098a10294b39186a3b22c88eb7de49421a941c'
  is: []
  says: a valid ECDSA permit signature by an account with no code is accepted at the block
  for:
  - what
- id: bad
  call: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  fn: permit(address,address,uint256,uint256,bool,bytes)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - 0
  - 0
  - true
  - '0xababababababababababababababababababababababababababababababababcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd1b'
  reverts_with: Signer address is invalid
  says: a signature that does not recover to the holder is refused
  for:
  - notes
- id: bad-stub
  call: '0x212fe617ba1641cc84302687a4fbc83f13584a8b'
  fn: permit(address,address,uint256,uint256,bool,bytes)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - 0
  - 0
  - true
  - '0xababababababababababababababababababababababababababababababababcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd1b'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer address is invalid
  says: 'the same call is refused the same way when the holder has code that answers the ERC-1271 magic value: the
    holder is not asked'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x212fe617, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit sets an operator approval for all tokens from an ECDSA recovery
    only, setApprovalForAll works; live; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (TokenMinter.sol:926) and requires the holder (930); live, bad and bad-stub checks show it runs at the block and never asks the holder; setApprovalForAll works."
  claims: "33d7886c8628aa5aa052ceb0e703b5b8b3abf518bf1aefc002dfbe541971cabf"
related: []
---

## What happens

permit sets an operator approval for all tokens from the holder's signature, recovered with ecrecover; the holder is never asked. A holder whose account takes real code stops being recovered, so its signed approvals fail; setApprovalForAll still works. permit accepts a valid signature at the block.

## Evidence

- [permit](https://etherscan.io/address/0x212fe617ba1641cc84302687a4fbc83f13584a8b#code) recovers the signer with ecrecover and requires it to equal the holder.

## Reviewer notes

### Mechanism

recover and compare show permit trusts the ecrecover result only; grant shows what a valid permit sets; direct and direct-call show the unsigned path; live shows the signed path runs at the block; bad and bad-stub differ only by the holder's code and fail alike.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch for holders with code: bad-stub shows a holder with code answering the magic value is still refused, like bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
