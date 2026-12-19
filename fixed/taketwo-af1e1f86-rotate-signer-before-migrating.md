---
id: taketwo-af1e1f86-rotate-signer-before-migrating
format: 2
title: Take Two presale needs a signer without real code if the owner reopens it
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer key moves to real code; the signer is unset and the owner can set
  a new one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  name: TakeTwo
  code: verified
  code_url: https://etherscan.io/address/0xaf1e1f8663cb80d392b6de086121dca2d2cc013e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ffe8abf82eb24132ff7d06c1aadb3441bc9c444'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a presale signer whose account has no real code, and replace it with setSigner before that account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  file: contracts/TakeTwo.sol
  line: 42
  has: require(_signerAddress == keccak256(
  says: presaleMint compares the stored signer with the recovered address
  for:
  - evidence-1
  - what
- id: ecdsa2
  source: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  file: contracts/TakeTwo.sol
  line: 47
  has: ').recover(signature), "Take Two: Signer Mismatch");'
  says: the address is recovered from the buyer's signature with ECDSA, and a mismatch reverts
  for:
  - evidence-1
  - what
- id: presalestate
  source: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  file: contracts/TakeTwo.sol
  line: 40
  has: 'require(state == Status.PRESALE_LIVE, "Take Two: Presale Not Live");'
  says: presaleMint works only in the presale state
  for:
  - what
- id: zero
  source: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: if (signer == address(0)) {
  says: recover never returns the zero address, so an unset signer matches no signature
  for:
  - what
- id: rotate
  source: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  file: contracts/TakeTwo.sol
  lines:
  - 87
  - 89
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setstate
  source: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  file: contracts/TakeTwo.sol
  line: 74
  has: function setSaleState(Status _state) external onlyOwner {
  says: the owner sets the sale state
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  file: contracts/TakeTwo.sol
  lines:
  - 111
  - 115
  has: function withdraw() external onlyOwner {
  says: the ETH held is mint revenue the owner withdraws to fixed team addresses
  for:
  - whose
- id: owner
  call: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  fn: owner()(address)
  is: '0x7ffe8abf82eb24132ff7d06c1aadb3441bc9c444'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7ffe8abf82eb24132ff7d06c1aadb3441bc9c444'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x7ffe8abf82eb24132ff7d06c1aadb3441bc9c444'
  min: 70
  says: the owner has sent transactions, a live key
  for:
  - evidence-2
- id: state
  call: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  fn: state()(uint8)
  is: '2'
  says: the sale state is SALE_LIVE, the public sale, not the presale
  for:
  - evidence-2
  - what
- id: layout
  storage: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  slot: 8
  is: '0x0000000000000000000000027ffe8abf82eb24132ff7d06c1aadb3441bc9c444'
  says: slot 8 packs the owner and the sale state, which fixes the layout that puts the signer in slot 16
  for:
  - what
- id: signer
  storage: '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  slot: 16
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the presale signer is unset
  for:
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf1e1f8663cb80d392b6de086121dca2d2cc013e'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-af1e1f86, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TakeTwo: presaleMint needs the stored signer''s ECDSA signature; signer unset and presale closed
    at the block, the live owner can set both. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint compares ecrecover with slot 16 signer, zero at the block; setSigner and setSaleState owner-only; owner live"
  claims: "a865cbca1681cc76ba29af4e92603ec8ff1d5ab225bbea824c187d2aeed46288"
related: []
---

## What happens

Take Two's presale mint needs an ECDSA signature from one stored signer key, which the owner can replace. At this block the signer is unset and the public sale is on, so the presale is closed until the owner reopens it. A signer whose account has real code would stop it.

## Evidence

- [presaleMint](https://etherscan.io/address/0xaf1e1f8663cb80d392b6de086121dca2d2cc013e#code) requires the recovered address to equal the stored signer; setSigner and setSaleState are owner-only.
- The [contract](https://etherscan.io/address/0xaf1e1f8663cb80d392b6de086121dca2d2cc013e#readContract) reports sale state 2, the public sale, and an owner account without code.

## Reviewer notes

### Mechanism

presaleMint (TakeTwo.sol 36-53) requires state PRESALE_LIVE (line 40), then recovers an eth-signed hash of msg.sender with OpenZeppelin ECDSA.recover and requires it to equal _signerAddress (lines 42-47). recover reverts when ecrecover returns zero (ECDSA.sol 170), so with the signer unset no signature passes. setSigner (87-89) and setSaleState (74-76) are onlyOwner. Storage layout: slot 8 packs Ownable _owner and state (read: owner 0x7ffe...c444 and state 2), slots 9-12 match presalePrice, price, maxPresaleMintsPerWallet and maxMintsPerWallet calls, 13 revealed, 14 baseURI, 15 provenance, 16 _signerAddress, which reads zero. The owner is an account without code, nonce 70, so it can still set a signer and reopen the presale. The ETH held leaves only through owner-only withdraw to three fixed team addresses (111-115).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: presaleMint has none (lines 42-47).
- Ruled out: a key-only direct call by the signer doing the same act: the signer is the team's key, not the buyer; buyers have the public mint (line 55), which needs no signature, so this is not a signed shortcut of the key holder.
- Ruled out: something that breaks by itself: no fixed gas amount; the recovery is a plain ecrecover through OpenZeppelin ECDSA; no replays are listed.
- Ruled out: path closed for good: the owner is a live account without code and can call setSigner and setSaleState.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
