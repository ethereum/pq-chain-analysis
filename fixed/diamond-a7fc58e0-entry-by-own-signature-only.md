---
id: diamond-a7fc58e0-entry-by-own-signature-only
format: 2
title: Kairos Loan lenders whose accounts take real code cannot lend
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a lender with real code; the borrower sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  name: Diamond
  project: kairos-loan
  code: verified
  code_url: https://etherscan.io/address/0xa7fc58e0594c2e8eceffadce2b3d606baf782520#code
  copies: 1
  upgradeable: 'yes'
  admin: '0x09f8abc3a72cb20e537c53f84a3be89a39f417a7'
value:
  usd: 99
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell lenders to finish lending here before moving their accounts to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recovers
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowLogic/BorrowCheckers.sol
  line: 31
  has: signer = ECDSA.recover(offerDigest(arg.offer), arg.apiCoSignedPayload.lenderSignature);
  says: checkOfferArg recovers the lender from the offer signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: ECDSA.sol
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls ecrecover and treats an empty answer as invalid
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revert
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts with invalid signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: use-offer
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowLogic/BorrowHandlers.sol
  line: 42
  has: address signer = checkOfferArg(arg);
  says: useOffer takes the signer from checkOfferArg
  for:
  - notes
- id: lender-transfer
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowLogic/BorrowHandlers.sol
  line: 106
  has: collatState.assetLent.checkedTransferFrom(signer, collatState.from, lent - feeAmount);
  says: the loan is pulled from the recovered lender to the borrower
  for:
  - evidence-2
  - what
- id: mint
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowLogic/BorrowHandlers.sol
  line: 112
  has: 'safeMint(signer, Provision({amount: lent, share: collatState.matched, loanId: collatState.loanId}));'
  says: the recovered lender receives the supply position
  for:
  - evidence-2
  - what
- id: borrow
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowFacet.sol
  lines:
  - 44
  - 47
  has: uint256 loan = useCollateral(args[i].args, msg.sender, args[i].nft);
  says: borrow passes the caller as borrower with the offer arguments
  for:
  - what
- id: offer-digest
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/Signature.sol
  lines:
  - 27
  - 29
  has: return _hashTypedDataV4(typeHashOffer(offer));
  says: the lender signs an EIP-712 digest of the loan offer
  for:
  - what
- id: kairos
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/Signature.sol
  line: 22
  has: EIP712("Kairos Loan protocol", "1.0")
  says: the verified source names the Kairos Loan protocol
  for:
  - project
- id: author
  source: '0x533b662320a6039eb6d862505f261ab16f844646'
  file: src/SupplyPositionLogic/DiamondERC721.sol
  line: 17
  has: '@author Kairos protocol'
  says: the verified source names Kairos as its author
  for:
  - project
- id: no1271
  selector: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the borrow facet has no ERC-1271 signature check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  selector: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: facets
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: facets()((address,bytes4[])[])
  is:
  - - '0x47ae465f27c69659e7d5012c4e2a6732a8aa8370'
    - - '0x7a0ed627'
      - '0xadfca15e'
      - '0x52ef6b2c'
      - '0xcdffacc6'
      - '0x01ffc9a7'
  - - '0xc433107b136b6ea1abb1b99e0a0a39459687599c'
    - - '0xf2fde38b'
      - '0x8da5cb5b'
  - - '0xc5126eb24430d459cd810b882c3ad286d380b6bd'
    - - '0x1f931c1c'
  - - '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
    - - '0x150b7a02'
      - '0xfce4b30e'
      - '0x014a956f'
      - '0x7c9ef316'
      - '0x8c55c9d5'
  - - '0xf501c4cd51c2d2d0cb2c6173e4632f0e060420b8'
    - - '0xc87b56dd'
  - - '0xd4baf057cd6eec11052c80bda954e1c48b9cd456'
    - - '0x00d71cf8'
  - - '0x533b662320a6039eb6d862505f261ab16f844646'
    - - '0x70a08231'
      - '0x6352211e'
      - '0x06fdde03'
      - '0x95d89b41'
      - '0x095ea7b3'
      - '0x081812fc'
      - '0xa22cb465'
      - '0xe985e9c5'
      - '0x23b872dd'
      - '0x42842e0e'
      - '0xb88d4fde'
      - '0xf7a95a9e'
      - '0x18160ddd'
  - - '0x909dfed9bd57e1220961263a3132335b50be87d2'
    - - '0x14aab74f'
      - '0xa5ea11da'
      - '0x504006ca'
      - '0x8d116c7a'
  - - '0x39bf51d4e4bc95ac2996c6a29dc09fb469fce90c'
    - - '0x0c72ad20'
  - - '0xfadfa7e1cbd5550cce8e87b9e9d2f15ad04ab06e'
    - - '0x5fcf1ad1'
      - '0x26a49e37'
  - - '0x621c6f9a7c045d44599ef960012d3854f561438e'
    - - '0x6ba4c138'
      - '0x3d6fd5be'
  - - '0x671fb8f6fb4f622f7f5235f817841268b299d394'
    - - '0xa497e674'
      - '0xe7af8fed'
      - '0x92eab80e'
      - '0x1a34c700'
      - '0x7660e109'
  - - '0xe217be631ef264bfc7274ef1ba1eb6b03039a84e'
    - - '0xf3f327f5'
  - - '0xaca3bd67eb00cf5a8941b29e767267b7cad1c218'
    - - '0xc20652fe'
  - - '0x8213499cd95f760e6fffa1412d5cc7e2dff4b070'
    - - '0x96890cde'
  - - '0x6682acdac3bc921967fdbf5f0cb97d0b2bc0e7ee'
    - - '0x3b2cae03'
  says: the diamond's complete facet and selector table at the block
  for:
  - justification
  - upgradeable
  - what
- id: borrow-facet
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x7c9ef316'
  is: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  says: the diamond routes borrow to the borrow facet
  for:
  - what
- id: owner
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: owner()(address)
  is: '0x09f8abc3a72cb20e537c53f84a3be89a39f417a7'
  says: the diamond's owner at the block
  for:
  - upgradeable
- id: ownercode
  code: '0x09f8abc3a72cb20e537c53f84a3be89a39f417a7'
  is: contract
  says: the owner is a contract
  for:
  - upgradeable
- id: diamondcut
  source: '0xc5126eb24430d459cd810b882c3ad286d380b6bd'
  file: DiamondCutFacet.sol
  line: 27
  has: LibDiamond.enforceIsContractOwner();
  says: diamondCut is restricted to the diamond's owner
  for:
  - upgradeable
- id: nb-loans
  storage: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  slot: '0x84e508d57dadc535817af594804944c3bc341cdb6befa5a0747e20285912a7eb'
  is: 28
  says: 28 loans have been issued
  for:
  - notes
- id: total-supply
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: totalSupply()(uint256)
  is: 28
  says: 28 supply positions have been minted
  for:
  - notes
- id: params
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: getParameters()(uint256,uint256,uint256,uint256)
  is:
  - 3000000000000000000000000000
  - 259200
  - 28
  - 46
  says: the protocol has 46 tranches and 28 loans at the block
  for:
  - notes
- id: weth-params
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: getMinOfferCostAndBorrowableAmount(address)(uint256,uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is:
  - 5000000000000000
  - 5000000000000000
  says: WETH offers are enabled with a 0.005 WETH minimum at the block
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  is: 55000000000000000
  says: the diamond holds 0.055 WETH at the block
  for:
  - whose
- id: pos1
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x59283132cf299596b4c8084a38c4cf72f5f73d55'
  says: supply position 1 belongs to this lender
  for:
  - whose
- id: position1
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: position(uint256)((uint256,uint256,uint256))
  args:
  - 1
  is:
  - 50000000000000000
  - 1000000000000000000000000000
  - 1
  says: position 1 is a 0.05 WETH provision for loan 1
  for:
  - whose
- id: loan1
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  data: '0x504006ca0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000b1a2bc2ec500000000000000000000000000000000000000000000033b2e3c9fd0803ce8000000000000000000000000000000000000000000000000000000000000006458d0e300000000000000000000000000000000000000000000000000000000646c9763000000000000000000000000000000000000000000000000000000000003f480000000000000000000000000000000000000000009b18ab5df7180b6b8000000000000000000000000000000000000000000000000000000b006531f1586e6690000000000000000000000000e6075caf5b76570f24399809840ab6c1b7af9290000000000000000000000006110d61dd1133b0f845f1025d6678cd22a11a2fe000000000000000000000000000000000000000000000000000000000000004e00000000000000000000000000000000000000000000000000c3663566a580000000000000000000000000000000000000000000000000000011c37937e0800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: loan 1 was repaid with 0.055 WETH, the amount the diamond holds
  for:
  - whose
- id: loan28
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  data: '0x504006ca000000000000000000000000000000000000000000000000000000000000001c'
  is: '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000009b6e64a8ec600000000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000000000000000000065b2e5130000000000000000000000000000000000000000000000000000000065da7213000000000000000000000000000000000000000000000000000000000003f480000000000000000000000000000000000000000009b18ab5df7180b6b800000000000000000000000000000000000000000000000000000004668ee0c6f02c29000000000000000000000000ca2688769d2174d5d9125f6e2dfdba1d9c9c1aaa0000000000000000000000005116edd4ac94d6aeb54b5a1533ca51a7e0c86807000000000000000000000000000000000000000000000000000000000000029900000000000000000000000000000000000000000000000009c8a9c3c6a680000000000000000000000000000000000000000000000000000011c37937e0800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: loan 28, the latest, started at timestamp 1706222867
  for:
  - notes
- id: claim-ok
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: claim(uint256[])(uint256)
  args:
  - - 1
  from: '0x59283132cf299596b4c8084a38c4cf72f5f73d55'
  is: 55000000000000000
  says: the owner of position 1 can claim 0.055 WETH from the diamond
  for:
  - whose
- id: claim-no
  call: '0xa7fc58e0594c2e8eceffadce2b3d606baf782520'
  fn: claim(uint256[])(uint256)
  args:
  - - 1
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xdce874e6'
  says: a claim from another sender reverts with ERC721CallerIsNotOwner
  for:
  - whose
- id: claim-owner
  source: '0x621c6f9a7c045d44599ef960012d3854f561438e'
  file: src/ClaimFacet.sol
  line: 34
  has: if (sp.owner[positionIds[i]] != msg.sender) {
  says: only the supply position's owner can claim it
  for:
  - whose
- id: claim-pay
  source: '0x621c6f9a7c045d44599ef960012d3854f561438e'
  file: src/ClaimFacet.sol
  line: 106
  has: loan.assetLent.checkedTransfer(msg.sender, sent);
  says: a claim pays the position's owner from the contract's balance
  for:
  - whose
- id: repay-in
  source: '0x39bf51d4e4bc95ac2996c6a29dc09fb469fce90c'
  file: src/RepayFacet.sol
  line: 57
  has: loan.assetLent.checkedTransferFrom(msg.sender, address(this), toRepay);
  says: repayments are paid into the diamond
  for:
  - whose
- id: kairos-addr
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/sol-scripts/beta-migrations/FeesUpdate7dec23.s.sol
  line: 19
  has: IKairos(0xa7fc58e0594C2e8ecEfFADCE2B3d606Baf782520); // mainnet
  says: the protocol's own migration script names this address as kairos on mainnet
  for:
  - project
- id: onerc721
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowFacet.sol
  line: 33
  has: 'useCollateral(args, from, NFToken({implem: IERC721(msg.sender), id: tokenId}));'
  says: onERC721Received enters the same offer path with the NFT's from
  for:
  - notes
- id: use-collateral
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowLogic/BorrowHandlers.sol
  line: 87
  has: (collatState, signer) = useOffer(args[0], collatState);
  says: useCollateral takes the signer from useOffer
  for:
  - notes
- id: borrow-sender
  source: '0xb4e3a1d9f83e052e4246f7c5b096114a4d8f6ab7'
  file: src/BorrowFacet.sol
  line: 46
  has: uint256 loan = useCollateral(args[i].args, msg.sender, args[i].nft);
  says: borrow takes msg.sender as the borrower, so the borrower sends the call and the lender named by the recovered
    signature is not the caller
  for:
  - justification
  - what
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
- who: r-a7fc58e0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is a Fixed by: vouch pattern and the card''s own sentences (what-1, what-2) show
    the borrower, not the lender, sends the borrow call that recovers the lender''s signature; the lender''s account
    code cannot have run first, so the card must carry unfixed: no-vouch and stay in findings/ (lead''s ruling 2026-12-21,
    task #4197), with a check naming who can send the call. (the card was edited after this answer)'
- who: reader-186, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kairos Loan diamond 0xa7fc58e0: borrow() and onERC721Received route through BorrowFacet 0xB4E3...ab7
    to checkOfferArg, which recovers the lender from the offer signature (BorrowCheckers.sol 31) with ECDSA only
    and no ERC-1271; useCollateral pulls the lender''s tokens (line 106) and mints it the supply position (line
    112). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a lender whose account takes
    real code cannot lend; the borrower sends the borrow call (BorrowFacet.sol 46) and the code never calls the
    lender''s account before the check, so the lender cannot vouch; unfixed: no-vouch. Correction: the author read
    the amended vouch as covering the lender (no unfixed); the refuter objected under PQ-21''s Fixed by line and
    the lead''s #4197 ruling, so the reader added unfixed: no-vouch and a borrow-sender check naming the borrower
    as caller, and rewrote justification, what-3 and ruled_out; submit --correct ACCEPTED. whose: users, backed
    by the 0.055 WETH claimable by position 1''s owner. Refuter r-a7fc58e0 disagreed only on pattern/unfixed; no
    other objection.'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the re-runs: BorrowFacet borrow takes msg.sender as borrower and checkOfferArg recovers the lender with ECDSA only (BorrowCheckers.sol 31), useCollateral pulls from the recovered signer and mints it the position (BorrowHandlers.sol 106, 112), no ERC-1271 selector is in the facet, the facet table has no direct lend path, and the lender is never called before the check so unfixed: no-vouch fits the lead's #4197 ruling."
  claims: "5de905b393aa026ae2bce870db36c3c9d30a05139e5419d42253254fbf89a7d1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower sends the call and loses the loan when the lender's signature fails, so it calls the lender's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The borrower sends the call and loses the loan if the lender's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "c17ccee72b4b3874b7d38748bbd9c42b0b20aeeb912fed8077936bd926d9b937"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recovers and lender-transfer show the borrower sends and pulls the lender's tokens, losing the loan when the offer signature fails: covered"
  claims: "c17ccee72b4b3874b7d38748bbd9c42b0b20aeeb912fed8077936bd926d9b937"
related: []
---

## What happens

Lenders sign loan offers off chain; a borrower uses one, which pulls the lender's tokens. No direct call lends. The borrower sends the call and loses the loan if that signature fails, so it can call the lender's wallet first, which vouches.

## Evidence

- [BorrowCheckers.sol](https://etherscan.io/address/0xB4E3A1d9F83e052e4246f7C5b096114A4d8F6ab7#code) recovers the lender from the offer signature, with no ERC-1271 check.
- [BorrowHandlers.sol](https://etherscan.io/address/0xB4E3A1d9F83e052e4246f7C5b096114A4d8F6ab7#code) pulls the loan from the recovered lender and mints the lender a supply position.
- [ECDSA.sol](https://etherscan.io/address/0xB4E3A1d9F83e052e4246f7C5b096114A4d8F6ab7#code) reverts when the recovery returns no address, so an offer from an account with real code fails.

## Reviewer notes

### Mechanism

The diamond at 0xa7fc58e0594c2e8eceffadce2b3d606baf782520 routes borrow (0x7c9ef316) and onERC721Received (0x150b7a02) to BorrowFacet 0xB4E3A1d9F83e052e4246f7C5b096114A4d8F6ab7. borrow (BorrowFacet.sol 41-51) transfers the caller's NFT and calls useCollateral with msg.sender as borrower; onERC721Received (23-36) uses the NFT's from. useCollateral (BorrowHandlers.sol 75-117) calls useOffer, which calls checkOfferArg (BorrowCheckers.sol 25-60); line 31 recovers the lender with ECDSA.recover(offerDigest(arg.offer), arg.apiCoSignedPayload.lenderSignature). The recovered address is compared with nothing: useCollateral pulls the lent tokens from it (line 106) and mints it the supply position (line 112). OpenZeppelin ECDSA 4.8 calls ecrecover (line 152), treats address(0) as InvalidSignature (lines 153-155) and reverts (line 27); with real code at the lender ecrecover returns nothing, so the borrow reverts. The facet has neither ERC-1271 selector and no facet function makes the caller a lender without an offer signature. The path is live: 28 loans, 46 tranches, WETH minimum 0.005 WETH. The borrower sends the call and loses the loan when the lender's signature fails, so it can call the lender's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for lenders with code: the borrow facet has neither isValidSignature selector, and checkOfferArg recovers with ECDSA only (line 31).
- Ruled out: a direct call that lends: the facet table has only borrow, onERC721Received, transfers, repay, buy, claim, admin setters and views; no facet creates offers.
- Ruled out: a closed path: WETH minimum 0.005 WETH, 46 tranches, owner-only diamondCut.
- Ruled out: the address is not in use: 28 loans issued, 28 positions minted, and it holds loan 1's 0.055 WETH.
- Ruled out: a signature another party relies on later: the borrower checks it in the same call.
- Ruled out: a gas amount fixed in code: ECDSA.recover calls ecrecover directly.
- Ruled out: the stored API co-signer in checkApiValidation (line 82) is a separate key the owner replaces with setApiAddress; not this card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
