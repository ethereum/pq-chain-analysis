---
id: clans-01e8efb0-rotate-signer-before-migrating
format: 2
title: Clans claims stop if its signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only when the signer account takes real code; the owner can replace the key directly,
  so a migration notice.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01e8efb0429f102ea104681849265459532231ab'
  name: Clans
  code: verified
  code_url: https://etherscan.io/address/0x01e8efb0429f102ea104681849265459532231ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32bad1fb90f2193854e3ac8efcc39fc87d8a4ce4'
value:
  usd: 50
  basis: held
activity: {}
impact: liveness
action: Rotate the signer key with setSignerAddress before the signer account takes real code.
evidence_level: source
checks:
- id: claim
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: contracts/Clans.sol
  line: 250
  has: require(_signerAddress == recoverAddress(_msgSender(), oxgnTokenClaim, oxgnTokenDonate, clanTokenClaim, benificiaryOfTax,
    oxgnTokenTax, accountNonce(_msgSender()), timestamp, signature), "invalid signature");
  says: claim accepts a voucher only when recovery of the caller's details equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: contracts/Clans.sol
  line: 213
  has: return ECDSA.recover(_hash(account, oxgnTokenClaim, oxgnTokenDonate, clanTokenClaim, benificiaryOfTax, oxgnTokenTax,
    nonce, timestamp), signature);
  says: the voucher hash is recovered with ECDSA over the caller and claim details
  for:
  - evidence-1
  - justification
  - what
- id: reward
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: contracts/Clans.sol
  line: 255
  has: oxgnToken.reward(_msgSender(), oxgnTokenClaim * 1 ether);
  says: a valid claim calls the OXGN token reward for the caller
  for:
  - what
- id: mint
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: contracts/Clans.sol
  line: 269
  has: _mint(_msgSender(), clanId, clanTokenClaim, "");
  says: a valid claim mints clan tokens to the caller
  for:
  - what
- id: signer-slot
  storage: '0x01e8efb0429f102ea104681849265459532231ab'
  slot: '0x17'
  is: '0x000000000000000000000000043f292c37e1de0b53951d1e478b59bc5358f359'
  says: the stored signer at the block is 0x043f292c37e1de0b53951d1e478b59bc5358f359
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x043f292c37e1de0b53951d1e478b59bc5358f359'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x043f292c37e1de0b53951d1e478b59bc5358f359'
  is: 6
  says: the signer account has sent 6 transactions
  for:
  - evidence-2
- id: rotate
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: contracts/Clans.sol
  lines:
  - 220
  - 222
  has: function setSignerAddress(address signerAddress) external onlyOwner { _signerAddress = signerAddress; }
  says: setSignerAddress replaces the signer key and is onlyOwner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }'
  says: onlyOwner admits only the owner's direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x01e8efb0429f102ea104681849265459532231ab'
  fn: owner()(address)
  is: '0x32bad1fb90f2193854e3ac8efcc39fc87d8a4ce4'
  says: the owner at the block is 0x32bad1fb90f2193854e3ac8efcc39fc87d8a4ce4
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x32bad1fb90f2193854e3ac8efcc39fc87d8a4ce4'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x32bad1fb90f2193854e3ac8efcc39fc87d8a4ce4'
  is: 2231
  says: the owner account has sent 2,231 transactions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: oz-zero
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: ECDSA.recover treats a recovery that returns no address as invalid
  for:
  - justification
  - what
- id: oz-revert
  source: '0x01e8efb0429f102ea104681849265459532231ab'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - justification
  - what
- id: no-1271
  selector: '0x01e8efb0429f102ea104681849265459532231ab'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - notes
- id: no-proxy
  storage: '0x01e8efb0429f102ea104681849265459532231ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01e8efb0429f102ea104681849265459532231ab'
  is: 50000000
  says: the contract holds 50 USDC at the block
  for:
  - notes
- id: delta
  call: '0x01e8efb0429f102ea104681849265459532231ab'
  fn: serverToBlockTimeDelta()(uint256)
  is: 720
  says: serverToBlockTimeDelta is 720 seconds, the voucher freshness window
  for:
  - notes
- id: clantracker
  call: '0x01e8efb0429f102ea104681849265459532231ab'
  fn: clanIdTracker()(uint256)
  is: 4
  says: clanIdTracker is 4, the three clans created at deployment
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01e8efb0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended EIP-8151 (no unfixed): Clans
    claim() recovers the caller''s voucher with ECDSA and requires it to equal the stored signer 0x043f292c; setSignerAddress
    is external onlyOwner and the owner 0x32bad1fb is a live EOA, so the key is replaceable by a direct call behind
    a plain caller check. The signer holds no code and the owner has sent 2,231 transactions at the block. Author
    and refuter agree; no reader correction. Card stays a candidate with the open question on whose the 50 USDC
    it holds is; card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: claim recovers the caller's voucher with ECDSA and compares it with the stored signer; setSignerAddress is onlyOwner with a live owner EOA, so the key is replaceable by a direct call and the amended text covers it (no unfixed); the 50 USDC question stays open and the card is a candidate."
  claims: "a3f801ab63e8602a6f09f9553687329a06562f19d6dd5e15b6677a98008553e5"
related: []
---

## What happens

Clans pays OXGN rewards and mints clan tokens when a caller claims, accepting a voucher only when ECDSA recovery of the caller's claim details equals the stored signer key. If that signer takes real code, users' claims fail until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x01e8efb0429f102ea104681849265459532231ab#code) checks each claim voucher with ECDSA against the stored signer key.
- The stored signer is [0x043f…f359](https://etherscan.io/address/0x043f292c37e1de0b53951d1e478b59bc5358f359), an account with no code.
- The [owner](https://etherscan.io/address/0x32bad1fb90f2193854e3ac8efcc39fc87d8a4ce4), an account with no code that has sent transactions, can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

claim() (Clans.sol lines 240-274) requires `_signerAddress == recoverAddress(_msgSender(), ..., accountNonce(_msgSender()), timestamp, signature)` (line 250); recoverAddress (lines 202-214) returns `ECDSA.recover(_hash(...), signature)` over the EIP-712 Claim struct binding the caller, nonce and amounts. `_signerAddress` (line 218, slot 0x17) is written only by setSignerAddress (lines 220-222), external onlyOwner; the owner (slot 0x03, 0x32bAD1fB90f2193854E3AC8EfCc39fc87d8A4Ce4) is an EOA, no code, nonce 2,231. At the block `_signerAddress` is 0x043f292c37e1de0b53951d1e478b59bc5358f359, an EOA, no code, nonce 6. Under EIP-8151 an account with real code stops recovering: OpenZeppelin ECDSA.tryRecover turns the empty recovery into InvalidSignature and recover() reverts (ECDSA.sol lines 169-172, 26-27), so claim reverts; a 7702 delegation still recovers. The key is replaceable on a direct call behind onlyOwner, so the amended text covers it; no unfixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: none; recoverAddress calls ECDSA.recover directly (Clans.sol line 213) and the runtime code has no isValidSignature selector (no-1271).
- Ruled out: Other recovery sites: recoverAddress is the only ECDSA.recover and only claim (line 250) calls it; recoverAddress itself is a view.
- Ruled out: Key state: slot 0x17 is 0x043f292c37e1de0b53951d1e478b59bc5358f359 at the block, nonzero, the address line 250 compares with; the account has no code and nonce 6.
- Ruled out: Setter: setSignerAddress is the only writer of _signerAddress, external onlyOwner; owner() is 0x32bAD1fB90f2193854E3AC8EfCc39fc87d8A4Ce4, an EOA with no code and nonce 2,231, so the key can be replaced by a direct call before or after the signer migrates; not fixed, not upgrade-only, not signed by the keys it replaces.
- Ruled out: Path: claim has no pause; serverToBlockTimeDelta 720 s requires a timestamp within 12 minutes (line 252); featureFlagCreateClan false gates only createClan (line 284); clanIdTracker is 4. Live.
- Ruled out: Not a proxy: EIP-1967 slot empty (no-proxy); upgradeable no; no upgrade selector; one copy of the code (copies 1).
- Ruled out: Not PQ-15: the voucher is checked in the same call that pays it.
- Ruled out: No fixed gas to ecrecover: the OpenZeppelin call is plain (ECDSA.sol line 169), so nothing breaks on activation day.
- Ruled out: Value: 50 USDC held (usdc); no function in Clans moves USDC out; whose is left empty under Questions.
- Ruled out: Not a wallet: one operator key, not an owner set.

### Questions

- Whose are the 50 USDC this contract holds (USDC.balanceOf is 50 at the block)? No function in Clans moves USDC; a narrow log of USDC transfers to 0x01e8efb0429f102ea104681849265459532231ab would show who sent them and whether any is owed to users.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
