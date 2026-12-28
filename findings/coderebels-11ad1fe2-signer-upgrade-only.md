---
id: coderebels-11ad1fe2-signer-upgrade-only
format: 2
title: CodeRebels mint stops if its fixed verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11ad1fe2f584ea96d3505554968fe710b89a5ae8'
  name: CodeRebels
  code: verified
  code_url: https://etherscan.io/address/0x726f7e8542459a7d0036c7c3d970b3eb79bf376c#code
  proxy_of: '0x726f7e8542459a7d0036c7c3d970b3eb79bf376c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x95fbf89b98a64dbacd2ea2c896260815058040fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the contract to a new verifier key before the current key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x726f7e8542459a7d0036c7c3d970b3eb79bf376c'
  file: contracts/proxy/CodeRebels.sol
  line: 284
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: verify
  source: '0x726f7e8542459a7d0036c7c3d970b3eb79bf376c'
  file: contracts/proxy/CodeRebels.sol
  line: 302
  has: if (signer != address(0x55fd2932b608Fb5ADA69F25a909bCeB9a87a872A)) {
  says: the recovered address must be one constant key
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x726f7e8542459a7d0036c7c3d970b3eb79bf376c'
  file: contracts/proxy/CodeRebels.sol
  line: 329
  has: verifyX(signature);
  says: mintRebel requires the verifier's signature
  for:
  - what
- id: upgrade
  source: '0x726f7e8542459a7d0036c7c3d970b3eb79bf376c'
  file: contracts/proxy/CodeRebels.sol
  lines:
  - 423
  - 425
  has: internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - action
  - justification
  - what
- id: flip
  source: '0x726f7e8542459a7d0036c7c3d970b3eb79bf376c'
  file: contracts/proxy/CodeRebels.sol
  lines:
  - 373
  - 375
  has: saleIsActive = !saleIsActive;
  says: the owner can reopen the sale
  for:
  - what
- id: owner
  call: '0x11ad1fe2f584ea96d3505554968fe710b89a5ae8'
  fn: owner()(address)
  is: '0x95fbf89b98a64dbacd2ea2c896260815058040fc'
  says: the owner at the block
  for:
  - action
  - what
- id: ownerlive
  nonce: '0x95fbf89b98a64dbacd2ea2c896260815058040fc'
  is: 3
  says: the owner is an account that has sent transactions
  for:
  - action
- id: sale
  call: '0x11ad1fe2f584ea96d3505554968fe710b89a5ae8'
  fn: saleIsActive()(bool)
  is: 'false'
  says: the sale is closed at the block
  for:
  - what
- id: supply
  call: '0x11ad1fe2f584ea96d3505554968fe710b89a5ae8'
  fn: totalSupply()(uint256)
  is: '25'
  says: 25 tokens minted
  for:
  - what
- id: max
  call: '0x11ad1fe2f584ea96d3505554968fe710b89a5ae8'
  fn: MAX_REBELS()(uint256)
  is: '9234'
  says: the cap is 9,234
  for:
  - what
- id: keycode
  code: '0x55fd2932b608fb5ada69f25a909bceb9a87a872a'
  is: empty
  says: the verifier key has no code at the block
  for:
  - notes
- id: "who-sends"
  source: "0x726f7e8542459a7d0036c7c3d970b3eb79bf376c"
  file: "contracts/proxy/CodeRebels.sol"
  line: 336
  has: "_mint(msg.sender, 1);"
  says: "mintRebel acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-11ad1fe2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CodeRebels (verified, upgradeable): minting needs a signature from one verifier key written into
    the code (0x55fd...872A, plain, never sent); only an owner upgrade replaces it. Re-rated from LOW to INFORMATIONAL
    PQ-17 (a migration notice). Sale closed at the block (25 of 9,234 minted), but the live owner can reopen it.
    The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both mint paths call verifyX (CodeRebels.sol:329,358), which requires constant key 0x55fd (line 302); only an owner UUPS upgrade (423-425) changes it."
  claims: "c7fb38927d15b89bcc762b992d6643cf9e29fe1416c9e4ecbc1db09b96715808"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyX compares ecrecover to constant key (lines 284, 302), no setter; sale closed but owner can reopen (line 373) and upgrade (423-425); key has no code; minters lose, unfixed third-party"
  claims: "c87a98f073b829c39ba4fa6007941a0f710bfbc4eef46a6d6e2f641d237be021"
related: []
---

## What happens

CodeRebels lets an account mint only after a signature by one key written into the code approves it. If that key's account takes real code, minting stops until the owner upgrades. Minters cannot make it vouch. The sale is closed, with 25 of 9,234 minted; the owner can reopen it.

## Evidence

- [verifyX](https://etherscan.io/address/0x726f7e8542459a7d0036c7c3d970b3eb79bf376c#code) recovers the signature and reverts unless it is the fixed address 0x55fd…872A.

## Reviewer notes

### Mechanism

mintRebel and mintRebelwithCode (CodeRebels.sol 312-365) call verifyX, which hashes msg.sender with the eth_sign prefix, recovers with ecrecover (line 284) and reverts unless the result is the constant 0x55fd2932b608Fb5ADA69F25a909bCeB9a87a872A (line 302). No setter exists; only a UUPS upgrade by the owner (_authorizeUpgrade onlyOwner, 423-425) can change it. Owner 0x95fb… is an EOA with nonce 3. Sale is off (saleIsActive false); flipSaleState (owner) reopens it. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another path for the verifier: verifyX has none, and both mint functions call it (lines 299-306, 329, 358).
- Ruled out: path closed for good: the sale is off but the owner, a live EOA, can flip it back on (lines 373-375).
- Ruled out: key unset or already code: 0x55fd…872A has no code at the block and has never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
