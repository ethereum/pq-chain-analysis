---
id: pawnshop-b8434f35-entry-by-own-signature-only
format: 2
title: Lenders whose accounts take real code cannot have offers taken here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a lender with real code; the borrower sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8434f35f15808d45b8285cd4d59cd94894d385d'
  name: Pawnshop
  code: verified
  code_url: https://etherscan.io/address/0x979b306eda744a105e90e72837e0e650f7528034#code
  proxy_of: '0x979b306eda744a105e90e72837e0e650f7528034'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1bae8cd0fee20e9d13e5141df4d57c286edae270'
value:
  usd: 4
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell lenders to finish loan and flash offers here before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xb8434f35f15808d45b8285cd4d59cd94894d385d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000979b306eda744a105e90e72837e0e650f7528034'
  says: the proxy stores the Pawnshop implementation in the EIP-1967 slot
  for:
  - notes
- id: code
  code: '0x979b306eda744a105e90e72837e0e650f7528034'
  is: contract
  bytes: 22414
  says: the implementation behind the proxy is a verified contract
  for:
  - notes
- id: recover
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  lines:
  - 1863
  - 1864
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover and rejects an empty answer
  for:
  - action
  - evidence-1
  - what
- id: offer-verify
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  lines:
  - 1970
  - 1973
  has: return hash.recover(signature) == signerAddress;
  says: verifyOffer compares the recovered lender with lenderAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: flash-verify
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  lines:
  - 2025
  - 2032
  has: return hash.recover(signature) == signerAddress;
  says: verifyFlashOffer compares the recovered lender with lenderAddress
  for:
  - evidence-1
  - what
- id: take
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2218
  has: function takeLoan(address lenderAddress, bytes calldata signature, Offer calldata offer) external nonReentrant
    {
  says: takeLoan is called by the borrower and checks the lender's offer
  for:
  - evidence-2
  - justification
  - what
- id: take-check
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2233
  has: 'require(_verifyOffer(lenderAddress, signature, offer), "Pawnshop: the signature of the offer is invalid");'
  says: takeLoan requires the lender's offer signature
  for:
  - evidence-2
- id: take-pull
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2241
  has: IERC20(offer.loanTokenAddress).safeTransferFrom(lenderAddress, address(this), depositFee);
  says: takeLoan pulls the lender's tokens by transferFrom
  for:
  - evidence-2
  - what
- id: take-pay
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2242
  has: IERC20(offer.loanTokenAddress).safeTransferFrom(lenderAddress, msg.sender, params.itemValue.sub(depositFee));
  says: takeLoan pays the borrower from the lender's tokens
  for:
  - evidence-2
  - what
- id: flash
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2089
  has: function flashLoan(
  says: flashLoan is called by the borrower's caller and checks the lender's flash offer
  for:
  - evidence-3
  - justification
  - what
- id: flash-check
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2102
  has: 'require(_verifyFlashOffer(lenderAddress, signature, offer), "FlashLoan: the signature of the offer is invalid");'
  says: flashLoan requires the lender's flash-offer signature
  for:
  - evidence-3
- id: flash-pull
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2108
  has: IERC20(offer.loanTokenAddress).safeTransferFrom(lenderAddress, address(receiver), offer.loanAmount);
  says: flashLoan pulls the lender's tokens to the receiver
  for:
  - evidence-3
  - what
- id: deposit-fee
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2241
  has: IERC20(offer.loanTokenAddress).safeTransferFrom(lenderAddress, address(this), depositFee);
  says: takeLoan keeps the deposit fee in the contract
  for:
  - whose
- id: redemption-fee
  source: '0x979b306eda744a105e90e72837e0e650f7528034'
  file: Pawnshop.sol
  line: 2309
  has: IERC20(loanTokenAddress).safeTransferFrom(_loan.borrowerAddress, address(this), redemptionFee);
  says: the redemption fee stays in the contract
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb8434f35f15808d45b8285cd4d59cd94894d385d'
  is: 4000000
  says: the proxy holds 4 USDC at the block
  for:
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb8434f35f15808d45b8285cd4d59cd94894d385d'
  is: 20100000000000000
  says: the proxy holds 0.0201 DAI at the block
  for:
  - whose
- id: no-1271
  selector: '0x979b306eda744a105e90e72837e0e650f7528034'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no-1271-legacy
  selector: '0x979b306eda744a105e90e72837e0e650f7528034'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 8 recoveries on this code, the last at block 12,639,248
  for:
  - notes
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
- who: r-b8434f35, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pawnshop 0xb8434f35: an EIP-1967 proxy whose implementation slot holds 0x979b306eda744a105e90e72837e0e650f7528034
    (22,414 bytes, verified). takeLoan (Pawnshop.sol 2218-2266) is external: the borrower sends it and it requires
    _verifyOffer(lenderAddress, signature, offer) (2233, 1970-1973), which recovers the lender with ECDSA.recover
    (1830-1867, ecrecover 1863) and compares it with lenderAddress; passing pulls the lender''s tokens by transferFrom
    (2241-2242). flashLoan (2089-2118) does the same on a flash offer (2102, 2025-2032) and pulls loanAmount from
    lenderAddress to the receiver (2108). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness:
    a lender whose account takes real code cannot have its offer taken; the borrower sends the call and the lender''s
    account is never called before the checks, so the lender cannot vouch; unfixed: no-vouch (lead ruling #4197).
    No ERC-1271 path; the proxy holds 4 USDC and 0.0201 DAI, the deposit and redemption fees kept in the contract
    (2241, 2309). Refuter r-b8434f35 agreed; draft and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: the proxy implementation slot, takeLoan and flashLoan recovering the lender with ECDSA against lenderAddress, the transferFrom pulls, no ERC-1271 path, and the held USDC/DAI fees."
  claims: "e4e5e7a1fdadf586c5e5410611c050390f4032eea3230b417d2ece3fecd9bd44"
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
  claims: "981f31d53145af141eece43bcba9fe210e49529d5941688288a87c2b8e5a44c9"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: take and take-pay show the borrower calls takeLoan and is paid from the lender's tokens, losing the loan when the offer signature fails: covered"
  claims: "981f31d53145af141eece43bcba9fe210e49529d5941688288a87c2b8e5a44c9"
related: []
---

## What happens

takeLoan pulls a lender's tokens on the lender's ECDSA offer when the borrower sends it; flashLoan does the same on a flash offer. The borrower sends the call and loses the loan if that signature fails, so it can call the lender's wallet first, which vouches.

## Evidence

- [Pawnshop.sol](https://etherscan.io/address/0xb8434f35f15808d45b8285cd4d59cd94894d385d#code) recovers the lender from the offer with ECDSA.recover and requires it to equal lenderAddress; no ERC-1271 path.
- [takeLoan](https://etherscan.io/address/0xb8434f35f15808d45b8285cd4d59cd94894d385d#code) is called by the borrower and pulls the lender's tokens by transferFrom to the contract and the borrower.
- [flashLoan](https://etherscan.io/address/0xb8434f35f15808d45b8285cd4d59cd94894d385d#code) checks the lender's flash-offer signature and pulls the lender's tokens to the receiver.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation slot 0x3608...2bbc holds 0x979b306eda744a105e90e72837e0e650f7528034). In Pawnshop (Pawnshop.sol), takeLoan (2218-2266) is external: msg.sender is the borrower. It requires _verifyOffer(lenderAddress, signature, offer) (2233), which recovers the signer with ECDSA.recover (1970-1973) and compares it with lenderAddress; recover (1830-1867) calls ecrecover (1863) and reverts on address(0) (1864). It then pulls the lender's tokens by safeTransferFrom: depositFee to the contract (2241) and itemValue less the fee to the borrower (2242). flashLoan (2089-2118) is external and requires _verifyFlashOffer(lenderAddress, signature, offer) (2102, 2025-2032), pulls loanAmount from lenderAddress to the receiver (2108) and returns returnAmount and flashFee (2114-2115). Neither ERC-1271 selector is in the runtime code. The borrower sends the call and loses the loan when the lender's signature fails, so it can call the lender's wallet first, whose code vouches. The proxy holds 4 USDC and 0.0201 DAI at the block, the deposit and redemption fees kept in the contract (2241, 2309) and paid out as staking rewards (1733). The census records 8 recoveries on this code, the last at block 12,639,248.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for lenders with real code: the runtime code has neither isValidSignature selector and the offer checks recover with ECDSA only.
- Ruled out: a direct call for the lender: takeLoan and flashLoan are the paths that pull the lender's tokens and both need the lender's offer signature (2233, 2102).
- Ruled out: the lender is the caller: takeLoan and flashLoan are external with no caller restriction, so the borrower or receiver's caller sends and the lender is not the caller.
- Ruled out: the lender is called first: both functions check the offer signature before any transfer and never call the lender's account.
- Ruled out: a fixed or tight gas amount: recover calls ecrecover with all remaining gas (1863).
- Ruled out: a closed path: the proxy runs the implementation and the census records 8 recoveries, the last at block 12,639,248; the owner can pause nothing on this path.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
