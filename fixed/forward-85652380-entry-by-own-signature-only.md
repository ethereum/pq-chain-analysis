---
id: forward-85652380-entry-by-own-signature-only
format: 2
title: Bid makers whose accounts take real code can no longer have new bids filled here
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for bidders with real code; the seller sends and loses the sale, so it calls the bidder''s wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  name: Forward
  code: verified
  code_url: https://etherscan.io/address/0x856523801f13fb8ca62e597ac8b738d40d0df38e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3d63166f0ca56c3c1a3508fce03ff0cf3fb691e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Tell bid makers that once their account has real code, their bids fill here only after their wallet vouches.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: src/Forward.sol
  lines:
  - 429
  - 434
  has: ECDSA.recover(eip712Hash, details.signature) != maker
  says: a bid not yet validated is filled only if ECDSA recovers its maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker-arg
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: src/Forward.sol
  line: 408
  has: address maker = order.maker;
  says: the maker is the user named in the order passed in the call
  for:
  - what
- id: fillbid
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: src/Forward.sol
  line: 312
  has: function fillBid(FillDetails calldata details) external nonReentrant {
  says: fillBid has no caller gate
  for:
  - evidence-2
  - what
- id: taker-paid
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: src/Forward.sol
  line: 446
  has: WETH.transferFrom(maker, msg.sender, unitPrice * fillAmount);
  says: the caller is paid WETH from the maker's own wallet, so the caller is the seller
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nft-from-sender
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: src/Forward.sol
  lines:
  - 454
  - 458
  has: msg.sender,
  says: the token is pulled from the caller into the maker's vault
  for:
  - evidence-2
  - justification
  - what
- id: validated-only-on-fill
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: src/Forward.sol
  line: 475
  has: orderStatus.validated = true;
  says: an order becomes validated only after a fill that passed the check
  for:
  - action
  - what
- id: cancel
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: src/Forward.sol
  line: 350
  has: if (order.maker != msg.sender) {
  says: a maker cancels its bids by a direct call, with no signature
  for:
  - what
- id: no-1271
  selector: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector does not appear in the code
  for:
  - evidence-1
- id: oz-ecrecover
  source: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with all gas
  for:
  - notes
- id: impl-uninit
  call: '0xf811d9374b50afc1348ccad3885159215ff73196'
  fn: forward()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the Vault implementation itself was never initialized
  for:
  - notes
- id: nonce
  nonce: '0x856523801f13fb8ca62e597ac8b738d40d0df38e'
  is: 5
  says: 'Forward created four contracts: the Vault implementation and three vault clones'
  for:
  - notes
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85652380-3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed/justification/what-2: no-vouch is wrong; fillBid is public and ungated, so the maker''s
    wallet can vouch earlier in the seller''s transaction, and the loser is the maker itself; pattern: a PQ-21 order
    notice with impact liveness and no 2,300-gas lock is covered by vouch; the card belongs in fixed/, not findings/;
    title/what-3/action: ''can no longer have new bids filled'' holds only for the pinned text; under the amended
    text a vouched bid is filled'
- who: reader-195, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Forward''s fillBid, open to any caller, fills a WETH bid only if OpenZeppelin ECDSA.recover returns
    the maker named in the order (lines 429-434), with no ERC-1271 path and no way to validate a bid without a signature;
    the caller is paid the maker''s WETH and sends the NFT, so the seller sends every fill. Root issue entry-by-own-signature-only
    (PQ-21), not the row''s old fixed-signer: the key compared is the maker in the call; the Vault fixed-owner check
    runs in the vault clones, not here. INFORMATIONAL, impact liveness (the WETH stays in the maker''s wallet).
    The refuter''s objection that the maker''s wallet could vouch earlier in the seller''s transaction, making it
    covered, is settled by the 15:00 interim ruling on #209 of 2026-12-21: when the signer loses and another party
    sends the checking call, the card stays in findings/ with unfixed no-vouch, with a check naming who sends (taker-paid,
    nft-from-sender). No text changed. Candidate on its question about the three vault clones.'
- who: "reader-195"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: ECDSA recover of the order's maker, no ERC-1271, open fillBid paying the caller from the maker, validated only after a fill."
  claims: "ac7032020fc4fafc92c682080b94b31d908c2d8e39d68e7456c6213ca1c02a64"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller sends each fill and loses the sale when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. fillBid is open to any seller, who is paid the WETH and loses the sale if the maker's signature fails, so it can call the maker's wallet first: covered."
  claims: "d57f3b2cc863fd576da0a3c5f289e4a192f4f459067fbe9038608641a09f3c9e"
related: []
---

## What happens

Forward fills a WETH bid only if ECDSA recovers its maker; the WETH leaves the maker's own wallet. The seller sends each fill and loses the sale if that check fails, so it can call the maker's wallet first, which vouches. A maker can cancel without a signature.

## Evidence

- [_fillBid](https://etherscan.io/address/0x856523801f13fb8ca62e597ac8b738d40d0df38e#code) accepts a new bid only if ECDSA.recover returns its maker; the code has no ERC-1271 path.
- [fillBid](https://etherscan.io/address/0x856523801f13fb8ca62e597ac8b738d40d0df38e#code) pays the caller WETH from the maker and pulls the NFT from the caller into the maker's vault.

## Reviewer notes

### Mechanism

fillBid (Forward.sol 312-319) and fillBidWithCriteria (321-342) have no caller gate and call _fillBid (404-488). _fillBid takes the maker from the order in the call (408), requires that the maker has a vault (413-416) and an unexpired order, and, unless the order was already validated by an earlier fill, requires OpenZeppelin ECDSA.recover(eip712Hash, signature) == maker (429-434). It then pulls unitPrice * fillAmount WETH from the maker to msg.sender (446) and the ERC-721 or ERC-1155 token from msg.sender into the maker's vault (454-471), and only then marks the order validated (475). There is no ERC-1271 branch and no function that validates a bid without a signature. cancel (344-364) and incrementCounter (366-376) need only msg.sender, no signature. Under EIP-8151 a maker whose account has real code recovers nothing, so a bid it signs cannot be filled the first time; a partly filled ERC-1155 bid keeps filling, since the check is skipped once validated. The caller of fillBid is the seller, who loses the sale when the check fails, so it can call the maker's wallet first, whose code vouches. The maker's WETH stays in its own wallet, so nothing is locked. Its nonce of 5 shows the Vault implementation and three vault clones were created, so makers with vaults exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code: _fillBid has none (lines 429-434), and the runtime code has neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a direct way for a maker to place a bid: orderStatus.validated is set only inside _fillBid after a passing check (line 475); a maker filling its own bid would pay itself and send its own token into its vault, which is not a bid.
- Ruled out: the Vault's fixed-owner check (Vault.sol line 570): it runs in the vault clones, not at this address; the implementation 0xf811d9374b50afc1348ccad3885159215ff73196 was never initialized (forward() is zero). Each clone in use is its own row.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount (ECDSA.sol line 152), and the dossier lists no transactions or replays.
- Ruled out: funds held here: the bid's WETH moves straight from the maker to the seller (line 446); Forward never takes custody of it.

### Questions

- The three vault clones' addresses need Forward's VaultCreated(address,address) logs, which this review cannot read; each clone runs the Vault's owner check and needs its own row, and whether bids were filled recently needs OrderFilled logs.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the seller sends each fill and loses the sale when the maker's signature fails, so it calls the maker's wallet first.
