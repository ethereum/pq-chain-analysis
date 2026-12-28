---
id: renovapresale-6aeb9138-fixed-signer
format: 2
title: Renova presale claims stop if its voucher key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the fixed voucher key's account takes real code; buyers send the claims and cannot
  make that key vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  name: RenovaPresale
  code: verified
  code_url: https://etherscan.io/address/0x6aeb91380d85a9f2f6083f9cf74c11b655241555#code
  copies: 1
  upgradeable: 'no'
  admin: '0x583a411eac4aa9bed03baec01cfd3e3ab1601133'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep the voucher key''s account free of real code until buyers have claimed: nothing here can replace that
  key.'
evidence_level: source
checks:
- id: recover
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 4179
  has: address recovered = ECDSA.recover(digest, signature);
  says: the voucher is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 4180
  has: require(recovered == voucherSigner, "bad signer");
  says: a claim reverts unless the recovered address is voucherSigner
  for:
  - evidence-1
  - what
- id: beneficiary
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 4183
  has: require(msg.sender == beneficiary, "not beneficiary");
  says: the buyer named in the voucher sends the claim itself
  for:
  - justification
  - what
- id: pay
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 4186
  has: rvaToken.safeTransfer(msg.sender, amount);
  says: a valid claim transfers RVA to the buyer
  for:
  - what
- id: decl
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 3986
  has: address public voucherSigner;
  says: the voucher key is one stored address
  for:
  - action
  - justification
- id: comment
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 3986
  has: // backend address signing vouchers
  says: the source describes the key as the team's backend address
  for:
  - action
- id: ctor
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 4031
  has: voucherSigner = _voucherSigner;
  says: the constructor sets the voucher key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: feeds
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  lines:
  - 4058
  - 4061
  has: priceFeed = _priceFeed;
  says: setFeeds sets the price feed and USDT, not the voucher key
  for:
  - what
- id: nosetter1
  selector: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: setVoucherSigner(address)
  absent: true
  says: no setVoucherSigner function is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosetter2
  selector: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: setSigner(address)
  absent: true
  says: no setSigner function is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: key
  call: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: voucherSigner()(address)
  is: '0xa6F2Ad1E2dea8BFb7755496E7039740a18cFAB42'
  says: the voucher key at the block
  for:
  - notes
- id: signercode
  code: '0xa6f2ad1e2dea8bfb7755496e7039740a18cfab42'
  is: empty
  says: the voucher key's account has no code yet
  for:
  - what
- id: signernonce
  nonce: '0xa6f2ad1e2dea8bfb7755496e7039740a18cfab42'
  is: 0
  says: the voucher key has sent no transaction
  for:
  - notes
- id: active
  call: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: isPresaleActive()(bool)
  is: 'true'
  says: the sale is open at the block
  for:
  - evidence-2
  - what
- id: claimoff
  call: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: isClaimEnabled()(bool)
  is: 'false'
  says: claims are not yet enabled
  for:
  - evidence-2
  - what
- id: enable
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  lines:
  - 4047
  - 4052
  has: isClaimEnabled = true;
  says: the owner enables claims once the sale has ended
  for:
  - notes
- id: sold
  call: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: tokensSold()(uint256)
  is: '682787193101124375000000'
  says: 682,787 RVA are recorded as sold to buyers
  for:
  - evidence-2
- id: token
  call: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: rvaToken()(address)
  is: '0xc05B81f545Ba05d61df7b6F4a496450210376AD8'
  says: the RVA token the claims pay
  for:
  - notes
- id: rvabal
  call: '0xc05b81f545ba05d61df7b6f4a496450210376ad8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  is: '0'
  says: the presale holds no RVA at the block
  for:
  - what
- id: rescue
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  lines:
  - 4073
  - 4074
  has: token.safeTransfer(to, amount);
  says: the owner moves any token to any address without a voucher
  for:
  - evidence-3
- id: owner
  call: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  fn: owner()(address)
  is: '0x583a411eAC4Aa9Bed03BaEc01CFD3e3Ab1601133'
  says: the owner at the block
  for:
  - evidence-3
- id: ownercode
  code: '0x583a411eac4aa9bed03baec01cfd3e3ab1601133'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: ownernonce
  nonce: '0x583a411eac4aa9bed03baec01cfd3e3ab1601133'
  is: 18
  says: the owner has sent 18 transactions, so it is live
  for:
  - evidence-3
- id: gas
  source: '0x6aeb91380d85a9f2f6083f9cf74c11b655241555'
  file: RenovaPresale.sol
  line: 814
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call that forwards all gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6aeb9138, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to a fixed signer: nothing replaces the voucher key, and the buyers who send the claims can''t
    make it vouch (unfixed: third-party). The refuter agrees'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the constructor sets voucherSigner and buyers send the claims, so nobody can replace it or make it vouch: PQ-17, INFORMATIONAL, unfixed third-party."
  claims: "21f1793a72719a5d63681a992afa187ccc25bcf7b354b2cdfbb43e97fe34b606"
related: []
---

## What happens

Buyers claim their RVA with a voucher signed by one stored key that nothing here can replace. If that key's account takes real code, claims fail; an EIP-7702 delegation still works. The sale is open, claims are not yet enabled, and the contract holds no RVA.

## Evidence

- [claimWithSig](https://etherscan.io/address/0x6aeb91380d85a9f2f6083f9cf74c11b655241555#code) recovers the voucher with ECDSA and requires voucherSigner, which only the constructor sets.
- [The presale](https://etherscan.io/address/0x6aeb91380d85a9f2f6083f9cf74c11b655241555#readContract) has its sale active, claims disabled and 682,787 RVA sold.
- [The owner](https://etherscan.io/address/0x583a411eac4aa9bed03baec01cfd3e3ab1601133) can send RVA held here to anyone with rescueERC20, with no voucher.

## Reviewer notes

### Mechanism

claimWithSig (lines 4157-4189) requires isHub, isClaimEnabled, a set token, an unexpired deadline and an unused nonce, builds the EIP-712 digest of Claim(beneficiary, amount, deadline, nonce), recovers it with OpenZeppelin ECDSA.recover (line 4179) and requires the result to equal voucherSigner (line 4180), then requires the caller to be the beneficiary (line 4183) and transfers amount RVA to it (line 4186). voucherSigner is a storage variable (line 3986, commented as the backend address signing vouchers) written only in the constructor (line 4031); no function writes it and the contract has no upgrade path. The buyer sends the claim, so the voucher key's own code cannot have run first unless its holder joins the transaction: buyers cannot make it vouch. At the block the presale is active, claims are disabled, 682,787 RVA are recorded as sold, and the contract holds no RVA and no USDT. The owner, an account with no code and 18 transactions sent, can end the sale, enable claims, change the token, and move any token out with rescueERC20 (lines 4073-4075), which needs no voucher. Sale proceeds go straight to the owner (ETH and USDT), so nothing of the buyers is held here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a voucher key with code: claimWithSig compares only the ECDSA result with voucherSigner (lines 4179-4180) and asks no contract.
- Ruled out: a setter for the key: setFeeds, named by the earlier row, sets only the price feed and USDT (lines 4058-4061); no setVoucherSigner or setSigner selector is in the code, and only the constructor writes voucherSigner (line 4031).
- Ruled out: the key already holding real code: its account has no code at the block and has sent no transaction, so it is presumed live.
- Ruled out: a path closed for good: claims are disabled but the live owner can end the sale and call enableClaim (lines 4047-4052).
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover as a plain Solidity call that forwards all gas (line 814); no fixed gas amount.
- Ruled out: funds locked for good: the contract holds no RVA, and the owner's rescueERC20 moves any token out without a voucher, so the claim path is not the only exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
