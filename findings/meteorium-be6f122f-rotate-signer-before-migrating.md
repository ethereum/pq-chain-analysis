---
id: meteorium-be6f122f-rotate-signer-before-migrating
format: 2
title: Meteorium burn approvals stop when the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: burns fail when the key''s account takes real code, until the owner sets a fresh
  key.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  name: Meteorium
  code: verified
  code_url: https://etherscan.io/address/0xbe6f122f79c80022eb30b358f8445df8bf50307d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17ccc50df2b4f9ac0520d0a840e7fdf1afd91786'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Move burn signing to a new key and set it with updateBackAuthority before the current key's account takes
  real code.
evidence_level: source
checks:
- id: burn-source
  source: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  file: Meteorium.sol
  lines:
  - 2732
  - 2743
  has: backAuthority != keccak256( abi.encodePacked(msg.sender, tokenId) ).toEthSignedMessageHash().recover(signature)
  says: burn accepts a token's burn only when the signature recovers to the stored backAuthority
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover-line
  source: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  file: Meteorium.sol
  line: 2511
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is verified with the ecrecover precompile, called without a gas constant
  for:
  - evidence-1
  - justification
  - what
- id: key-set
  call: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  fn: backAuthority()(address)
  is: '0x8734a7ea99895869a16d2c2fc5dbad78a40f1c70'
  says: the trusted signing key is set at the block
  for:
  - notes
- id: key-account
  code: '0x8734a7ea99895869a16d2c2fc5dbad78a40f1c70'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: key-quiet
  nonce: '0x8734a7ea99895869a16d2c2fc5dbad78a40f1c70'
  is: 0
  says: 'the key''s account has never sent a transaction: it signs off chain'
  for:
  - notes
- id: rotate
  source: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  file: Meteorium.sol
  lines:
  - 2641
  - 2642
  has: function updateBackAuthority(address authority) external onlyOwner {
  says: updateBackAuthority writes the stored key, restricted to the owner
  for:
  - action
  - justification
  - what
- id: owner-gate
  source: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  file: Meteorium.sol
  line: 1905
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the contract's owner can call owner-gated functions
  for:
  - action
- id: owner
  call: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  fn: owner()(address)
  is: '0x17ccc50df2b4f9ac0520d0a840e7fdf1afd91786'
  says: who can replace the key at the block
  for:
  - action
  - justification
  - what
- id: owner-sent
  nonce: '0x17ccc50df2b4f9ac0520d0a840e7fdf1afd91786'
  min: 1
  says: the owner has broadcast transactions
  for:
  - notes
- id: supply
  call: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  fn: totalSupply()(uint256)
  is: 194
  says: 194 tokens of the collection exist at the block
  for:
  - what
- id: burn-tx
  tx: '0xcd510d71fc3d8a4b0c7b2ce4150bb299ea0105398d0f2b97875be92206273c9d'
  to: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  ok: true
  says: a burn call with a signature succeeded
  for:
  - evidence-2
  - what
  - whose
- id: delegation-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change still recovers an account whose code is a 7702 delegation indicator
  for:
  - what
- id: transfer-tx
  tx: '0x46a9312ac57a4aeba8ad6bb4f1ce3ec2344e040063fb1b349ea3671c1bf087c6'
  to: '0xbe6f122f79c80022eb30b358f8445df8bf50307d'
  ok: true
  says: the collection's latest traced call is a transfer between holders (safeTransferFrom), not a burn
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be6f122f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the burn transaction succeeded at block 17,109,664, not 17,109,792 as the card says
    (the author''s own burn-tx check printed 17,109,664 and my receipt read agrees); the card must state the tx''s
    real block; evidence-2: burns have been unused since block 17,923,015 per the study''s tables and a live owner
    could restart them; a dormant path a live owner could restart stays a notice that states the dormancy, and this
    card never states it (the card was edited after this answer)'
- who: reader-80, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Meteorium NFT collection (verified): burn verifies a signature with plain ecrecover against the
    stored backAuthority (a codeless EOA, nonce 0), replaceable by the live owner (nonce 119) with updateBackAuthority;
    no ERC-1271 path. PQ-17 migration notice, INFORMATIONAL (the row was LOW): nothing breaks until that account
    takes real code; a delegation still verifies; the owner rotates the key first. Burns are dormant: the collection''s
    recent calls are transfers between holders (safeTransferFrom), the records'' last burn is the 2023 transaction
    at block 17,109,664, and a live owner can set a fresh key and restart burns - the card now states the dormancy
    (the refuter''s objection), and a check shows the latest traced call is a transfer. The refuter''s first objection
    (the card dated the burn transaction block 17,109,792) was likewise correct: the receipt reads block 17,109,664,
    and the evidence bullet is corrected. Both objections resolved by the reader''s correction and re-submission;
    the mechanism, pattern, severity and action stand.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: burn requires the signature to recover to the stored backAuthority (source lines 2732-2743 re-read) with a plain ecrecover call and no gas constant (line 2511, not PQ-14); the key is set (0x8734a7ea, codeless, nonce 0) and only the owner (0x17ccc50d, nonce 119) can replace it via updateBackAuthority (lines 2641-2642 behind the owner gate); mint is a direct caller comparison against mintAuthority and is untouched by the change; the burn transaction succeeded at block 17,109,664 (receipt re-read in this thread and by the refuter), and the dormancy is now stated on the card with a check: the collection's latest traced call is a transfer between holders, the last recorded burn ran in 2023, and the live owner can restart burns by setting a fresh key - a dormant path a live owner could restart, which is exactly a PQ-17 notice that states its dormancy. The two refuter objections (the evidence bullet's block number, and the previously unstated dormancy) were corrected by the reader and re-submitted. INFORMATIONAL fits; whose left empty is honest since nothing on chain shows who holds the key. No other card covers this address."
  claims: "b8fcec9f13ba0dfaae63103fd83200e297aa06f09aa53d56bd94bab25f690161"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the burn source line, the stored plain key, the owner-only updateBackAuthority and the dormant burn path all re-read as the card states at the block; the only skip is a written reference"
  claims: "b8fcec9f13ba0dfaae63103fd83200e297aa06f09aa53d56bd94bab25f690161"
related: []
---

## What happens

Meteorium is an NFT collection (194 tokens); burns need a signature from the stored key. If that key's account takes real code, burns revert until the owner sets a fresh key; a delegation still works. Burns are dormant: recent calls are transfers, the last ran in 2023; the owner can restart them.

## Evidence

- burn verifies each signature with ecrecover and accepts it only when it matches the stored signing key: [code](https://etherscan.io/address/0xbe6f122f79c80022eb30b358f8445df8bf50307d#code)
- A burn call with a signature succeeded at block 17,109,664: [a real transaction](https://etherscan.io/tx/0xcd510d71fc3d8a4b0c7b2ce4150bb299ea0105398d0f2b97875be92206273c9d)

## Reviewer notes

### Mechanism

burn(tokenId, signature) computes keccak256(abi.encodePacked(msg.sender, tokenId)), wraps it as an EIP-191 personal-sign hash and recovers the signature with OpenZeppelin's ECDSA library, whose tryRecover calls the ecrecover precompile without a gas constant (line 2511). The recovered address must equal the stored backAuthority (lines 2737-2740); any other result reverts UnauthorizedBurn. On success _burn(tokenId, true) requires the caller to own the token or be approved for it (lines 1204-1214) and emits ConsumedToken. backAuthority has one writer: updateBackAuthority (lines 2641-2646), restricted to the owner. At block 26,438,999 backAuthority is 0x8734a7ea99895869a16d2c2fc5dbad78a40f1c70, an account with no code that has never sent a transaction (nonce 0): a key that only signs off chain. The owner is 0x17ccc50df2b4f9ac0520d0a840e7fdf1afd91786, an EOA that has sent 119 transactions. mint compares msg.sender with mintAuthority (line 2749), a direct call from a contract at 0x27d20b25c11bcfd02041398535fbe22f4d1904cc, so the change does not touch it. Under EIP-8151 the precompile returns nothing for an account with real code, so recover() reverts and every burn fails until the owner installs a fresh key; an EIP-7702 delegation still recovers. The study's tables show 72 burn signatures, all recovered to 0x8734a7ea..., the last at block 17,923,015; the 14 calls of the last 90 days are token transfers, not burns. Nothing on chain shows who holds the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the verified source never calls isValidSignature; the recovered address is compared only with the stored key.
- Ruled out: The fixed-gas issue: the recovery is a plain ecrecover call with no gas constant (line 2511).
- Ruled out: The rated re-checked-signature issue: the burn signature is presented and checked in the same call that burns; no other party holds it first.
- Ruled out: A direct unsigned path to the same act: no other function burns a token (one _burn caller in the source), and mint compares the caller, not a signature.
- Ruled out: A closed path: the key is set, its account has no code, the owner is a live EOA, and burn reads no pause, phase or cap besides the signature; nothing closed it.
- Ruled out: Not an unused implementation: no proxy points here, the address is the collection itself, and it was called 14 times in the last 90 days (token transfers).
- Ruled out: Key state: the stored key is not a contract at the block, and it matches the address the study's tables recovered in 72 real burns.
- Ruled out: Nothing fails with nobody migrating: no fixed or tight gas amount, and no replay is listed for this code; burns keep working for a key without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
