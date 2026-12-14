---
id: snrgpresale-a885f8e7-rotate-signer-before-migrating
format: 2
title: SNRG presale signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Once reopened and funded, purchases fail if the signer's account takes real code; the owner can set
  a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  name: SNRGPresale
  code: verified
  code_url: https://etherscan.io/address/0xa885f8e75e6960d2f163a9345541e7e1ae9316e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc3fd00d494e096bb2c1db68bf25c7545acac915d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before account 0xc3fd00d4 moves to real code, or before reopening the sale
  if it already has.
evidence_level: source
checks:
- id: buy-native
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 76
  has: _verifySignature(messageHash, signature, nonce);
  says: buyWithNative checks the quote's signature
  for:
  - what
- id: buy-token
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 91
  has: _verifySignature(messageHash, signature, nonce);
  says: buyWithToken checks the quote's signature
  for:
  - what
- id: ecdsa
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 111
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: the quote is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 113
  has: require(recoveredSigner == signer, "invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero result of ecrecover is an InvalidSignature error
  for:
  - evidence-1
  - justification
  - what
- id: zero-throw
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 53
  has: function setSigner(address _signer) external onlyOwner {
  says: only the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: setter-store
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 55
  has: signer = _signer;
  says: setSigner stores the new signer
  for:
  - action
  - evidence-2
  - justification
- id: set-open
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  lines:
  - 59
  - 60
  has: open = v;
  says: setOpen, owner only, sets the open flag
  for:
  - evidence-3
  - what
- id: open-guard
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 72
  has: require(open, "closed");
  says: buyWithNative requires the sale to be open
  for:
  - evidence-3
  - what
- id: open-guard-token
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 87
  has: require(open, "closed");
  says: buyWithToken requires the sale to be open
  for:
  - evidence-3
  - what
- id: pull
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 117
  has: require(snrg.transferFrom(treasury, buyer, snrgAmount), "treasury transfer fail");
  says: a purchase pulls SNRG from the treasury's allowance
  for:
  - evidence-3
  - what
- id: signer-now
  call: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  fn: signer()(address)
  is: '0xC3Fd00D494E096BB2C1DB68bF25c7545ACAc915d'
  says: the stored signer is 0xc3fd00d4
  for:
  - action
  - evidence-2
  - what
- id: owner-now
  call: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  fn: owner()(address)
  is: '0xC3Fd00D494E096BB2C1DB68bF25c7545ACAc915d'
  says: the owner is the same account 0xc3fd00d4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc3fd00d494e096bb2c1db68bf25c7545acac915d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner and signer account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xc3fd00d494e096bb2c1db68bf25c7545acac915d'
  is: 51
  says: the owner account has sent 51 transactions
  for:
  - evidence-2
- id: open-now
  call: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  fn: open()(bool)
  is: false
  says: the sale is closed at the block
  for:
  - evidence-3
  - justification
  - what
- id: treasury
  call: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  fn: treasury()(address)
  is: '0xc0f15E56F71eA8A77C6317Ac8975F3bdA9348872'
  says: the treasury is 0xc0f15e56
  for:
  - evidence-3
  - what
- id: snrg
  call: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  fn: snrg()(address)
  is: '0xaebD9F3C2FC579d217937a0812B78e26E0865660'
  says: the token sold is 0xaebd9f3c
  for:
  - evidence-3
- id: allowance
  call: '0xaebd9f3c2fc579d217937a0812b78e26e0865660'
  fn: allowance(address,address)(uint256)
  args:
  - '0xc0f15e56f71ea8a77c6317ac8975f3bda9348872'
  - '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  is: 0
  says: the treasury's SNRG allowance to this contract reads 0 at the block
  for:
  - evidence-3
  - justification
  - what
- id: treasury-code
  code: '0xc0f15e56f71ea8a77c6317ac8975f3bda9348872'
  is: empty
  says: the treasury address has no code at the block
  for:
  - what
- id: treasury-nonce
  nonce: '0xc0f15e56f71ea8a77c6317ac8975f3bda9348872'
  is: 0
  says: the treasury address has nonce 0 at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: snrg-held
  call: '0xaebd9f3c2fc579d217937a0812b78e26e0865660'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  is: 0
  says: the contract holds no SNRG
  for:
  - notes
- id: other-0xf45a5c2d-code
  code: '0xf45a5c2d19790dd048413908dca64239fb04cc16'
  is: contract
  bytes: 3829
  says: 0xf45a5c2d runs 3,829 bytes of other code
  for:
  - notes
- id: other-0xf45a5c2d-owner
  call: '0xf45a5c2d19790dd048413908dca64239fb04cc16'
  fn: owner()(address)
  is: '0xC3Fd00D494E096BB2C1DB68bF25c7545ACAc915d'
  says: 0xf45a5c2d is owned by 0xc3fd00d4
  for:
  - notes
- id: other-0xf45a5c2d-treasury
  call: '0xf45a5c2d19790dd048413908dca64239fb04cc16'
  fn: treasury()(address)
  is: '0xc0f15E56F71eA8A77C6317Ac8975F3bdA9348872'
  says: 0xf45a5c2d uses the same treasury
  for:
  - notes
- id: other-0xf45a5c2d-signer
  call: '0xf45a5c2d19790dd048413908dca64239fb04cc16'
  fn: signer()(address)
  reverts: true
  says: 0xf45a5c2d has no signer()
  for:
  - notes
- id: other-0x227b5564-code
  code: '0x227b556428fcde7bef14f1913859ccdeb493e728'
  is: contract
  bytes: 4212
  says: 0x227b5564 runs 4,212 bytes of other code
  for:
  - notes
- id: other-0x227b5564-owner
  call: '0x227b556428fcde7bef14f1913859ccdeb493e728'
  fn: owner()(address)
  is: '0xC3Fd00D494E096BB2C1DB68bF25c7545ACAc915d'
  says: 0x227b5564 is owned by 0xc3fd00d4
  for:
  - notes
- id: other-0x227b5564-treasury
  call: '0x227b556428fcde7bef14f1913859ccdeb493e728'
  fn: treasury()(address)
  is: '0xc0f15E56F71eA8A77C6317Ac8975F3bdA9348872'
  says: 0x227b5564 uses the same treasury
  for:
  - notes
- id: other-0x227b5564-signer
  call: '0x227b556428fcde7bef14f1913859ccdeb493e728'
  fn: signer()(address)
  reverts: true
  says: 0x227b5564 has no signer()
  for:
  - notes
- id: token-list
  source: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  file: contracts/SNRGpresale.sol
  line: 88
  has: require(supportedTokens[paymentToken], "token not supported");
  says: buyWithToken accepts only tokens in supportedTokens; the supported payment tokens were not listed
  for:
  - notes
- id: treasury-bal
  call: '0xaebd9f3c2fc579d217937a0812b78e26e0865660'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0f15e56f71ea8a77c6317ac8975f3bda9348872'
  is: 6000000000000000000
  says: the treasury holds 6,000,000,000 SNRG (9 decimals)
  for:
  - evidence-3
  - what
- id: supply
  call: '0xaebd9f3c2fc579d217937a0812b78e26e0865660'
  fn: totalSupply()(uint256)
  is: 6000000000000000000
  says: the SNRG supply equals the treasury's balance
  for:
  - evidence-3
  - what
- id: allowance-revert
  call: '0xaebd9f3c2fc579d217937a0812b78e26e0865660'
  from: '0xa885f8e75e6960d2f163a9345541e7e1ae9316e8'
  data: '0x23b872dd000000000000000000000000c0f15e56f71ea8a77c6317ac8975f3bda9348872000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xfb8f41b2000000000000000000000000a885f8e75e6960d2f163a9345541e7e1ae9316e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: a pull of 1 unit from the treasury by this contract reverts with ERC20InsufficientAllowance
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a885f8e7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SNRGPresale 0xa885: both buy functions need a quote that OZ ECDSA recovers to the stored signer,
    the owner''s own account (EIP-7702-delegated); zero recovery reverts; no ERC-1271 and no unsigned sale path
    (PQ-17). Dormant: open is false and the treasury (no code, nonce 0, holds the whole SNRG supply) has approved
    0 SNRG, so a sale needs both setOpen and treasury approval; the owner can setSigner. The owner''s newest presale
    (an older one sells another token). whose empty. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected
    that purchases already fail and that reopening needs treasury approval; the author reworded and added checks,
    and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only quotes, owner-controlled signer rotation, and a dormant sale requiring reopening and treasury approval; no duplicate is filed."
  claims: "5c5fa9ab05a310948fa415c7d1433de968e7a12c4693ac8bee882d3c3499a2b4"
related: []
---

## What happens

Purchases need a quote signed with ECDSA by the stored signer, the owner's own account. If that account takes real code, purchases revert; an EIP-7702 delegation keeps working. Sales are off: the owner must reopen them and the treasury, a separate account, must approve SNRG.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xa885f8e75e6960d2f163a9345541e7e1ae9316e8#code) recovers the quote with ECDSA and requires the stored signer; a zero recovery reverts.
- [setSigner](https://etherscan.io/address/0xa885f8e75e6960d2f163a9345541e7e1ae9316e8#code) lets the owner replace the signer; both are 0xc3fd00d4, an account with an EIP-7702 delegation.
- [setOpen](https://etherscan.io/address/0xa885f8e75e6960d2f163a9345541e7e1ae9316e8#code) gates both purchases and is false; the treasury, holding all SNRG, has approved 0 to this contract.

## Reviewer notes

### Mechanism

buyWithNative (lines 71-84) and buyWithToken (lines 86-98) first require open (lines 72, 87), then hash the buyer, payment token, amount paid, SNRG amount, nonce and chain id (line 102) and call _verifySignature (lines 76, 91). It marks the nonce used, recovers the Ethereum-signed hash with OpenZeppelin ECDSA.recover (line 111) and requires the result to equal the stored signer (line 113). ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol lines 148-150, 173), so under EIP-8151 a signer whose account has real code makes every purchase revert; an EIP-7702 delegation still recovers. A purchase then pulls SNRG from the treasury with transferFrom (line 117) and sends the payment to the treasury (lines 80, 95). setSigner (lines 53-57) and setOpen (lines 59-62) are onlyOwner. At the block the owner and the signer are both 0xc3fd00d4, an account holding an EIP-7702 delegation with nonce 51; open is false. The treasury 0xc0f15e56, an address with no code and nonce 0, holds the whole SNRG supply and has approved 0 SNRG to this contract, so the pull reverts with ERC20InsufficientAllowance; a sale needs both setOpen and the treasury's approval. This contract holds 0 ETH and 0 SNRG.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature (lines 105-114) has none.
- Ruled out: a direct path: no function lets the signer or the owner authorise a purchase without a quote; both purchase functions call _verifySignature (lines 76, 91).
- Ruled out: a signature another party already relied on: the quote is checked in the same call that uses it.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a proxy or a replacement: the contract has no proxy slots and no DELEGATECALL; 0xf45a5c2d (3,829 bytes) and 0x227b5564 (4,212 bytes), also owned by 0xc3fd00d4 with the same treasury, run other code with no signer().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
