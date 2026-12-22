---
id: auraclaims-90e2dc43-rotate-signer-before-migrating
format: 2
title: AuraClaims voucher signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the stored key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  name: AuraClaims
  code: verified
  code_url: https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc0f852991c8f43aab761f5131b8967698007d2de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new voucher signer with setSigner before the current signer's account takes real code; an EIP-7702
  delegation still works.
evidence_level: source
checks:
- id: stored
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: contracts/AuraClaims.sol
  line: 38
  has: address public signer;
  says: the trusted signer is one address kept in contract storage
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: contracts/AuraClaims.sol
  line: 88
  has: if (ECDSA.recover(digest(id, to, amount), signature) != signer) revert BadSignature();
  says: claim recovers each voucher signer with ECDSA and requires it to equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: contracts/AuraClaims.sol
  lines:
  - 85
  - 98
  has: token.safeTransfer(to, amount);
  says: claim pays the voucher amount to the named wallet after the signature check
  for:
  - evidence-1
  - what
- id: digest
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: contracts/AuraClaims.sol
  lines:
  - 74
  - 76
  has: return _hashTypedDataV4(keccak256(abi.encode(VOUCHER_TYPEHASH, id, to, amount)));
  says: the signed digest covers the voucher id, the wallet and the amount
  for:
  - notes
- id: setter
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: contracts/AuraClaims.sol
  lines:
  - 67
  - 71
  has: signer = signer_;
  says: setSigner, onlyOwner, replaces the stored voucher signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 67
  has: if (owner() != _msgSender()) {
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover reads the signer through the ecrecover precompile
  for:
  - notes
- id: ecdsa-zero
  source: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: ECDSA rejects a zero recovery and reverts with ECDSAInvalidSignature
  for:
  - notes
- id: owner
  call: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  fn: owner()(address)
  is: '0xC0f852991C8f43Aab761F5131b8967698007D2de'
  says: the owner at the block is 0xc0f852991c8f43aab761f5131b8967698007d2de
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc0f852991c8f43aab761f5131b8967698007d2de'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xc0f852991c8f43aab761f5131b8967698007d2de'
  is: 12
  says: the owner has sent 12 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending at the block
  for:
  - notes
- id: signer
  call: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  fn: signer()(address)
  is: '0x8eFF61CF1D44c86c0c2594111D758F4e32337ab2'
  says: the stored voucher signer at the block is 0x8eff61cf1d44c86c0c2594111d758f4e32337ab2
  for:
  - action
  - what
- id: signer-slot
  storage: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  slot: '0x4'
  is: '0x0000000000000000000000008eff61cf1d44c86c0c2594111d758f4e32337ab2'
  says: storage slot 4 holds the signer 0x8eff61cf1d44c86c0c2594111d758f4e32337ab2
  for:
  - notes
- id: signer-code
  code: '0x8eff61cf1d44c86c0c2594111d758f4e32337ab2'
  is: empty
  says: the signer account has no code at the block, so its vouchers recover today
  for:
  - action
  - justification
  - what
- id: signer-nonce
  nonce: '0x8eff61cf1d44c86c0c2594111d758f4e32337ab2'
  is: 4
  says: the signer has sent 4 transactions, so its key is live
  for:
  - notes
- id: token
  call: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  fn: token()(address)
  is: '0xd36fdadd0a665Da51AF215e58abb852E976AEd4F'
  says: the claim token is 0xd36fdadd0a665da51af215e58abb852e976aed4f
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xd36fdadd0a665da51af215e58abb852e976aed4f'
  fn: symbol()(string)
  is: AURA
  says: the token's symbol is AURA
  for:
  - evidence-3
  - what
- id: decimals
  call: '0xd36fdadd0a665da51af215e58abb852e976aed4f'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - notes
- id: balance
  call: '0xd36fdadd0a665da51af215e58abb852e976aed4f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  is: 501723258441314008572956972
  says: the contract holds 501,723,258.44 AURA at the block
  for:
  - evidence-3
  - what
- id: total-redeemed
  call: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  fn: totalRedeemed()(uint256)
  is: 0
  says: no voucher has paid out tokens at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: code
  code: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  is: contract
  bytes: 4066
  says: the address holds a 4,066-byte contract, not a delegation
  for:
  - notes
- id: eip1967
  storage: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero, so this is not a proxy
  for:
  - notes
- id: no1271
  selector: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: no1271legacy
  selector: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: gasall
  bytecode: '0x90e2dc436fb959f100876e745b0a9ea478bbc64a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ecrecover call forwards all remaining gas with GAS STATICCALL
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
- who: r-90e2dc43-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AuraClaims 0x90e2dc43: claim (AuraClaims.sol 85-99) recovers each voucher signer with ECDSA.recover(digest(id,to,amount),
    signature) (88) and requires it to equal the stored signer (38, slot 4); setSigner (67-71) is onlyOwner (Ownable
    63-67) behind owner 0xc0f852991c8f43aab761f5131b8967698007d2de (no code, nonce 12, pendingOwner zero). At the
    block signer() is 0x8eff61cf1d44c86c0c2594111d758f4e32337ab2 (no code, nonce 4), token() is AURA 0xd36fdadd0a665da51af215e58abb852e976aed4f,
    balanceOf(this) is 501,723,258.44 AURA, totalRedeemed 0 and 0 ETH, so the path is dormant (no calls in 90 days)
    but not closed. PQ-17 INFORMATIONAL migration notice: the signer key holder rotates via setSigner before its
    account takes real code; a 7702 delegation still works. No ERC-1271 selector; ecrecover forwards all gas. Refuter
    agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: claim (AuraClaims.sol 85-98) recovers with ECDSA.recover (88) and requires the recovery to equal the stored signer (slot 4, 0x8eff61cf..., an EOA with no code and nonce 4); setSigner (67-71) is onlyOwner behind owner 0xc0f85299... (no code, nonce 12, pendingOwner zero). The contract holds 501,723,258.44 AURA and totalRedeemed is 0; no ERC-1271 selector; ecrecover forwards all gas. Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "b6d74eee9840760498cdc500cc4e4d256846d8c939d61bb2a236ccc28b8161df"
related: []
---

## What happens

AuraClaims pays AURA to the wallet named in a voucher signed by its stored signer key. claim recovers the signer with ECDSA and compares it with that key. If the signer's account takes real code, claims revert until the owner sets a new signer. It holds 501.7 million AURA and has paid no claims.

## Evidence

- [claim](https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code) recovers each voucher's signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code) lets the owner replace the stored signer; the owner is an account without code that has sent transactions.
- The contract holds 501,723,258.44 [AURA](https://etherscan.io/address/0xd36fdadd0a665da51af215e58abb852e976aed4f#readContract) and totalRedeemed reads 0.

## Reviewer notes

### Mechanism

claim (AuraClaims.sol lines 85-99) checks used[id] and maxPerVoucher, then requires ECDSA.recover(digest(id, to, amount), signature) == signer (line 88). digest is the EIP-712 hash of VOUCHER_TYPEHASH, id, to and amount (lines 74-76). ECDSA.recover calls ecrecover (ECDSA.sol line 190) and rejects a zero recovery (lines 191-192, 273-282). On success claim marks used[id], adds amount to redeemedOn[day] and sends token to `to` (line 97). signer is one storage address (line 38, slot 4). setSigner (lines 67-71, onlyOwner) replaces it; onlyOwner requires owner() == msg.sender (Ownable.sol lines 63-67). At block 26,438,999 owner() is 0xc0f852991c8f43aab761f5131b8967698007d2de (no code, nonce 12), signer() is 0x8eff61cf1d44c86c0c2594111d758f4e32337ab2 (no code, nonce 4), token() is 0xd36fdadd0a665da51af215e58abb852e976aed4f (AURA), token.balanceOf(this) is 501,723,258.44 AURA and totalRedeemed() is 0. Under EIP-8151 ecrecover returns nothing for an account with real code, so claim fails for every voucher until the owner sets a new signer; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: claim compares only the ECDSA recovery with signer (line 88); neither isValidSignature selector is present (no1271, no1271legacy).
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (gasall); the dossier lists no replay.
- Ruled out: a signature re-checked later: the voucher is presented in the same call that verifies and pays it (lines 85-98).
- Ruled out: a user's own exit: the recovered address is the stored signer, not the caller (lines 85-98).
- Ruled out: a direct path for the signer's act: the signer has no function to issue or cancel a voucher (lines 67-71).
- Ruled out: a path closed for good: totalRedeemed is 0 and there were no calls in 90 days, so it is dormant, not closed: signer is set to a live account without code (signer, signer-code, signer-nonce), and the live owner without code can call setSigner (owner, owner-code, owner-nonce, setter, onlyowner).
- Ruled out: a dead owner: owner() has no code and nonce 12 (owner, owner-code, owner-nonce); pendingOwner() is zero (pending).
- Ruled out: an implementation or proxy: a plain 4,066-byte contract (code), EIP-1967 slot zero (eip1967), constructor state set.
- Ruled out: the signer already has code: the signer account has empty code (signer-code).
- Ruled out: other copies: the header counts 1 address running this code.
- Ruled out: an empty pool: it holds 501,723,258.44 AURA (balance, token, symbol); value.usd is 0 because AURA is not priced.
- Ruled out: another root issue: the voucher is checked in the same call that pays it; the signer has no direct call to do the same act; no gas amount is fixed in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
