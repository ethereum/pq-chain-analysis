---
id: capybara-7ce5a1d0-rotate-signer-before-migrating
format: 2
title: Capybara mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer takes real code; the owner can replace the key. Minting is idle now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  name: Capybara
  code: verified
  code_url: https://etherscan.io/address/0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317#code
  copies: 1
  upgradeable: 'no'
  admin: '0x351aba1c45254dec71f7681decd283b9b1c1a5f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Call setVerifySigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  file: contracts/libs/CapybaraUtil.sol
  lines:
  - 32
  - 37
  has: ECDSA.recover(digest, mintStruct.signature)
  says: the signature is recovered with ECDSA and the result compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  file: contracts/Capybara.sol
  lines:
  - 39
  - 41
  has: function setVerifySigner(address _verifySigner) public onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-use
  source: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  file: contracts/Capybara.sol
  lines:
  - 61
  - 64
  has: CapybaraUtil.isMintStructSignatureValid(mintStructHash, mintStruct, _domainSeparatorV4(), verifySigner)
  says: mint requires a valid signature from the stored signer
  for:
  - what
- id: owner-eoa
  call: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  fn: owner()(address)
  args: []
  is: '0x351AbA1c45254deC71F7681dEcD283B9b1c1A5f0'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: signer-eoa
  call: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  fn: verifySigner()(address)
  args: []
  is: '0xAfE7Ef08A99D0Dec704d404d874021E666269d47'
  says: the stored signer is this account
  for:
  - what
- id: minted-now
  call: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  fn: alreadyMinted()(uint256)
  args: []
  is: '5369'
  says: 5,369 mints at the block
  for:
  - what
- id: minted-then
  call: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  fn: alreadyMinted()(uint256)
  args: []
  at: 19332721
  is: '5369'
  says: the same count at the last recovery the study saw
  for:
  - what
- id: limit
  call: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  fn: MINT_LIMIT()(uint256)
  args: []
  is: '5700'
  says: the mint limit
  for:
  - what
- id: owner-balance-now
  call: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  fn: balanceOf(address)(uint256)
  args:
  - '0x351AbA1c45254deC71F7681dEcD283B9b1c1A5f0'
  is: '0'
  says: the owner holds no tokens at the block, so mint's transfer from the owner underflows
  for:
  - justification
  - what
- id: owner-balance-then
  call: '0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317'
  fn: balanceOf(address)(uint256)
  args:
  - '0x351AbA1c45254deC71F7681dEcD283B9b1c1A5f0'
  at: 19332721
  is: '331000000000000000000'
  says: the owner still had 331 tokens at the last mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ce5a1d0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification/title: owner holds 0 tokens at the block (331e18 at 19,332,721), so mint
    reverts whatever the signer; the card must say the mint path is exhausted and only tokens returned to the owner
    could reopen it, and likely be removed or say so (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; what-3: mint does _transfer(owner, msg.sender, 1e18); the owner holds 0 tokens
    at the block (331e18 at block 19332721), so every mint reverts on underflow reg; justification: ''Minting works
    until the signer takes code'' is false: minting cannot work at the block, the owner has no tokens to give; title:
    the signer is not what stops minting; the owner''s empty balance does; action: setVerifySigner exists but alone
    would not restore minting. Resolved: the card was corrected with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Capybara.sol:61-64) needs ECDSA signature from stored verifySigner; setVerifySigner (l.39) is onlyOwner; no ERC-1271 path or other mint route; idle state stated."
  claims: "516f9e9fadfbe104ac0c8e2756308e59e401cb5490ae7ba899628051ddf6fecf"
related: []
---

## What happens

Capybara mints to callers holding a mint signature from its stored signer, checked with ECDSA. If the signer's account takes real code, its signatures stop counting until the owner sets a new signer. 5,369 of 5,700 mints are done, none since block 19,332,721; the owner holds no tokens to mint from.

## Evidence

- [isMintStructSignatureValid](https://etherscan.io/address/0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317#code) recovers the signer with ECDSA and compares it to the stored signer.
- [setVerifySigner](https://etherscan.io/address/0x7ce5a1d0d9a4d19fc71c3b3426c463907cdfd317#code) lets the owner replace the stored signer.

## Reviewer notes

### Mechanism

mint (Capybara.sol) requires isMintStructSignatureValid(..., verifySigner). That function (CapybaraUtil.sol) calls OpenZeppelin 4.9.0 ECDSA.recover and compares the result with verifySigner; there is no ERC-1271 path. setVerifySigner is onlyOwner, the owner is an account with no code that has sent 14 transactions at the block. The signer is an account with no code that has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: none in CapybaraUtil.sol lines 32-37.
- Ruled out: a direct-call shortcut for the signer: mint always needs the signature, so this is not signed-shortcut-lost.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
