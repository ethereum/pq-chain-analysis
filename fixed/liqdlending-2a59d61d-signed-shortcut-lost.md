---
id: liqdlending-2a59d61d-signed-shortcut-lost
format: 2
title: LiqdLending signed loans need a wallet that vouches once an account takes code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the signed path stops, the direct one and the escrow
  exits remain.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  name: LiqdLending
  code: verified
  code_url: https://etherscan.io/address/0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3381e86306145b062ced14790b01ac5384d23d82'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell borrowers and lenders to route loan transactions through the signing wallet first; direct escrow exits
  never needed a signature.
evidence_level: source
checks:
- id: branch
  source: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  file: contracts/LiqdLending.sol
  lines:
  - 71
  - 81
  has: recoverSigner(messageHash, _sig) == _payload.lender
  says: createLoan checks the lender's signature when the borrower sends, the borrower's signature otherwise, against
    the payload only
  for:
  - action
  - evidence-1
  - what
- id: moves
  source: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  file: contracts/LiqdLending.sol
  lines:
  - 107
  - 131
  has: safeTransferFrom(
  says: a passing check escrows the borrower's NFT and pulls the loan currency from the named lender with its prior
    approval
  for:
  - what
  - whose
- id: ethmove
  source: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  file: contracts/LiqdLending.sol
  lines:
  - 132
  - 145
  has: msg.value >= _payload.loanAmount
  says: for the ETH sentinel the sender supplies the ETH and it is forwarded to the borrower minus the fee
  for:
  - what
- id: rec
  source: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  file: contracts/LendingCore.sol
  line: 162
  has: return ecrecover(_message, v, r, s);
  says: the check is a plain ecrecover call that forwards all its gas; no gas amount is pinned
  for:
  - notes
- id: repay
  source: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  file: contracts/LiqdLending.sol
  lines:
  - 164
  - 174
  has: require(loan.borrower == msg.sender
  says: repayLoan is a direct call from the borrower with no signature on the path
  for:
  - action
  - evidence-2
  - justification
- id: liquidate
  source: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  file: contracts/LiqdLending.sol
  lines:
  - 222
  - 244
  has: require(block.timestamp >= loan.endTime
  says: liquidateLoan needs no signature after the loan's end time and names no required caller
  for:
  - action
  - evidence-2
  - justification
- id: setonlyexit
  source: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  file: contracts/LiqdLending.sol
  lines:
  - 246
  - 250
  has: function setOnlyExitLoan(bool _value) external onlyOwner
  says: only the owner can switch the flag back
  for:
  - what
- id: onlyexit
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: onlyExitLoan()(bool)
  is: true
  says: new loans are switched off at the block
  for:
  - what
- id: owner
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: owner()(address)
  is: '0x3381e86306145b062ced14790b01ac5384d23d82'
  says: the owner at the block
  for:
  - what
- id: ownercode
  code: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: empty
  says: the owner account has no code today
  for:
  - what
- id: ownernonce
  nonce: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: 491
  says: the owner has sent transactions, so its key is presumed live
  for:
  - what
- id: cur-weth
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: availableCurrencies(address)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: true
  says: a loan currency the owner enabled stays enabled at the block, so a restart of createLoan has something to
    lend
  for:
  - what
- id: cur-eth
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: availableCurrencies(address)(bool)
  args:
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: true
  says: the ETH sentinel is an enabled loan currency at the block
  for:
  - notes
- id: cur-usdc
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: availableCurrencies(address)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: true
  says: USDC is an enabled loan currency at the block
  for:
  - notes
- id: cur-dai
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: availableCurrencies(address)(bool)
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  is: true
  says: DAI is an enabled loan currency at the block
  for:
  - notes
- id: cur-usdt
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: availableCurrencies(address)(bool)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: true
  says: USDT is an enabled loan currency at the block
  for:
  - notes
- id: id
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: id()(uint256)
  is: 52
  says: 52 loans have been created at the block
  for:
  - notes
- id: iddormant
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  fn: id()(uint256)
  is: 52
  at: 16366395
  says: id is the same as at block 16,366,395, so no loan has been created since
  for:
  - notes
- id: escrow
  call: '0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7'
  data: '0xe1ec3c680000000000000000000000000000000000000000000000000000000000000024'
  is: '0x000000000000000000000000f047398c43700d0a240c5c94556c4d20ed57f3f200000000000000000000000038f887a0fe01b9e4960d5c727519408fa7f32f70000000000000000000000000ffcab451bca64e8c692010066607a60b2dec1d35000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000063a7e50b0000000000000000000000000000000000000000000000000000000063a9368b00000000000000000000000000000000000000000000000002c6cb9a3dfca24400000000000000000000000000000000000000000000000002c6cb9a3dfca2440000000000000000000000000000000000000000000000000000000000000000'
  says: loans(36) still returns status CREATED (0) for a loan that expired in December 2022, so its collateral NFT
    is still in escrow
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a59d61d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is wrong - the transaction that uses the signature can be arranged so the signer''s
    wallet vouches first: the borrower-signature branch admits a helper sender that calls the borrower''s wallet
    before createLoan, and the lender-signature branch is reached from the borrower''s own account doing the same;
    per the 2026-12-20 ruling on sorting batch D (#3673) that counts as covered, and PQ-19''s text names only a
    locking 2,300-gas transfer as not covered, so the card belongs in fixed/.; (the card was edited after this answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A LiqdLending p2p lending contract, verified source at the block and dormant (no loan created since
    block 16366395; onlyExitLoan is true and the live owner can flip it back): createLoan lends against the borrower''s
    escrowed NFT on the other side''s signature. The census read the row as own-signature-only-exit; the author
    moved it to signed-shortcut-lost (PQ-19) since the act stays open by the other party''s submission and the escrow
    exits (repay, liquidate) are signature-free. The refuter''s objections corrected the author''s covered reading
    in the card''s own terms: the vouch is written by the signing wallet''s code, which a helper sender can call
    before createLoan, so per the 2026-12-20 ruling on the sorting batch the transaction that uses the signature
    can be arranged with the vouch first; the ETH payouts are full-gas calls, so the card carries no unfixed reason
    and waits for the lead''s sweep to move it to fixed/. The action now says to route transactions through the
    signing wallet first (an account with real code does not originate its own). 18 of the 52 recorded loans still
    hold collateral NFTs in escrow; exits stay open.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signature branch, the signature-free escrow exits and the dormant-restartable state settle the card; the helper-sender vouch route settles the covered reading."
  claims: "282b567b3e22154915ea507bff77b804e4072c5980521e3d98b9bcdafce065fe"
related: []
---

## What happens

createLoan lends against the borrower's NFT on the other side's signature. Real code at a signer stops its recovery; a helper sender calls the signing wallet first, whose vouch keeps it. Only the owner can restart new loans. onlyExitLoan is true; the owner can restart new loans.

## Evidence

- [createLoan](https://etherscan.io/address/0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7#code) checks the lender's signature when the borrower sends, the borrower's otherwise.
- [Repay and liquidation](https://etherscan.io/address/0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7#code) return the escrowed NFT without any signature.
- [ecrecover](https://etherscan.io/address/0x2a59d61d2e8d58ce5ad76b2a2539c38efe737cb7#code) still recovers an account that holds an EIP-7702 delegation, so delegated accounts keep the signed path.

## Reviewer notes

### Mechanism

createLoan (LiqdLending.sol 45-159) hashes the terms; recoverSigner (LendingCore.sol 139-163) splits the 65-byte signature and calls ecrecover with all its gas. When the borrower sends, the recovered address must equal the payload's lender (73-75); otherwise the payload's borrower (77-80); the checked account is not the sender. On a match the loan is stored, the NFT is escrowed (107-114) and the currency moves on the lender's prior approval (120-131) or as msg.value for ETH (132-145). It is the contract's only ecrecover use; no ERC-1271 path exists. Exits need no signature: repayLoan (164-218) is the borrower's call before the loan ends, liquidateLoan (222-244) one after it. setOnlyExitLoan (248-250) is owner-only and true at the block; the owner is the EOA 0x3381…3d82, and five currencies stay enabled, so a flip revives createLoan. 52 loans exist, none since block 16,366,395; 18 are...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: createLoan's ecrecover is the contract's only signature check; isValidSignature appears nowhere in the source.
- Ruled out: A fixed gas amount or a tight sender limit: recoverSigner calls ecrecover directly and forwards all its gas, and the dossier lists no replay for this family, so nothing here fails on the recovery price alone.
- Ruled out: Collateral locked by the change: repay and liquidation move the escrowed NFT with no signature, so the impact is liveness, not funds-locked.
- Ruled out: The row's own-signature-only-exit reading: no party's funds or rights move only on that party's own signature, because the same loan can be created by that party sending the transaction itself with the other side signing.
- Ruled out: Covered by the amended text: the account checked is not the sender in a two-party loan and createLoan calls nothing on it, so its vouch cannot be set first (no-vouch).
- Ruled out: Copies: the dossier lists none; this deployment stands alone, and the card describes only this address's state.
- Ruled out: Every loan created is an ERC-721 loan (token type 0), so the CryptoPunks branch never ran here.
- Ruled out: The amended text covers the card per the 2026-12-20 ruling on the sorting batch: the transaction that uses the signature can be arranged so the signing wallet vouches first, and the ETH payouts are full-gas calls, so the card carries no unfixed reason.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
