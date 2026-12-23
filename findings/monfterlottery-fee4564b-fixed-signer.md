---
id: monfterlottery-fee4564b-fixed-signer
format: 2
title: MonfterLottery claims stop if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key, and claimants
  cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  name: MonfterLottery
  code: verified
  code_url: https://etherscan.io/address/0xfee4564b7e968e812d4ed57f6a6a985667bd86de#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new lottery whose signer can be replaced or checked through ERC-1271 before the signer's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  lines:
  - 54
  - 57
  has: ecrecover(digest, v, r, s) == signer,
  says: claim requires that the signature recovers to the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immut
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  lines:
  - 21
  - 22
  has: address public immutable signer = address(0xBf1B0912F22bc74C23Da8bC3A297C7251536c1D5);
  says: the signer is an immutable fixed in the code; no function can change it
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: claimfn
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  lines:
  - 36
  - 42
  has: function claim (
  says: claim is public and takes the caller's signature
  for:
  - what
- id: nft
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  line: 45
  has: 'require(monfterNFT.ownerOf(monfters[i]) == msg.sender, "MonfterLottery: not owner");'
  says: only the owner of each listed Monfter NFT can claim it
  for:
  - evidence-1
  - what
- id: amount
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  line: 48
  has: 'require(amount == MON_PER_MONFTER.mul(monfters.length), "MonfterLottery: invalid amount");'
  says: the claim amount must be the per-NFT amount times the number of NFTs
  for:
  - evidence-1
- id: caller
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  lines:
  - 50
  - 53
  has: keccak256(abi.encode(CLAIM_HASH_TYPE, msg.sender, amount))
  says: the signed message names the caller and amount, so the claimant submits the signature
  for:
  - justification
  - what
- id: pay
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  line: 59
  has: monToken.safeTransfer(msg.sender, amount);
  says: a valid claim transfers the amount of MON to the caller
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  file: contracts/MonfterLottery.sol
  lines:
  - 63
  - 70
  has: function withdraw(address recipient) public onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can send the contract's MON to any recipient; it cannot change the signer
  for:
  - what
- id: signer
  call: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  fn: signer()(address)
  is: '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  says: the deployed contract checks this signer
  for:
  - evidence-1
- id: embedded
  bytecode: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  has: bf1b0912f22bc74c23da8bc3a297c7251536c1d5
  says: the signer address is part of the runtime code
  for:
  - evidence-1
- id: signercode
  code: '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - evidence-2
- id: token
  call: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  fn: monToken()(address)
  is: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  says: the token claims pay out
  for:
  - evidence-1
  - evidence-3
  - what
- id: symbol
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  fn: symbol()(string)
  is: MON
  says: the token's symbol is MON
  for:
  - evidence-1
  - evidence-3
  - what
- id: per
  call: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  fn: MON_PER_MONFTER()(uint256)
  is: 20000000000000000000000
  says: each Monfter NFT pays 20,000 MON
  for:
  - evidence-1
- id: nftaddr
  call: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  fn: monfterNFT()(address)
  is: '0x5ad0f6563f83b68b69ed3db5dc69e0748a8a2e5c'
  says: the NFT contract whose tokens the claim checks
  for:
  - notes
- id: decimals
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  fn: decimals()(uint8)
  is: 18
  says: MON has 18 decimals, so 20000e18 is 20,000 MON
  for:
  - evidence-1
- id: bal
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  is: 0
  says: the contract holds no MON at the block
  for:
  - evidence-3
  - what
- id: dry
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  from: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: a payout of any positive amount from the contract reverts at the block
  for:
  - what
- id: no1271
  bytecode: '0xfee4564b7e968e812d4ed57f6a6a985667bd86de'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fee4564b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept (candidate): MonfterLottery 0xfee4564b (verified, not a proxy): claim (MonfterLottery.sol 36-61)
    recovers the signer with ecrecover and requires the immutable 0xBf1B...c1d5, with no ERC-1271 path, no setter
    and no upgrade; withdraw is admin-only and moves MON only. PQ-17 fixed-signer, INFORMATIONAL, impact liveness,
    unfixed: third-party: claimants submit the signer''s vouchers and cannot make it vouch, and the signer loses
    no funds. The contract holds 0 MON at the block; a positive payout reverts until funded. Open questions: who
    holds DEFAULT_ADMIN_ROLE (needs RoleGranted logs) and which team runs the contract and holds the signer key.
    Refuter agreed with no objection; reader reworded one reviewer-note phrase (empty key) before the refuter answered.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer recovered by ecrecover with no ERC-1271 path or setter; contract holds 0 MON; no other card."
  claims: "dc906671d2cd61e834cf2d1537f647bdca92bd594bc1b20b60f3a8a074bcd4df"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer recovered by ecrecover with no ERC-1271 path or setter; contract holds 0 MON; no other card."
  claims: "dc906671d2cd61e834cf2d1537f647bdca92bd594bc1b20b60f3a8a074bcd4df"
related: []
---

## What happens

MonfterLottery pays MON to a Monfter NFT owner who sends a claim signed by a key fixed in its code. No function replaces that key; the contract holds no MON. If the key's account takes real code, claims fail; claimants cannot make it vouch and warming it does not help. An EIP-7702 delegation works.

## Evidence

- [claim](https://etherscan.io/address/0xfee4564b7e968e812d4ed57f6a6a985667bd86de#code) requires the signature to recover to the immutable signer and pays 20,000 MON per Monfter NFT to its owner.
- The [signer key](https://etherscan.io/address/0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5) has no code and has sent no transaction at the block; no function changes it.
- The [MON token](https://etherscan.io/token/0xcacc19c5ca77e06d6578decac80408cc036e0499) balance of the contract is zero at block 26,438,999.

## Reviewer notes

### Mechanism

claim(monfters, amount, v, r, s) is public (MonfterLottery.sol, lines 36-61). It checks each listed Monfter NFT is unclaimed and owned by msg.sender (lines 43-47), requires amount == MON_PER_MONFTER * monfters.length with MON_PER_MONFTER = 20,000e18 (lines 27, 48), and builds an EIP-712 digest of (CLAIM_HASH_TYPE, msg.sender, amount) (lines 50-53). It requires ecrecover(digest, v, r, s) == signer (lines 54-57), the immutable 0xBf1B0912F22bc74C23Da8bC3A297C7251536c1D5 set in the code (lines 21-22), then transfers amount of monToken (0xcaCc19C5Ca77E06D6578dEcaC80408Cc036e0499, symbol MON) to msg.sender (line 59). Not a proxy; no setter for the signer and no ERC-1271 path. withdraw (lines 63-70) lets the DEFAULT_ADMIN_ROLE holder send the whole MON balance to any recipient. The claimant sends the transaction with the signer's signature, so under the amended EIP-8151 only the signer's own account could vouch in the claimant's transaction; the claimant cannot make it do so, and warming the signer does not change the empty result (a failed recovery, not gas). At the block the signer has no code and nonce 0, and the contract holds 0 MON.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: claim compares the raw ecrecover result with the signer; the runtime code has no ERC-1271 selector.
- Ruled out: A key that is empty or already a contract: signer() returns 0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5, which has empty code and nonce 0 at the block (presumed live).
- Ruled out: A setter or upgrade replacing the signer: signer is immutable in the verified source, the contract is not a proxy, and withdraw only moves MON.
- Ruled out: A direct path for the claimant: claim always needs the signature; withdraw is admin-only and pays a recipient the admin chooses.
- Ruled out: A fixed or tight gas amount: claim calls Solidity's ecrecover with no gas cap, so nothing fails with nobody migrating.
- Ruled out: A signature another party relied on (rechecked later): the claimant redeems the signer's voucher in the call that pays it; the 2026-12-19 ruling puts a claim voucher users submit from a fixed key in this notice with unfixed third-party.
- Ruled out: A closed path: the contract holds 0 MON at the block, but any MON transfer to it reopens claims and no flag or window guards claim.
- Ruled out: Who holds DEFAULT_ADMIN_ROLE and the signer key, and which team runs the contract, is not read: role holders and funding appear only in event logs, so those are questions.

### Questions

- Who holds DEFAULT_ADMIN_ROLE at block 26,438,999 (RoleGranted logs from the contract's creation), and can that holder still call withdraw to move MON to a new lottery?
- Which team runs this contract and holds the signer key? The verified source names neither.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
