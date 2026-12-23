---
id: vault-2c4a657c-fixed-signer
format: 2
title: Vault's Seaport listings stop if its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; the owner can still withdraw and accept bids directly.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xf811d9374b50afc1348ccad3885159215ff73196#code
  proxy_of: '0xf811d9374b50afc1348ccad3885159215ff73196'
  copies: 1
  upgradeable: 'no'
  admin: '0x74e06afdda6002abe61031c7812d9e05347ec76d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell vault owners to withdraw items before moving to real code, or deploy vaults that ask such owners through
  ERC-1271.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  line: 570
  has: if (ECDSA.recover(digest, listingDetails.signature) != owner) {
  says: isValidSignature accepts a listing only if its ECDSA signer is the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offerer
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  line: 544
  has: order.offerer = address(this);
  says: the checked Seaport order has this vault as its offerer, so a buyer fills it
  for:
  - what
- id: seaport
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  lines:
  - 80
  - 81
  has: ISeaport(0x00000000006c3852cbEf3e08E8dF289169EdE581);
  says: the vault's listings are Seaport orders
  for:
  - what
- id: init-set
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  line: 102
  has: owner = _owner;
  says: initialize is the only place that writes the owner
  for:
  - evidence-1
  - what
- id: init-guard
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  lines:
  - 97
  - 99
  has: revert AlreadyInitialized();
  says: initialize reverts once forward is set, so the owner cannot be written again
  for:
  - evidence-1
  - what
- id: forward
  call: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  fn: forward()(address)
  is: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  says: 'the vault is initialized: forward is set'
  for:
  - what
- id: owner
  call: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  fn: owner()(address)
  is: '0x74e06afdda6002abe61031c7812d9e05347ec76d'
  says: the owner whose signature the vault accepts
  for:
  - evidence-1
- id: ownercode
  code: '0x74e06afdda6002abe61031c7812d9e05347ec76d'
  is: empty
  says: the owner's account has no code at the block, so its signatures count today
  for:
  - evidence-1
- id: registered
  call: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  fn: vaults(address)(address)
  args:
  - '0x74e06afdda6002abe61031c7812d9e05347ec76d'
  is: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  says: Forward records this address as the owner's vault
  for:
  - notes
- id: withdraw
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  lines:
  - 114
  - 122
  has: // Only the owner can withdraw tokens
  says: withdrawERC721s is open to the owner by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw1155
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  lines:
  - 187
  - 195
  has: // Only the owner can withdraw tokens
  says: withdrawERC1155s is open to the owner by a direct call
  for:
  - evidence-2
- id: bid
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  lines:
  - 267
  - 275
  has: // Only the owner can accept bids
  says: acceptSeaportBid is open to the owner by a direct call
  for:
  - evidence-2
  - justification
  - what
- id: deposit-guard
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Vault.sol
  lines:
  - 471
  - 478
  has: revert TokenDepositIsTooOld();
  says: a listing needs an item deposited within softWithdrawTimeLimit
  for:
  - notes
- id: limit
  call: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  fn: softWithdrawTimeLimit()(uint256)
  is: 2592000
  says: the deposit window for listings is 30 days at the block
  for:
  - notes
- id: limit-setter
  source: '0x2c4a657ca49f661db61578e1bf6921c2b6088aef'
  file: src/Forward.sol
  lines:
  - 243
  - 249
  has: function updateSoftWithdrawTimeLimit(uint256 newSoftWithdrawTimeLimit)
  says: Forward's owner can change the deposit window
  for:
  - notes
- id: fill
  bytecode: '0x00000000006c3852cbef3e08e8df289169ede581'
  has: 63a8174404
  says: Seaport has the public matchOrders, which anyone may send, the vault's owner included
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2c4a657c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: third-party does not fit: the only loser of a failed listing is the owner (the signer),
    whose wallet can vouch in the buyer''s fill once the buyer calls it first, the fixed-owner case PQ-17 says the
    amendment covers; nothing is locked (withdraw and bids stay direct), so the card is covered by the vouch and
    belongs in fixed/, not findings/; facts: contract.admin as the vault owner is not who can reconfigure; the vault''s
    settings are Forward''s, set by Forward''s owner 0xf3d63166f0ca56c3c1a3 (the card was edited after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: This Vault clone approves Seaport listings only when ECDSA recovers its owner, set once by initialize;
    withdrawals and accepting bids stay direct owner calls. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness,
    with no unfixed: covered by the vouch. The author wrote unfixed third-party; the refuter objected that the owner,
    who signs, is the only one who loses. I first applied the lead''s 15:00 interim on #209 (signer loses, someone
    else sends: no-vouch); the verifier then showed Seaport''s public matchOrders (0xa8174404, in the code at the
    block), so the owner can send the sale itself and vouch first, which the same interim counts as covered. unfixed
    removed, what-2 and the mechanism say so, with a bytecode check for matchOrders. The card stays a candidate
    on its open question (what the vault holds). Refuter''s minor point, contract.admin naming the vault owner rather
    than Forward''s owner, is a scaffold fact I left as read and raise on the task.'
- who: "reader-191"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner is the only listing signer, set once (Vault.sol:570, 97-102); direct withdraw/bid stay open; Seaport's public matchOrders lets the losing owner vouch and send the sale"
  claims: "235a543f7e37b050c4a17b9f11d66d8e394b92819b359e95d2b17338c9727fed"
related: []
---

## What happens

The vault keeps NFTs for its owner and approves a Seaport listing only if the owner signed it with ECDSA; the owner is set once. If the owner's account takes real code, listings fail unless its wallet vouches in the sale, which it can send itself. Withdrawing and accepting bids still work.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x2c4a657ca49f661db61578e1bf6921c2b6088aef#code) requires the listing's ECDSA signer to be the stored owner, which only the one-time initialize sets.
- [withdrawERC721s, withdrawERC1155s and acceptSeaportBid](https://etherscan.io/address/0x2c4a657ca49f661db61578e1bf6921c2b6088aef#code) stay open to the owner by a direct call.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the Vault code, created and initialized by the Forward contract (forward() at the block is 0x8565...f38e, whose vaults(owner) returns this address). Seaport 1.1 asks this vault, the offerer of its listings, through ERC-1271: isValidSignature (Vault.sol, lines 419-575) decodes the listing details, rebuilds the Seaport order with this vault as offerer, checks the item was deposited within softWithdrawTimeLimit (30 days at the block, settable by Forward's owner), the price against the oracle and the royalties, and then requires ECDSA.recover(digest, signature) to equal the stored owner (line 570). The owner is written only by initialize (line 102), which reverts once forward is set (lines 97-99), so the key cannot be replaced. The owner at the block, 0x74e0...c76d, has no code. If it takes real code, every listing from this vault fails; a buyer's fill cannot make the owner's account vouch. The owner keeps direct paths: withdrawERC721s and withdrawERC1155s (owner only, royalties paid at the oracle price) and acceptSeaportBid (owner only). Seaport's public matchOrders and matchAdvancedOrders let anyone send the sale, the owner included, so the owner who loses can run its own wallet first and vouch: under the lead's interim of 2026-12-21 15:00 on #209, a signer who can send the checking transaction itself is covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature only recovers with ECDSA (line 570).
- Ruled out: a way to replace the owner: only initialize writes it (line 102) and it reverts once forward is set (lines 97-99); forward is set at the block.
- Ruled out: an implementation used alone: this address is an initialized clone, registered in Forward's vaults mapping for its owner.
- Ruled out: a direct way to list from the vault: Seaport's validate needs the offerer itself as caller, and the vault has no function that calls it; accepting a bid and withdrawing are other acts that stay open, so this is not a lost shortcut beside a direct call for the same act.
- Ruled out: a closed path: the listing check needs an item deposited within softWithdrawTimeLimit (30 days at the block); any new deposit reopens it, and Forward's owner can change the limit.
- Ruled out: Forward's own bid check (_fillBid recovers the maker with ECDSA, Forward.sol lines 427-434) runs at the Forward contract 0x856523801f13fb8ca62e597ac8b738d40d0df38e, another address; it is not this vault's finding.

### Questions

- Which NFTs did this vault receive, and does it hold any at block 26,438,999 (ERC-721 and ERC-1155 transfer logs to the vault)? The card does not say it holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
