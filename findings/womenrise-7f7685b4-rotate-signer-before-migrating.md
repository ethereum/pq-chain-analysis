---
id: womenrise-7f7685b4-rotate-signer-before-migrating
format: 2
title: Women Rise owner key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints work until the owner's account takes real code; the owner can hand ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  name: WomenRise
  code: verified
  code_url: https://etherscan.io/address/0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ea79bad324579fac7a7645c62fe8c60a8b73055'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 172
impact: liveness
action: Call transferOwnership to a new key before the owner's account takes real code.
evidence_level: source
checks:
- id: whitelist
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  lines:
  - 1516
  - 1521
  has: '        ) == owner();'
  says: the whitelist signature is recovered with ECDSA and compared with owner()
  for:
  - evidence-1
  - justification
  - what
- id: airdrop
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  lines:
  - 1523
  - 1529
  has: '        ) == owner();'
  says: the airdrop signature is recovered with ECDSA and compared with owner()
  for:
  - what
- id: transfer
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  line: 129
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new account
  for:
  - action
  - justification
- id: owner
  call: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  fn: owner()(address)
  is: '0x7eA79BAd324579faC7a7645C62fe8c60a8b73055'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x7ea79bad324579fac7a7645c62fe8c60a8b73055'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x7ea79bad324579fac7a7645c62fe8c60a8b73055'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: mintguard
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  lines:
  - 1487
  - 1489
  has: require(onlyWhitelisted, "Minting is not enabled!");
  says: with minting off, mint needs whitelist mode, then checks the signature
  for:
  - evidence-2
  - what
- id: minting
  call: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  fn: mintingEnabled()(bool)
  is: false
  says: minting is off
  for:
  - evidence-2
  - what
- id: wl
  call: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  fn: onlyWhitelisted()(bool)
  is: false
  says: whitelist mode is off
  for:
  - evidence-2
  - what
- id: togglewl
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  lines:
  - 1562
  - 1564
  has: function toggleOnlyWhitelisted() external onlyOwner {
  says: the owner can switch whitelist mode
  for:
  - notes
- id: reserve
  call: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  fn: reserve()(uint8)
  is: 0
  says: the reserve is 0
  for:
  - what
- id: airdropguard
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  line: 1506
  has: require(reserve > 0, "No more tokens left in reserve!");
  says: claimAirdrop needs a reserve above 0
  for:
  - notes
- id: reservedown
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  line: 1513
  has: reserve--;
  says: the reserve goes down on an airdrop
  for:
  - notes
- id: reserveown
  source: '0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35'
  file: WomenRise.sol
  line: 1551
  has: reserve -= amount;
  says: the reserve goes down on an owner mint
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f7685b4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-64, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT mint whose whitelist signature must recover to owner(); the owner has no code and has sent
    transactions; owner-replaceable by transferOwnership. Both signed paths are dormant at the block (minting and
    whitelist mode off, reserve 0), which the card says from the guards read; the owner can reopen the whitelist
    path. PQ-17, INFORMATIONAL (was LOW). Reader correction: dropped the clause that an EIP-7702 delegation keeps
    working (no differential check backed it); the refuter agreed on the draft before that edit, with no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (WomenRise.sol:1483-1489) checks isWhitelisted (recovers to owner(), 1516-1521) only with minting off and whitelist on; both read false, reserve 0; transferOwnership exists"
  claims: "85081ec4437faec193b29d7cf2cfeb5201665b80477c35d218bb8c8c41b9787a"
related: []
---

## What happens

Women Rise accepts a signed whitelist mint when the signature recovers to the owner. If the owner's account takes real code, its signatures stop counting. Today both signed paths are closed: minting and whitelist mode are off and the reserve is 0.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35#code) recovers the signature with ECDSA and compares it with the owner.
- [mint](https://etherscan.io/address/0x7f7685b4cc34bd19e2b712d8a89f34d219e76c35#code) reaches the signature check only when minting is off and whitelist mode is on.

## Reviewer notes

### Mechanism

whitelist and airdrop: signature recovered and compared with the owner (checks whitelist, airdrop). owner replaceable by transferOwnership (transfer); owner is an account with no code (ownercode) that has sent transactions (ownernonce). mint reaches the check only under mintguard with minting and wl as read. airdrop needs reserve above 0 (airdropguard), read as reserve; reserve only goes down (reservedown, reserveown).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: airdrop path: reserve is 0 and only decreases (reserve, reservedown, reserveown), so the airdrop path is closed; the whitelist path can be reopened by the owner (togglewl).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
