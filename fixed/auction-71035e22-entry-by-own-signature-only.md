---
id: auction-71035e22-entry-by-own-signature-only
format: 2
title: Bidders whose accounts take real code can no longer win this NFT auction
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a bidder with real code; the operator sends and its side is paid the bid, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71035e22d59263a4e5351bb759f71eef93349889'
  name: Auction
  code: verified
  code_url: https://etherscan.io/address/0x71035e22d59263a4e5351bb759f71eef93349889#code
  copies: 1
  upgradeable: 'no'
  admin: '0x50121c5b34d7ce5c337d2d0e386689a2e6d96501'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before reopening the sale, tell bidders that accounts with real code cannot win here; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: onlyop
  source: '0x71035e22d59263a4e5351bb759f71eef93349889'
  file: contracts/Auction.sol
  line: 68
  has: ) external onlyOperator returns (uint256) {
  says: selectWinners can be sent only by the operator
  for:
  - action
  - evidence-1
  - what
- id: ecdsa
  source: '0x71035e22d59263a4e5351bb759f71eef93349889'
  file: contracts/ERC712Domain.sol
  line: 33
  has: return ecrecover(erc712Hash(msgHash), v, r, s) == signer;
  says: a bid counts only when ECDSA recovers the bidder's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-call
  source: '0x71035e22d59263a4e5351bb759f71eef93349889'
  file: contracts/Auction.sol
  lines:
  - 83
  - 84
  has: bidders[i], hashBid(bids[i], formattedAmountHashes[i]), sigsV[i], sigsR[i], sigsS[i]
  says: selectWinners checks each bid's signature against the bidder named in the call
  for:
  - evidence-1
  - what
- id: used
  source: '0x71035e22d59263a4e5351bb759f71eef93349889'
  file: contracts/Auction.sol
  lines:
  - 80
  - 81
  has: used[bidders[i]] = bids[i];
  says: each bidder is marked as having bid before its signature is checked
  for:
  - evidence-1
  - what
- id: pay
  source: '0x71035e22d59263a4e5351bb759f71eef93349889'
  file: contracts/Auction.sol
  lines:
  - 95
  - 96
  has: weth.safeTransferFrom(bidders[i], beneficiary, bids[i]);
  says: a winning bid pulls WETH from the bidder's own wallet and mints an NFT
  for:
  - evidence-2
  - justification
- id: setnft
  source: '0x71035e22d59263a4e5351bb759f71eef93349889'
  file: contracts/Auction.sol
  line: 56
  has: function setNFT(IERC721 nft_) external onlyOwner {
  says: the owner can point the auction at another NFT
  for:
  - what
- id: minter-role
  call: '0xa80617371a5f511bf4c1ddf822e6040acaa63e71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x71035e22d59263a4e5351bb759f71eef93349889'
  is: false
  says: the NFT does not give this auction MINTER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-reverts
  call: '0xa80617371a5f511bf4c1ddf822e6040acaa63e71'
  fn: mint(address,uint256)()
  args:
  - '0x2df68a84080ccb98933dc2f38bb7de26ef4c6843'
  - '1000000'
  from: '0x71035e22d59263a4e5351bb759f71eef93349889'
  reverts_with: Doesn't have minter role!
  says: a mint sent by this auction reverts, so no bid can be completed at the block
  for:
  - evidence-2
  - what
- id: nft-admin
  call: '0xa80617371a5f511bf4c1ddf822e6040acaa63e71'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x38488dca8dccfeebfd3cc298436134e3b3af6b8b'
  says: an account holds the NFT's admin role, which administers MINTER_ROLE and can grant it again
  for:
  - what
- id: "pays"
  source: "0x71035e22d59263a4e5351bb759f71eef93349889"
  file: "contracts/Auction.sol"
  line: 95
  has: "weth.safeTransferFrom(bidders[i], beneficiary, bids[i]);"
  says: "each passing bid is paid to the auction's beneficiary"
  for:
  - what
  - justification
- id: "rate"
  call: "0x71035e22d59263a4e5351bb759f71eef93349889"
  fn: "beneficiary()(address)"
  is: "0x50121c5b34d7ce5c337d2d0e386689a2e6d96501"
  says: "the beneficiary is set at the block"
  for:
  - what
  - justification
- id: "amended-text"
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
- who: r-71035e22, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: ''third-party'' does not hold: the one who loses is the bidder (the signer, whose wallet
    can vouch) and the beneficiary, whose operator sends; the card''s own action is the vouch, so it belongs in
    fixed/ with no unfixed.; pattern: PQ-21 is Fixed by vouch and the card''s own sentences show the vouch can be
    arranged (operator via EIP-7702 or a contract operator set by the owner Safe), so a card with unfixed is wrong.;
    title: ''can no longer win'' should be conditional: they cannot win unless th (the card was edited after this
    answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Auction: only the operator submits signed bids (line 23), each recovered by ECDSA to the bidder named;
    no ERC-1271. Dormant at the block (the NFT gives it no minter role), reopenable by the NFT''s admin or the owner.
    PQ-21, INFORMATIONAL, liveness. The refuter objected to the author''s unfixed third-party and the reader removed
    it; the card check''s objections (notes facts with no check) were corrected. Re-settled by the lead''s ruling
    of 2026-12-21 (#4194): a signer that cannot send the checking call itself is not covered, so the card says unfixed:
    no-vouch with a check of who sends. The bidder is not third-party: it is the signer, and it cannot send selectWinners.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch holds: selectWinners is onlyOperator (Auction.sol 68) and checks bids with ecrecover (ERC712Domain.sol 33); dormant stated and backed by minter-role false and the mint reverting"
  claims: "8cedcabe863192b21c7ce21ce44b6fd5d10d1cecff0cc7c31e64aeb2a7d5f5cf"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator sends the call and its side is paid the bid, so it calls the bidder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The operator sends the call and its side is paid the bid, so by the sender ruling it can call the bidder's wallet first: covered."
  claims: "6ab402415037776e03db4a067d0342901c008d51b9f45546f157be409c44aa34"
related: []
---

## What happens

Only the operator submits signed bids; ECDSA must recover each to the bidder named, and a passing bid pays WETH to the auction's beneficiary. That side loses the sale if a signature fails, so the operator can call the bidder's wallet first. The NFT does not let it mint today.

## Evidence

- [selectWinners](https://etherscan.io/address/0x71035e22d59263a4e5351bb759f71eef93349889#code) is operator-only, marks each bidder used, then recovers its signed bid with ECDSA.
- [The NFT](https://etherscan.io/address/0xa80617371a5f511bf4c1ddf822e6040acaa63e71) does not give this auction its minter role, so a winning bid reverts at the mint.

## Reviewer notes

### Mechanism

selectWinners (Auction.sol 60-101) is onlyOperator (line 23). For each bidder it requires used[bidder] == 0 and sets used[bidder] = bid (lines 80-81) before checking the signature. erc712Verify (ERC712Domain.sol line 33) compares ecrecover of the EIP-712 bid hash with bidders[i]; on a mismatch the loop continues (no revert), so the bidder stays marked used and can never be selected again in this auction. A passing bid with enough WETH allowance and balance pulls the bid from the bidder's wallet to the beneficiary and mints an NFT (lines 95-96). Under EIP-8151 a bidder whose account has real code recovers nothing. The operator sends the call and its side is paid the bid, so it loses by a failure and can call the bidder's wallet first, whose code vouches. State at block 26438999: the NFT does not grant this auction MINTER_ROLE, so mint reverts with "Doesn't have minter role!" and any selectWinners with a passing bid reverts: the sale is dormant. The NFT's DEFAULT_ADMIN_ROLE (admin of MINTER_ROLE) can grant the role again, and the auction's owner can point it at another NFT with setNFT (line 56).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for bidders with code: erc712Verify compares only the ecrecover result (ERC712Domain.sol line 33).
- Ruled out: a direct way for a bidder to enter: the only function that records bids or mints is selectWinners, which is onlyOperator (lines 23, 68).
- Ruled out: a signature checked again after the operator relied on it: a bidder can already withdraw its WETH or its allowance without migrating, and the loop then skips it (lines 90-94), so migrating adds nothing.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: an unused implementation: the scaffold read no proxy slots, so the auction runs at this address with its own state.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
