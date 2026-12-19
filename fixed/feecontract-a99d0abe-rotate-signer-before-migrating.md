---
id: feecontract-a99d0abe-rotate-signer-before-migrating
format: 2
title: FeeContract reward claims stop if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer
  before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  name: FeeContract
  code: verified
  code_url: https://etherscan.io/address/0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc6c3c0dfcdb584584033d5570fcf7d2b07f8d22'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  file: contracts/trading-bot/treasury/FeeContract.sol
  lines:
  - 99
  - 113
  has: function claim(ClaimInput calldata input, bytes calldata signature) external nonReentrant {
  says: claim checks the signature, spends the nonce and txHashes and pays out
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  file: contracts/trading-bot/treasury/FeeContract.sol
  line: 194
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), signature) != signer) {
  says: the recovered ECDSA address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  file: contracts/trading-bot/treasury/FeeContract.sol
  lines:
  - 129
  - 153
  has: tokenContract.safeTransfer(input.dstAddress, token.tokenAmount);
  says: _payout sends each signed ETH or token amount to dstAddress
  for:
  - evidence-1
  - what
- id: zero
  source: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 142
  has: if (signer == address(0)) {
  says: a zero recovery is an InvalidSignature error, which recover turns into a revert
  for:
  - what
- id: rotate
  source: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  file: contracts/trading-bot/treasury/FeeContract.sol
  lines:
  - 170
  - 174
  has: function updateSigner(address signerAddress) external onlyOwner {
  says: the owner replaces the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  file: contracts/trading-bot/treasury/FeeContract.sol
  lines:
  - 261
  - 278
  has: function withdrawToOwner(address tokenAddress, uint256 amount, uint256 amountOutMin) external onlyOwnerOrWithdrawRole
    nonReentrant {
  says: the owner or a withdraw-role member can move any ETH or token balance to the owner
  for:
  - whose
- id: owner
  call: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  fn: owner()(address)
  is: '0xbc6c3c0dfcdb584584033d5570fcf7d2b07f8d22'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: safe
  call: '0xbc6c3c0dfcdb584584033d5570fcf7d2b07f8d22'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xbc6c3c0dfcdb584584033d5570fcf7d2b07f8d22'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs 3 signatures
  for:
  - evidence-2
  - what
- id: owners
  call: '0xbc6c3c0dfcdb584584033d5570fcf7d2b07f8d22'
  fn: getOwners()(address[])
  is:
  - '0xdeb9e55e0f20bc59029271372ecea50e67182a3a'
  - '0xa1198aa72fbc54441585425c7beb8b266ddfb951'
  - '0xa99c602037f8e85a44bbe88f3c0ee3af60345b9b'
  - '0xf86807f86fd668a7665be5e3c0495e67ab8d4cbf'
  - '0x9bd4923b9a0b21b8160b77cd008deee31157d9b1'
  - '0x4db09171350be4f317a67223825abecc65482e32'
  - '0x213d7fc9f5025317681b2a39b80c2e24a046a547'
  says: the owner Safe has 7 owners
  for:
  - evidence-2
  - what
- id: roles
  call: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  fn: getWithdrawRoleMemberCount()(uint256)
  is: 0
  says: no account holds the withdraw role
  for:
  - whose
- id: signer
  call: '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  fn: signer()(address)
  is: '0xc9fc2604e9d4edcc0432ee7582c2280b0455b00b'
  says: the stored signer
  for:
  - evidence-3
- id: signercode
  code: '0xc9fc2604e9d4edcc0432ee7582c2280b0455b00b'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-3
- id: floki
  call: '0xcf0c122c6b73ff809c693db761e7baebe62b6a2e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  is: 1670989477100
  says: the contract holds 1,670.99 FLOKI (9 decimals)
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a99d0abe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeContract 0xa99d0abe (verified, not upgradeable, deployed at block 25,983,978). claim recovers
    an EIP-712 signature with OpenZeppelin ECDSA 4.9, requires it to equal the stored signer, then pays the signed
    ETH or ERC-20 amounts to dstAddress. It has no ERC-1271 path, and a zero recovery reverts. updateSigner (onlyOwner)
    replaces the signer. The owner 0xbc6c3c0d is a Safe 1.3.0 that needs 3 of its 7 owners. At block 26,438,999
    the signer 0xc9fc2604 has no code, so the path is live; the contract holds 1,670.99 FLOKI and no ETH, no account
    holds the withdraw role, and withdrawToOwner lets the owner take any balance. Rating: INFORMATIONAL migration
    notice, PQ-17 rotate-signer-before-migrating, impact liveness, whose operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm the live ECDSA-only reward path, replaceable signer, Safe ownership and balances; no equivalent user exit or duplicate exists."
  claims: "72fb0cac0cee6ca735807151c0a3809c0bd98ef9456f8d486bcb3d4b6403147a"
related: []
---

## What happens

This fee contract pays reward claims in ETH or tokens only with an ECDSA signature from its stored signer. If the signer's account moves to real code, every claim reverts until the owner, a 3-of-7 Safe, sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308#code) recovers the signature with ECDSA, reverts unless it is the stored signer, then pays the signed amounts.
- [updateSigner](https://etherscan.io/address/0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308#code) replaces the signer; only the owner, a [Safe 1.3.0](https://etherscan.io/address/0xbc6c3c0dfcdb584584033d5570fcf7d2b07f8d22) needing 3 of 7 owners, can call it.
- At block 26,438,999 the [contract](https://etherscan.io/address/0xa99d0abeb77a6f10c7103d3de6fd25d3ad592308) holds 1,670.99 FLOKI and no ETH; its signer has no code.

## Reviewer notes

### Mechanism

claim (lines 99-113) checks the deadline, a non-zero dstAddress and the caller's next nonce, then _verifySignature (lines 181-197) builds the EIP-712 digest of the caller, dstAddress, nonce, deadline, tokens and txHashes and requires ECDSA.recover of it to equal the stored signer. It then marks the txHashes spent and _payout (lines 129-153) sends each signed amount of ETH or an ERC-20 to dstAddress. OpenZeppelin ECDSA 4.9 reverts on a zero recovery, so under EIP-8151 a signer whose account has real code makes every claim revert with no fallback. updateSigner (lines 170-174, onlyOwner) replaces the signer with any non-zero address. The owner is a Safe 1.3.0 with threshold 3 and 7 owners. The signer at the block is an account without code; the contract holds 1,670.99 FLOKI and no ETH, no withdraw-role member exists, and withdrawToOwner lets the owner take any balance to itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has none (lines 181-197).
- Ruled out: a direct path for the same act: withdrawToOwner (lines 261-278) pays only the owner, never a claimant, so it is a different act.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through Solidity's ecrecover, which forwards all gas.
- Ruled out: a key that is unset or already a contract: signer() is a non-zero account with no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
