---
id: mdd-c609596b-rotate-signer-before-migrating
format: 2
title: Allowlist mint stops if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer moves its account to real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  name: MDD
  code: verified
  code_url: https://etherscan.io/address/0xc609596bd470353d1b5fa6479a1eac360112bb56#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa4992bb0500d5a81212e9dd1e77bdf2695cf3daa'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Set a new voucher signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  file: contracts/MDD.sol
  lines:
  - 127
  - 132
  has: ECDSA.recover(
  says: the voucher is recovered with ECDSA and compared with the signer
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  file: contracts/MDD.sol
  line: 97
  has: require(_verifySignature(signer, hash, voucher), "Invalid voucher");
  says: a non-public mint requires a voucher from the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: public-branch
  source: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  file: contracts/MDD.sol
  line: 93
  has: if (mintType != MintType.PUBLIC) {
  says: the public mint skips the voucher check
  for:
  - what
- id: setsigner
  source: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  file: contracts/MDD.sol
  lines:
  - 135
  - 137
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  file: contracts/MDD.sol
  lines:
  - 179
  - 183
  has: function withdraw() public onlyOwner {
  says: the owner sends the mint proceeds to the team's payees
  for:
  - whose
- id: signer
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: signer()(address)
  is: '0x2f2A13462f6d4aF64954ee84641D265932849b64'
  says: the stored voucher signer
  for:
  - what
- id: signer-code
  code: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  is: empty
  says: the signer has no code, so it signs today
  for:
  - notes
- id: owner
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: owner()(address)
  is: '0xA4992bB0500d5a81212e9dd1e77BDf2695cF3Daa'
  says: the owner who can set a new signer
  for:
  - action
  - justification
- id: owner-code
  code: '0xa4992bb0500d5a81212e9dd1e77bdf2695cf3daa'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0xa4992bb0500d5a81212e9dd1e77bdf2695cf3daa'
  is: 73
  says: the owner has sent 73 transactions
  for:
  - notes
- id: al-active
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: mintActive(uint8)(bool)
  args:
  - 0
  is: 'true'
  says: the allowlist mint is open
  for:
  - what
- id: pub-active
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: mintActive(uint8)(bool)
  args:
  - 1
  is: 'true'
  says: the public mint is open
  for:
  - what
- id: al-cost
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: mintCost(uint8)(uint256)
  args:
  - 0
  is: '80000000000000000'
  says: an allowlist mint costs 0.08 ETH
  for:
  - what
- id: pub-cost
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: mintCost(uint8)(uint256)
  args:
  - 1
  is: '100000000000000000'
  says: a public mint costs 0.1 ETH
  for:
  - what
- id: al-minted
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: allowlistMinted()(uint256)
  is: '408'
  says: 408 allowlist mints so far
  for:
  - notes
- id: al-max
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: maxAllowlist()(uint256)
  is: '1000'
  says: the allowlist cap is 1,000
  for:
  - notes
- id: mint-tx
  tx: '0x5577d4827401a3ca348a39daedf1f2b897daefe265303caa05cf18d18a5ef983'
  to: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  ok: true
  says: an allowlist mint with a voucher succeeded
  for:
  - evidence-2
- id: supply-left
  call: '0xc609596bd470353d1b5fa6479a1eac360112bb56'
  fn: totalSupply()(uint256)
  is: '1529'
  says: tokens minted at the block, below the 5,000 cap, so the mint is not closed by supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c609596b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MDD (verified NFT): the allowlist mint, open at the block, needs a voucher whose ECDSA recovery
    equals the stored signer, an account without code; no ERC-1271 path; the owner, a live account without code,
    replaces it with setSigner. A signer that takes real code stops allowlist mints until replaced: PQ-17, INFORMATIONAL
    (was LOW), liveness. The public mint stays open on other terms (0.1 ETH against 0.08). The old note named transfer-validator
    setters as signer setters; they are not. Refuter agreed, no objection. Correction after the card check: it found
    ''open at the block'' lacked a supply check; added totalSupply (1,529 of the 5,000 cap) to that sentence''s
    checks.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MDD.sol:93-97 requires a voucher from the stored signer; setsigner and a live owner allow rotation; al-active, 408/1,000 and supply-left (1,529 < 5,000) show it open"
  claims: "b9ad4d29e562fc85a33da94164abc4fdb90dc7daeb435abff5e77f694f59216b"
related: []
---

## What happens

This NFT's allowlist mint, open at the block, needs a voucher the stored signer signed with ECDSA. If that signer's account moves to real code, vouchers stop working until the owner sets a new signer; the public mint, also open, stays available at 0.1 ETH instead of 0.08.

## Evidence

- The [verified source](https://etherscan.io/address/0xc609596bd470353d1b5fa6479a1eac360112bb56#code) requires an allowlist voucher that recovers to the stored signer; setSigner (owner only) replaces it.
- A [real allowlist mint](https://etherscan.io/tx/0x5577d4827401a3ca348a39daedf1f2b897daefe265303caa05cf18d18a5ef983) with a voucher.

## Reviewer notes

### Mechanism

mint(wallet, voucher, amount, mintType) checks mintActive, the 5,000 supply cap, the price and the per-wallet limit. For a non-public type it also checks allowlistMinted + amount <= maxAllowlist and _verifySignature(signer, keccak256(wallet), voucher), which compares the stored signer with ECDSA.recover of the eth-signed hash. setSigner (onlyOwner) replaces the signer. At block 26,438,999 both mint types are active, allowlistMinted is 408 of maxAllowlist 1,000, totalSupply is 1,529, the signer 0x2f2a…9b64 and the owner 0xa499…3daa have no code, and the owner has sent 73 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses only ECDSA.recover (lines 122-133).
- Ruled out: a closed path: mintActive(ALLOWLIST) is true and the allowlist cap is not reached (408 of 1,000).
- Ruled out: the earlier note's other setters (setToCustomValidatorAndSecurityPolicy, setTransferValidator) set the transfer validator, not the voucher signer; only setSigner changes it.
- Ruled out: a rated issue: the voucher is checked in the same call that uses it, and no replay of this code is recorded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
