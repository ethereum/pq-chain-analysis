---
id: catbricksclubhouse-f1ca8af8-fixed-signer
format: 2
title: Presale refuses its fixed signer's vouchers once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; buyers cannot make that account approve.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  name: CatBricksClubhouse
  code: verified
  code_url: https://etherscan.io/address/0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc7593125820cc768a10205fa0900d18d2628374'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new presale contract with a replaceable signer before the signer's account takes real code.
evidence_level: source
checks:
- id: decl
  source: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  file: contracts/cbc.sol
  line: 60
  has: address private _signer = 0xb82209b16Ab5c56716f096dc1a51B95d424f755a;
  says: the signer is set in the declaration, at deployment
  for:
  - action
  - evidence-1
  - what
- id: gate
  source: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  file: contracts/cbc.sol
  line: 89
  has: require(matchAddressSigner(hash, signature), "Contract Disabled for Presale");
  says: privateBuy refuses a mint unless the voucher matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: read
  source: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  file: contracts/cbc.sol
  line: 197
  has: return _signer == hash.recover(signature);
  says: the match compares the signer with the recovered address, the only read of the signer
  for:
  - action
  - evidence-1
  - what
- id: ecdsa-recover-bytes
  source: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 103
  - 104
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: recover takes the error from tryRecover and throws it
  for:
  - what
- id: ecdsa-recover
  source: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 174
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: ecdsa-throw
  source: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: 'the invalid signature error reverts with ECDSA: invalid signature'
  for:
  - what
- id: signer-code
  code: '0xb82209b16ab5c56716f096dc1a51b95d424f755a'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xb82209b16ab5c56716f096dc1a51b95d424f755a'
  is: 0
  says: the signer has sent no transaction at the block
  for:
  - evidence-2
- id: slot
  storage: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  slot: 14
  is: '0x000000000000000000000000b82209b16ab5c56716f096dc1a51b95d424f755a'
  says: the stored signer is 0xb822 at the block
  for:
  - evidence-2
- id: presale
  call: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  fn: presaleLive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: owner
  call: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  fn: owner()(address)
  is: '0xbc7593125820cc768a10205fa0900d18d2628374'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xbc7593125820cc768a10205fa0900d18d2628374'
  is: empty
  says: the owner is an account, not a contract, at the block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xbc7593125820cc768a10205fa0900d18d2628374'
  is: 31
  says: the owner has sent 31 transactions, so it is a live account
  for:
  - evidence-3
  - what
- id: toggle
  source: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  file: contracts/cbc.sol
  lines:
  - 103
  - 105
  has: function togglePrivateSaleStatus() external onlyOwner { presaleLive = !presaleLive; }
  says: only the owner can switch the presale on or off
  for:
  - evidence-3
  - what
- id: selector-1271
  selector: '0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1ca8af8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CatBricksClubhouse (verified, not a proxy): privateBuy needs an ECDSA voucher matching _signer, set
    only at declaration (cbc.sol line 60) and read only at line 197; no setter, no upgrade, no ERC-1271. The signer
    has no code and nonce 0 at the block; presaleLive is false and the owner (EOA, nonce 31) can reopen it. Buyers
    submit vouchers and cannot make the signer vouch: unfixed third-party, INFORMATIONAL, impact liveness. Refuter
    agreed with non-blocking notes (In-words line is patterns.md''s; evidence-1 wording readable); settled kept
    unchanged.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: privateBuy checks an ECDSA voucher against _signer set at deployment with no setter, no ERC-1271; buyers submit vouchers and cannot make the signer vouch, so unfixed: third-party is right; presale is closed and the owner can reopen it."
  claims: "c89e525710b8679ba8337632f49de9f191564e675d16ba3aee7a38cd437e1db5"
related: []
---

## What happens

Presale mints need a voucher signed by one address that the code sets at deployment, and no function replaces it. If that account takes real code, the presale refuses its vouchers; buyers cannot make it approve them. The presale is closed at the block, and its owner can reopen it.

## Evidence

- [privateBuy](https://etherscan.io/address/0xf1ca8af8909e63fadfffe8c85a46aadc3eebab0d#code) requires a voucher that recovers to the signer set on line 60.
- The [signer](https://etherscan.io/address/0xb82209b16ab5c56716f096dc1a51b95d424f755a) has no code and has sent no transaction at the block.
- The [owner](https://etherscan.io/address/0xbc7593125820cc768a10205fa0900d18d2628374) is an account with 31 transactions; line 103 lets it reopen the presale.

## Reviewer notes

### Mechanism

privateBuy (lines 87-100) requires matchAddressSigner (lines 196-198): _signer, declared on line 60 with 0xb82209b16Ab5c56716f096dc1a51B95d424f755a, must equal the address that the recovery returns for the voucher hash. The only read of _signer is line 197, and its only assignment is the declaration; no function in the verified source writes it. The owner functions (lines 103-155) change the sale flags, the vault, the proxy registry, the URIs and gifts, not the signer, and the contract is not a proxy. The recovery is OpenZeppelin ECDSA 4.4.1: recover(bytes32, bytes) (lines 102-105) calls tryRecover, which returns InvalidSignature when ecrecover gives no address (lines 173-174), and _throwError reverts with 'ECDSA: invalid signature' (lines 26-27). At the block the signer has no code and nonce 0, so a voucher from it recovers. Under EIP-8151 an account with real code makes ecrecover return nothing, so the call reverts for every buyer, unless that account's own code vouches for the signature in the same transaction; no buyer can cause that code to run. Warming the signer does not help: the recovery forwards all gas and the failure is the code, not a cold read. The presale flag is false at the block; the owner (no code, 31 transactions) can set it true on line 103.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the contract has no isValidSignature selector (selector check), so a signature is only ever recovered.
- Ruled out: A setter for the signer: none. The verified source names _signer only on line 60 (declaration) and line 197 (the read).
- Ruled out: The meta-transaction path (NativeMetaTransaction lines 33-39 and 89-100) checks the account's own signature, not this signer. An account that moves to real code loses that path too; it is a separate migration notice on this contract, not folded into this card.
- Ruled out: A fixed gas amount: the recovery is an ecrecover call that forwards all gas, and no gas amount is set in the code, so the fixed-gas pattern does not apply.
- Ruled out: The vouch: the signer has no code at the block, so nothing vouches for it, and no buyer's transaction can write that code.
- Ruled out: Dormancy: the presale is closed at the block, but togglePrivateSaleStatus (line 103) lets the owner reopen it, so the path is live and the card stays.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
