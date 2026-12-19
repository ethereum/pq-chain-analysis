---
id: oldeus1155-ac3c15fe-fixed-signer
format: 2
title: Buyers' claims stop if this NFT mint's fixed issuer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the issuer's account takes real code without ERC-1271; the key cannot be replaced,
  so claims then stop.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  name: Oldeus1155
  code: verified
  code_url: https://etherscan.io/address/0xac3c15fe919f146d48e2daddfad0a3ec85d87934#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf4b5ab431b1f002b6f67e930522a07bd1ca46ff2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 69
impact: liveness
action: Keep the issuer's account free of real code, or make its new code answer ERC-1271, before that account migrates.
evidence_level: source
checks:
- id: issuer
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: issuer()(address)
  is: '0x0871c32d6f988ac375679b5e2d8c205bf281ca21'
  says: the key the signatures are checked against, in storage
  for:
  - evidence-3
  - what
- id: issuer-code
  code: '0x0871c32d6f988ac375679b5e2d8c205bf281ca21'
  is: empty
  says: the issuer is an account without code at the block, so its signature is checked with ECDSA
  for:
  - action
  - evidence-3
  - what
- id: issuer-set
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: contracts/Oldeus1155.sol
  line: 59
  has: issuer = issuer_;
  says: the issuer is written once, in the constructor
  for:
  - evidence-3
  - what
- id: no-setter
  selector: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: setIssuer(address)
  absent: true
  says: the runtime code has no function that sets the issuer
  for:
  - action
  - justification
  - what
- id: not-proxy
  code: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  is: contract
  bytes: 17890
  says: the address runs its own code, not a proxy or a delegation, so no upgrade replaces the key
  for:
  - notes
- id: reserve-sig
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: contracts/Oldeus1155.sol
  line: 221
  has: 'require(SignatureChecker.isValidSignatureNow(issuer, reservationHash, signature), ''_safeCheckReservation:
    invalid signature'');'
  says: a reservation is accepted only with a valid signature for the issuer
  for:
  - evidence-1
  - what
- id: claim-sig
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: contracts/Oldeus1155.sol
  line: 227
  has: 'require(SignatureChecker.isValidSignatureNow(issuer, claimHash, signature), ''_safeCheckClaim: invalid signature'');'
  says: a claim is accepted only with a valid signature for the issuer
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck-ecdsa
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 30
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: the issuer's signature is first recovered with ECDSA
  for:
  - evidence-1
  - what
- id: sigcheck-1271
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: when the recovery fails the issuer's address is asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-open
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: claimOpen()(bool)
  is: true
  says: claiming is open at the block
  for:
  - what
- id: not-paused
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: auction-exists
  call: '0x9bbfbc602c2b6b2de55b9b3b9740830f3da93a67'
  fn: exists(address)(bool)
  args:
  - '0xadac20a8285f29551e2bba86b23099d94ea0b4eb'
  is: false
  says: the auction lookup claim makes first answers for a reserver, so a claim reaches the signature check
  for:
  - notes
- id: unclaimed
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: reservations(address)(uint16,bool)
  args:
  - '0xadac20a8285f29551e2bba86b23099d94ea0b4eb'
  is:
  - 1
  - false
  says: the reserver of that transaction holds one reservation and has not claimed it
  for:
  - evidence-2
- id: reserve-open
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: reserveOpen()(bool)
  is: false
  says: reserving is switched off at the block
  for:
  - what
- id: reserved
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: reservedSupply()(uint16)
  is: 3432
  says: 3,432 tokens are reserved
  for:
  - what
- id: auction-supply
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: auctionSupply()(uint16)
  is: 2284
  says: 2,284 tokens are set aside for the auction
  for:
  - what
- id: max-supply
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: maxSupply()(uint16)
  is: 5555
  says: the cap is 5,555
  for:
  - what
- id: cap-require
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: contracts/Oldeus1155.sol
  line: 74
  has: 'require(quantity + reservedSupply + auctionSupply <= maxSupply, ''reserve: insufficient supply'');'
  says: a reservation must fit under the cap with the reserved and auction supplies counted
  for:
  - what
- id: reserve-flag-require
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: contracts/Oldeus1155.sol
  line: 72
  has: 'require(reserveOpen, ''reserve: not open'');'
  says: reserving needs its flag on
  for:
  - what
- id: reopen-flag
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: contracts/Oldeus1155.sol
  lines:
  - 171
  - 173
  has: function setReserveOpen(bool reserveOpen_) external onlyOwner {
  says: the owner can switch reserving on again
  for:
  - what
- id: reopen-supply
  source: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  file: contracts/Oldeus1155.sol
  lines:
  - 157
  - 159
  has: function setAuctionSupply(uint16 auctionSupply_) external onlyOwner {
  says: the owner can lower the auction supply that blocks a reservation
  for:
  - what
- id: owner
  call: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  fn: owner()(address)
  is: '0xf4b5ab431b1f002b6f67e930522a07bd1ca46ff2'
  says: the owner that can reopen reserving
  for:
  - what
- id: owner-code
  code: '0xf4b5ab431b1f002b6f67e930522a07bd1ca46ff2'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xf4b5ab431b1f002b6f67e930522a07bd1ca46ff2'
  is: 64
  says: the owner key is live, it has sent transactions
  for:
  - what
- id: tx-reserve
  tx: '0x9a8be468ef103f0872fe495028c45622d1c58da5c321a231fc3ca035acce321c'
  to: '0xac3c15fe919f146d48e2daddfad0a3ec85d87934'
  ok: true
  says: a reservation with the issuer's signature went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac3c15fe, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Oldeus1155 0xac3c15fe, verified source read at the block: the claim path trusts one issuer key written
    only in the constructor (line 59), the runtime code has no setIssuer selector, the contract is not a proxy and
    has no upgrade path, and updateOperatorFilterRegistryAddress writes the filter registry, not the issuer, so
    the row''s root issue is fixed-signer, not rotate-signer. The card is PQ-17, INFORMATIONAL rather than the study''s
    LOW: a signer whose account takes real code is refused only when that code answers no ERC-1271 (the contract
    tries ECDSA then a staticcall to the signer), so a new key needs a new deployment and a signer that keeps an
    ERC-1271 answer keeps working. State at the block: claiming is open (claimOpen true, not paused, an unclaimed
    paid reservation), reserving is shut by its flag and the 5,555 cap, and the live owner can reopen it with setReserveOpen
    and setAuctionSupply. The refuter re-read the issuer write, the absent setter, the proxy slots and the claim
    guards and agreed with no objection, including the move. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the issuer is written only in the constructor with no setter, no proxy and no upgrade, and claiming is open and needs that signature through SignatureChecker, which falls back to ERC-1271 only when the signer answers it."
  claims: "a6016cf2924715b4a929b461ae755ecb8728a8675beb95259a0349ab25483e96"
related: []
---

## What happens

Oldeus1155 mints NFTs to buyers who reserved them. Claiming is open and needs the issuer's signature, and no function replaces that key. Reserving is shut by its flag and the cap; the owner can reopen it. If the issuer's account takes real code without ERC-1271, claims stop.

## Evidence

- [reserve and claim](https://etherscan.io/address/0xac3c15fe919f146d48e2daddfad0a3ec85d87934#code) check the caller's signature with ECDSA, then the issuer's ERC-1271; an EIP-7702 delegation still recovers.
- A [reservation](https://etherscan.io/tx/0x9a8be468ef103f0872fe495028c45622d1c58da5c321a231fc3ca035acce321c) of one token with the issuer's signature went through; it is still unclaimed.
- [The contract](https://etherscan.io/address/0xac3c15fe919f146d48e2daddfad0a3ec85d87934#readContract) keeps its issuer in storage, set once at deployment: 0x0871…ca21, an account without code.

## Reviewer notes

### Mechanism

Oldeus1155.sol keeps the issuer in storage (line 41), written once in the constructor (line 59); no other function writes it and the address is not a proxy, so only a new deployment changes it. reserve (line 73) and claim (line 102) call _safeCheckReservation (219-223) and _safeCheckClaim (225-229), which hash the caller, the issuer and the order and require SignatureChecker.isValidSignatureNow(issuer, hash, signature) (lines 221 and 227). OpenZeppelin 4.8's SignatureChecker tries ECDSA.tryRecover first (line 30) and, on failure, staticcalls ERC-1271 on the signer (lines 35-40). Under EIP-8151 ecrecover returns nothing for an account with real code, so the issuer's plain signature fails and only an ERC-1271 answer from its new code keeps a claim valid; an EIP-7702 delegation still recovers. At the block claimOpen is true and paused false; reserving is shut (reserveOpen false and 3,432 plus 2,284 over the 5,555 cap), and setReserveOpen and setAuctionSupply, both onlyOwner, can reopen it. The issuer is 0x0871c32d6f988ac375679b5e2d8c205bf281ca21, an account without code (nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: there is one (lines 35-40), so the card says only that new code answering no ERC-1271 is refused; code that implements it keeps working.
- Ruled out: A function that replaces the issuer: all 23 source files were searched for a write to `issuer`; the only one is the constructor (line 59). The setters at lines 157-254 change the auction supply, the two contracts, the flags, the prices, the URI and the operator filter registry, not the issuer; no setIssuer selector is in the runtime code.
- Ruled out: An upgrade: the address runs 17,890 bytes of its own code, not a proxy or a delegation, and the dossier names no implementation, so no upgrade can replace the key.
- Ruled out: The signed path being closed: claiming is open (claimOpen true, not paused), the auction lookup in claim answers for a reserver, and a reservation made in transaction 0x9a8be468ef103f0872fe495028c45622d1c58da5c321a231fc3ca035acce321c is still unclaimed; reserving is shut (flag off, 3,432 plus 2,284 over the 5,555 cap) but the owner can reopen it with setReserveOpen and setAuctionSupply.
- Ruled out: A gas amount fixed in the code: the recovery is an internal call with all remaining gas, and the dossier lists no replays, so nothing fails with nobody migrating.
- Ruled out: A signature another party relied on earlier (PQ-15): the issuer's signature is checked in the same call that uses it, a buyer's own claim, so this is a notice.
- Ruled out: Copies: the dossier lists one address in this code family; this card is this address alone.
- Ruled out: A project name: the verified source names no team, so the card names none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
