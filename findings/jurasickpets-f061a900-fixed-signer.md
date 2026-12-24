---
id: jurasickpets-f061a900-fixed-signer
format: 2
title: JurasickPets whitelist mint stops if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, whitelisted buyers lose the whitelist mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  name: JurasickPets
  code: verified
  code_url: https://etherscan.io/address/0xf061a9001fa4957e7e0bc6143b332fd76759a471#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f9aec78e3fa5e810386bba0ef21670202736621'
value:
  usd: 17649
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep whitelist signer 0x78733e0e without real code while whitelist minting may reopen; no function can replace
  it.
evidence_level: source
checks:
- id: recover
  source: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  file: contracts/JurasickPets.sol
  lines:
  - 175
  - 176
  has: return recovered == wlSigner;
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: wlmint
  source: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  file: contracts/JurasickPets.sol
  lines:
  - 134
  - 135
  has: bool checked = checkWL(msg.sender, v, r, s);
  says: whitelist minters (users) rely on the signer's signature
  for:
  - notes
- id: ctor
  source: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  file: contracts/JurasickPets.sol
  line: 41
  has: wlSigner = _wlSigner;
  says: the signer is written in the constructor; this is its only assignment
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  slot: '0xa'
  is: '0x0000000000000000000078733e0eca791ad8ff810e0f62ebfdf524bdeaca0000'
  says: wlSigner is 0x78733e0e…; both sale flags (low bytes) are false
  for:
  - action
  - evidence-1
  - what
- id: sale
  call: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  fn: getSale()(string)
  is: none
  says: no sale is open at the block
  for:
  - what
- id: openwl
  source: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  file: contracts/JurasickPets.sol
  lines:
  - 235
  - 238
  has: function openWL() external onlyOwner {
  says: the owner can reopen the whitelist sale
  for:
  - what
- id: owner
  call: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  fn: owner()(address)
  is: '0x6f9aec78e3fa5e810386bba0ef21670202736621'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0x6f9aec78e3fa5e810386bba0ef21670202736621'
  min: 191
  says: 'the owner key has sent transactions: presumed live'
  for:
  - notes
- id: pubmint
  source: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  file: contracts/JurasickPets.sol
  lines:
  - 139
  - 151
  has: function mint(uint64 quantity) external payable callerIsUser {
  says: the public mint needs no signature
  for:
  - what
- id: withdraw-team
  source: '0xf061a9001fa4957e7e0bc6143b332fd76759a471'
  file: contracts/JurasickPets.sol
  lines:
  - 186
  - 200
  has: payable(jpWallet).transfer(balanceToWithdraw);
  says: the only ETH exits go to the team's wallets, never back to a minter
  for:
  - whose
- id: jpwallet-is-contract
  code: '0xdabd1c16a1037797f98d98328aa2a9220b857090'
  is: contract
  says: the team wallet is a contract
  for:
  - whose
- id: "who-sends"
  source: "0xf061a9001fa4957e7e0bc6143b332fd76759a471"
  file: "contracts/JurasickPets.sol"
  lines: [122, 134]
  has: "bool checked = checkWL(msg.sender, v, r, s);"
  says: "wlMint is external and checks a signature over its sender: the buyer sends it"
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
  rating: LOW
reviews:
- who: r-f061a900, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 9.78 ETH / $17,649 the contract holds is unwithdrawn team mint revenue (owner-only
    withdrawMoney/emergencyWithdrawMoney to jpWallet/jpCommunityWallet), not users'' funds; the card should say
    the team''s own treasury, not ''users'' (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: JurasickPets: the whitelist signer is set only in the constructor and nothing replaces it; no sale
    is open at the block but the live owner can reopen one; the public mint needs no signature; the 9.78 ETH is
    unwithdrawn mint revenue that only goes to the team''s wallets. Moved to fixed-signer, PQ-17, INFORMATIONAL.
    The refuter''s one objection (whose: the team''s, not users'') was applied by the reader with checks.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelisted buyers send the key's signature and lose the whitelist mint; wlSigner is constructor-set; the two sales open by separate calls; they cannot make the key vouch"
  claims: "71a6b4d5ecf7db1a9dfd62de492a8d99827d9edd320217bc38c80e712cb9d273"
related: []
---

## What happens

Whitelist minting needs an ECDSA signature from a signer fixed at deployment. If that account takes real code, whitelisted buyers lose the mint and cannot make it vouch. Sales are closed at the block; the live owner can reopen each one. The public mint needs no signature.

## Evidence

- [checkWL](https://etherscan.io/address/0xf061a9001fa4957e7e0bc6143b332fd76759a471#code) requires the recovered address to equal the stored whitelist signer.

## Reviewer notes

### Mechanism

wlMint (JurasickPets.sol, lines 117-137) calls checkWL (lines 163-177), which recovers an ECDSA signature over the caller's address and compares it with wlSigner. wlSigner is written only in the constructor (line 41); no setter exists, and the contract is not a proxy. At the block wlSigner (storage slot 10, packed with the sale flags) is 0x78733e0eca791ad8ff810e0f62ebfdf524bdeaca, both sale flags are false (getSale = none), and the owner 0x6f9aec78… is an account without code that can call openWL or openPublic. The public mint (lines 139-151) needs no signature. ETH held leaves through the owner's withdraw functions to the team wallet, with no signature. Amended text: whitelisted buyers send the key's signature and lose the whitelist mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The owner opens the whitelist and the public sale by separate calls and sets a separate price for each, so the public mint does not replace the whitelist mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkWL compares the ecrecover result only (lines 175-176).
- Ruled out: a setter for the whitelist signer: wlSigner is assigned only at line 41, in the constructor.
- Ruled out: funds locked: withdrawMoney and emergencyWithdrawMoney (lines 186-220) are owner-only and need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
