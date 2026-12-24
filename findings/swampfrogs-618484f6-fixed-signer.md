---
id: swampfrogs-618484f6-fixed-signer
format: 2
title: Swamp Frogs presale signer is fixed in the code and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  name: SwampFrogs
  code: verified
  code_url: https://etherscan.io/address/0x618484f6b11649b97d8d291cd91461c0cb1b0f8c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2b6fac210ea2ebefe734432d3e91c2765134dfb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the presale signer's account free of real code before turning the presale back on, or use the public
  mint.
evidence_level: source
checks:
- id: recover
  source: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  file: C/Users/hunte/Documents/swampfrogs-contract/contracts/SwampFrogs.sol
  line: 54
  has: recover(_signature) == PRESALE_SIGNER
  says: presaleMint compares the recovered address with PRESALE_SIGNER
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: signer
  source: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  file: C/Users/hunte/Documents/swampfrogs-contract/contracts/SwampFrogs.sol
  line: 23
  has: address public constant PRESALE_SIGNER = 0x95223bA4Dd076588aC34546367839D06720D682b;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x95223ba4dd076588ac34546367839d06720d682b'
  is: empty
  says: the presale signer has no code
  for:
  - evidence-2
- id: public
  source: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  file: C/Users/hunte/Documents/swampfrogs-contract/contracts/SwampFrogs.sol
  lines:
  - 62
  - 70
  has: function publicMint(uint256 _tokenCount) external nonReentrant payable {
  says: publicMint mints without a signature
  for:
  - justification
- id: toggle
  source: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  file: C/Users/hunte/Documents/swampfrogs-contract/contracts/SwampFrogs.sol
  lines:
  - 94
  - 104
  has: function toggleSale() external onlyOwner {
  says: the owner toggles the sale and the presale
  for:
  - action
  - what
- id: sale-off
  storage: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  slot: '0xb'
  is: '0x000000000000000000010101c2b6fac210ea2ebefe734432d3e91c2765134dfb'
  says: 'owner set, presale and public flags on, _isActive off: the sale is off'
  for:
  - justification
  - what
- id: owner
  nonce: '0xc2b6fac210ea2ebefe734432d3e91c2765134dfb'
  min: 98
  says: the owner is a live account
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: no-1271
  bytecode: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: who-sends
  source: '0x618484f6b11649b97d8d291cd91461c0cb1b0f8c'
  file: '/C/Users/hunte/Documents/swampfrogs-contract/contracts/SwampFrogs.sol'
  line: 53
  has: 'bytes32 message = keccak256(abi.encodePacked(msg.sender, _tokenCount, _purchaseLimit, PRESALE_ID));'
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
- who: RefuterB58b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Swamp Frogs: presaleMint checks a fixed PRESALE_SIGNER; the sale is off (slot 11) but the live
    owner can reopen it (dormant); publicMint needs no signature: a migration notice. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "943e9bf280905448ed16e9615b7c20dbbfebbc399ebaf22d75435f451d0368fd"
related: []
---

## What happens

Swamp Frogs' presaleMint accepts only a signature that recovers to a signer fixed in the code. If that account takes real code, presale mints are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The sale is switched off at the block; the owner can switch it back on.

## Evidence

- [presaleMint](https://etherscan.io/address/0x618484f6b11649b97d8d291cd91461c0cb1b0f8c#code) requires the recovered address to equal the constant PRESALE_SIGNER.
- The [presale signer](https://etherscan.io/address/0x95223ba4dd076588ac34546367839d06720d682b) is an account without code.

## Reviewer notes

### Mechanism

presaleMint (lines 45-59) requires _isActive and _presaleActive, then recovers an eth-signed message over (msg.sender, count, limit, PRESALE_ID) with OpenZeppelin ECDSA and requires it to equal PRESALE_SIGNER, a constant (line 23). No function changes it and the code holds no isValidSignature selector. Under EIP-8151 a signer with real code recovers nothing, so presale mints revert. publicMint (line 62) mints without a signature at the same price. Storage slot 11 packs owner, reserveClaimed, _presaleActive, _publicSaleActive and _isActive; at the block _isActive is false, so both mints are off; the live owner can call toggleSale. 365 of 9,999 are minted. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Ruled out: a sale closed for good: the owner (nonce 98) can toggle the sale back on and supply is below the cap.
- Ruled out: locked funds: the contract holds no ETH; withdraw is owner-only and needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
