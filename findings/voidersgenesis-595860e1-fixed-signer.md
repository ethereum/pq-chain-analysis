---
id: voidersgenesis-595860e1-fixed-signer
format: 2
title: Voiders Genesis whitelist mint stops if its fixed checker key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  name: VoidersGenesis
  code: verified
  code_url: https://etherscan.io/address/0x595860e123ac869b5d7b32a59509d46bff6fbd76#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d48c12ce4eba4abd2220a3e295f7949756a913a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Before reopening the presale, keep checker 0x692a…8ea2 a plain or EIP-7702 account; nothing can replace
  it.
evidence_level: source
checks:
- id: rec
  source: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  file: contracts/VoidersGenesis.sol
  has: .recover(signature) == whitelistChecker,
  says: presaleMint requires the recovered signer to be whitelistChecker
  lines:
  - 67
  - 73
  for:
  - evidence-1
  - justification
  - what
- id: imm
  source: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  file: contracts/VoidersGenesis.sol
  has: address public immutable whitelistChecker;
  says: the checker is an immutable
  line: 20
  for:
  - action
  - justification
  - what
- id: settime
  source: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  file: contracts/VoidersGenesis.sol
  has: function changePresaleTime(uint128 _newStartTime, uint128 _newEndTime) external onlyOwner {
  says: the owner can set a new presale window
  lines:
  - 91
  - 97
  for:
  - action
  - what
- id: window
  call: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  fn: presaleEndTime()(uint128)
  is: '1668967200'
  says: the presale ended at 1668967200 (2022-11-20)
  for:
  - justification
  - what
- id: owner
  call: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  fn: owner()(address)
  is: '0x9d48c12ce4eba4abd2220a3e295f7949756a913a'
  says: owner
  for:
  - action
  - what
- id: ownercode
  code: '0x9d48c12ce4eba4abd2220a3e295f7949756a913a'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: chk
  call: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  fn: whitelistChecker()(address)
  is: '0x692a2dad63273759dcfc578aef36238581a58ea2'
  says: the checker
  for:
  - action
- id: chkcode
  code: '0x692a2dad63273759dcfc578aef36238581a58ea2'
  is: empty
  says: the checker has no code today
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  is: '0'
  says: the contract holds no ETH
  args:
  - '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  for:
  - justification
- id: who-sends
  source: '0x595860e123ac869b5d7b32a59509d46bff6fbd76'
  file: 'contracts/VoidersGenesis.sol'
  line: 69
  has: 'keccak256(abi.encodePacked(msg.sender))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-595860e1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Voiders Genesis: the whitelist mint checks the immutable whitelistChecker; its window is in storage
    and the live owner''s changePresaleTime can reopen it (dormant); 111 of 888 minted: a migration notice. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "d633b53ed30aa617d62f6ffc42b4255c9d9de5543e6483bead349733e6a23d32"
related: []
---

## What happens

presaleMint mints a whitelist token only with a signature of whitelistChecker, an immutable set at deployment. The presale window ended in November 2022; the live owner can open a new one. If the checker's account takes real code, whitelist mints stop. Minters can't make the key vouch.

## Evidence

- [presaleMint](https://etherscan.io/address/0x595860e123ac869b5d7b32a59509d46bff6fbd76#code) requires the recovered signer to equal whitelistChecker.

## Reviewer notes

### Mechanism

presaleMint (lines 67-86) recovers an eth-signed hash of msg.sender and requires it to equal the immutable whitelistChecker (line 20, set in the constructor at line 51), then requires the presale window (lines 74-78), one mint per address and 0.25 ETH. No function writes whitelistChecker. changePresaleTime (lines 91-98, onlyOwner) sets a new future window. The only other mint, ownerMintForSell, is owner-only. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ECDSA.recover only.
- Ruled out: closed for good: the owner, an account without code, can reopen the window with changePresaleTime.
- Ruled out: a direct path for the checker: presaleMint has no caller comparison with whitelistChecker.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
