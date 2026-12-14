---
id: unicornclub-488b3bdc-rotate-signer-before-migrating
format: 2
title: NFT mint allowlist signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist mints count only a stored signer; the owner can replace it, so the signer can rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  name: UnicornClub
  code: verified
  code_url: https://etherscan.io/address/0x488b3bdceb2a8c254ea43dec6590f9154739dc2f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8180caad34ed779883adae26282c4b561bf788fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Call setSigner with a new key before the current signer's account moves to real code, if allowlist mints
  are to be used.
evidence_level: source
checks:
- id: presale
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 80
  has: if( hash.toEthSignedMessageHash().recover(signature) != signer) revert NotWhitelisted();
  says: presaleMint recovers the signature and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: og
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 99
  has: recover(signature) != signer
  says: ogMint recovers the signature and requires the stored signer
  for:
  - justification
  - what
- id: presale-gate
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 81
  has: saleStatus != SaleStatus.PRESALE
  says: presaleMint needs the sale in presale state
  for:
  - what
- id: og-gate
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 102
  has: saleStatus != SaleStatus.OG
  says: ogMint needs the sale in OG state
  for:
  - what
- id: public
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 70
  has: saleStatus != SaleStatus.PUBLIC
  says: publicMint runs in the public state and takes no signature
  for:
  - what
- id: status
  call: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  fn: saleStatus()(uint8)
  is: '3'
  says: the sale is in the public state
  for:
  - what
- id: setter
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 152
  has: function setSigner(address _newAddress) external onlyOwner {
  says: setSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x8180caad34ed779883adae26282c4b561bf788fe'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
- id: signer-code
  code: '0x034ff4c93efd09cc00f93ba35d79539d49924134'
  is: empty
  says: the stored signer account has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0x034ff4c93efd09cc00f93ba35d79539d49924134'
  is: 22
  says: the stored signer account has sent 22 transactions
  for:
  - notes
- id: signer-slot
  storage: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  slot: '0xe'
  is: '0x000000000000000000000103034ff4c93efd09cc00f93ba35d79539d49924134'
  says: the stored signer is 0x034ff4c9…4134 (the next byte up is the sale state, 3)
  for:
  - what
- id: owner
  call: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  fn: owner()(address)
  is: '0x8180caad34ed779883adae26282c4B561bF788fE'
  says: the owner is the account with no code
  for:
  - action
- id: presale-setter
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 163
  has: function setPresaleOn() external onlyOwner{
  says: only the owner can switch the sale to presale
  for:
  - what
- id: og-setter
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 166
  has: function setOgOn() external onlyOwner {
  says: only the owner can switch the sale to OG
  for:
  - what
- id: public-sig
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 69
  has: function publicMint(uint256 amount) external payable nonReentrant{
  says: publicMint takes only an amount, no signature
  for:
  - what
- id: nft
  source: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  file: contracts/UnicornClub.sol
  line: 24
  has: contract UnicornClub is ERC721A, Ownable, ReentrancyGuard {
  says: the contract is an ERC721A token
  for:
  - notes
- id: no-1271
  selector: '0x488b3bdceb2a8c254ea43dec6590f9154739dc2f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-488b3bdc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the signed presale and OG mints require the stored
    signer, which the owner replaces with setSigner; the sale status reads public, so those paths are dormant as
    read and the owner can reopen them.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint/ogMint (UnicornClub.sol:80,99) require recovered signer == stored signer; sale is PUBLIC (enum index 3, line 35), owner-only setPresaleOn/setOgOn reopen them, setSigner rotates."
  claims: "9423c8404e7c62392eb595d8c2a138a6284cffa41e41c49a561e98a9500f6e01"
- who: "skylenet:T-01a266fe-6c55-75a3-b8e8-e50629ea4193, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint and ogMint recover against the stored signer (80, 99); setSigner is owner-only (152), no ERC-1271; sale is public, so the signed paths are dormant and the owner can reopen them."
  claims: "9423c8404e7c62392eb595d8c2a138a6284cffa41e41c49a561e98a9500f6e01"
related: []
---

## What happens

Presale and OG mints require the ECDSA signer of an allowlist signature to be the stored signer. A signer account that takes real code stops counting; an EIP-7702 delegation keeps working. Both need the sale set to presale or OG by the owner; it is public now, and public minting takes no signature.

## Evidence

- [presaleMint](https://etherscan.io/address/0x488b3bdceb2a8c254ea43dec6590f9154739dc2f#code) recovers the signature and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x488b3bdceb2a8c254ea43dec6590f9154739dc2f#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

presale and og: recovery against the stored signer; setter: owner-only replacement; owner-code, signer-code: both accounts have no code; signer-nonce: the signer has sent transactions; status: sale state; signer-slot, owner: tie the accounts to the stored signer and owner; nft: token contract; no-1271: no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: no-1271 shows the selector absent; presale and og show a plain recovery.
- Ruled out: Guards read: status shows the sale is public; presale-gate and og-gate show the signed functions need another state; presale-setter and og-setter show the owner switches it.
- Ruled out: Direct path: public and public-sig show a mint with no signature while the sale is public.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
