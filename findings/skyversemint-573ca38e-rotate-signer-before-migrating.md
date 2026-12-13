---
id: skyversemint-573ca38e-rotate-signer-before-migrating
format: 2
title: 'SkyverseMint: replace the signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  name: SkyverseMint
  code: verified
  code_url: https://etherscan.io/address/0x951e4aa480f6612d89b31502c45aefc0edd0a667#code
  proxy_of: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  copies: 2
  family: ed8b872087d2c46e4bdd071736d000d5
  upgradeable: 'yes'
  admin: '0x72858de4e97a4cdc67aa2f7e5497284a30d9831a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 104
impact: liveness
action: Replace the signer with setDesignatedSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: sig-check
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  line: 120
  has: require(getSigner(_whitelist) == designatedSigner, "Invalid Signature");
  says: whiteListMint accepts only a signature that recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sig-check-rs
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  line: 151
  has: require(getSigner(_whitelist) == designatedSigner, "Invalid Signature");
  says: reserveListMint accepts only a signature that recovers to the stored signer
  for:
  - what
- id: sig-check-rw
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  line: 187
  has: require(getSigner(_whitelist) == designatedSigner, "Invalid Signature");
  says: rwListMint accepts only a signature that recovers to the stored signer
  for:
  - what
- id: recover
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseSigner.sol
  line: 47
  has: return ECDSAUpgradeable.recover(digest, tomo.signature);
  says: getSigner recovers the signature with ECDSA and checks nothing else
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered by the ecrecover precompile
  for:
  - what
- id: zero-check
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: throw
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the minting call
  for:
  - what
- id: setter
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 253
  - 256
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: setDesignatedSigner replaces the stored signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: setter-write
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  line: 255
  has: designatedSigner = _signer;
  says: the setter writes the stored signer
  for:
  - action
  - evidence-2
- id: only-owner
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 47
  - 49
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the owner-only check
  for:
  - action
  - evidence-2
  - justification
- id: init-signer
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  line: 94
  has: designatedSigner = designatedSigner_;
  says: initialize stores the signer the deployer passes
  for:
  - notes
- id: wl-window
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 115
  - 119
  has: whiteListStartTime <= block.timestamp && block.timestamp < whiteListEndTime
  says: whiteListMint needs its start and end times to bracket now
  for:
  - notes
- id: rs-window
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 146
  - 150
  has: whiteListEndTime <= block.timestamp && block.timestamp < reserveListEndTime
  says: reserveListMint needs its own window to bracket now
  for:
  - notes
- id: rw-window
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 182
  - 186
  has: reserveListEndTime <= block.timestamp && block.timestamp < rwListEndTime
  says: rwListMint needs its own window to bracket now
  for:
  - notes
- id: wl-write
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 135
  - 138
  has: whiteListSpotBought[_whitelist.userAddress] += _amount;
  says: the mint's last state change writes the buyer's count and mints the token
  for:
  - notes
- id: rs-supply
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 161
  - 164
  has: totalSupply() + _amount <= MAX_SUPPLY
  says: reserveListMint stops at the supply cap
  for:
  - notes
- id: rw-supply
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 196
  - 199
  has: totalSupply() + _amount <= MAX_SUPPLY
  says: rwListMint stops at the supply cap
  for:
  - notes
- id: pause-guard
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 336
  - 343
  has: internal virtual override whenNotPaused
  says: a paused contract blocks every mint's token transfer
  for:
  - notes
- id: reopen-start
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 238
  - 241
  has: function setWhiteListStartTime(uint256 _epochTime) external onlyOwner
  says: the owner can set a new whitelist start time
  for:
  - what
- id: reopen-end
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 313
  - 315
  has: function setWhiteListEndTime(uint256 _time) external onlyOwner
  says: the owner can set a new whitelist end time
  for:
  - what
- id: reopen-rs
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 318
  - 320
  has: function setReserveListEndTime(uint256 _time) external onlyOwner
  says: the owner can set a new reserve list end time
  for:
  - what
- id: reopen-rw
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 323
  - 325
  has: function setRWListEndTime(uint256 _time) external onlyOwner
  says: the owner can set a new RW list end time
  for:
  - what
- id: raise-cap
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 298
  - 301
  has: function setMAX_SUPPLY(uint256 amount) external onlyOwner
  says: the owner can raise the supply cap
  for:
  - what
- id: public-mint
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  line: 209
  has: function publicMint(uint256 _amount) external payable onlyEOA nonReentrant {
  says: publicMint needs no signature, only a caller that is the transaction's sender
  for:
  - notes
- id: wl-caps
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 121
  - 134
  has: _amount + whiteListSpotBought[_whitelist.userAddress] <=
  says: whiteListMint also needs the caller's address, one spot, list type 0 and the exact price
  for:
  - notes
- id: rs-caps
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 152
  - 169
  has: _amount + reserveListSpotBought[_msgSender()] <=
  says: reserveListMint also needs the caller's address, one spot, list type 1 and the exact price
  for:
  - notes
- id: rw-caps
  source: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  file: contracts/SkyverseMint.sol
  lines:
  - 188
  - 201
  has: _amount + rwListSpotBought[_msgSender()] <=
  says: rwListMint also needs the caller's address, three spots, list type 2 and the exact price
  for:
  - notes
- id: max-wl
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: maxWhiteListMintForEach()(uint8)
  is: '1'
  says: each address may buy one whitelist spot, so a new buyer's count of zero fits
  for:
  - notes
- id: max-rs
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: maxReserveMintForEach()(uint8)
  is: '1'
  says: each address may buy one reserve list spot
  for:
  - notes
- id: max-rw
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: maxRWListMintForEach()(uint8)
  is: '3'
  says: each address may buy three RW list spots
  for:
  - notes
- id: spot
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: whiteListSpotBought(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0'
  says: an address that never bought has a whitelist spot count of zero
  for:
  - notes
- id: signer
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: designatedSigner()(address)
  is: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: the stored signer at the block is 0x2141fc90f4d8114e8778447d7c19b5992f6a0611
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: owner()(address)
  is: '0xa5adef82c271a5a9fbfb5024380f1937bc954eba'
  says: the owner at the block is 0xa5adef82c271a5a9fbfb5024380f1937bc954eba
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-start
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: whiteListStartTime()(uint256)
  is: '1652029156'
  says: the whitelist mint started at 1652029156
  for:
  - notes
- id: wl-end
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: whiteListEndTime()(uint256)
  is: '1652158800'
  says: the whitelist mint ended at 1652158800
  for:
  - what
- id: rs-end
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: reserveListEndTime()(uint256)
  is: '1652245200'
  says: the reserve list mint ended at 1652245200
  for:
  - what
- id: rw-end
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: rwListEndTime()(uint256)
  is: '1652331600'
  says: the RW list mint ended at 1652331600
  for:
  - what
- id: supply
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: totalSupply()(uint256)
  is: '5000'
  says: 5,000 tokens are minted
  for:
  - what
- id: max-supply
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: MAX_SUPPLY()(uint256)
  is: '5000'
  says: the supply cap is 5,000
  for:
  - what
- id: paused
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: recovered
  call: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  data: '0xa461185d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000009379b4cf36ef616aea12a0dd2ad254234c92b14b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041fa9dcff091434b1033ef4ee55424bad2eb7d2d84106dbd2d443894cb92896408498da697e38593adda8bf859a6c69bc5babf30d0b91c559d100830001c866da11c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000002141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: a real whitelist signature recovers to the stored signer
  for:
  - evidence-3
  - justification
- id: impl-owner
  call: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own storage has no owner, so it is not in use alone
  for:
  - notes
- id: signer-code
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: owner-code
  code: '0xa5adef82c271a5a9fbfb5024380f1937bc954eba'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: signer-nonce
  nonce: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  min: 1
  says: the signer's account has sent transactions
  for:
  - notes
- id: owner-nonce
  nonce: '0xa5adef82c271a5a9fbfb5024380f1937bc954eba'
  min: 1
  says: the owner's account has sent transactions, so its key is live
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  has: 1626ba7e
  absent: true
  says: the code has no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
- id: impl-slot
  storage: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x951e4aa480f6612d89b31502c45aefc0edd0a667'
  says: the proxy runs the implementation's code
  for:
  - notes
- id: real-mint
  tx: '0xe538a88bcf2aef1d64b0b57eb6a2bded0ef44da56c0d9b87fc421e2c67148da5'
  to: '0x573ca38eb1353a0e8507be82ec6111f0af1f1e02'
  ok: true
  says: a whitelist mint with that signature succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-573ca38e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SkyverseMint''s whitelist, reserve and RW-list mints need a signature recovering to one stored
    signer, which setDesignatedSigner (onlyOwner, owner a live EOA with nonce 6) replaces, so the key holder rotates
    before its account takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Dormant, not closed:
    the mint windows ended in May 2022 and supply 5,000 equals the cap, but the owner can set new windows and raise
    the cap; the signer has no code and a real 2022 mint''s signature still recovers to it. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three mints recover with ECDSA against the stored designated signer, which setDesignatedSigner (onlyOwner, owner a live EOA with nonce 6) replaces; sale windows ended and the cap is reached, but the owner can reopen both"
  claims: "6663cc31fa6a7fd7953e697b084af1f8fef46860252d94a439e4557f696c06cf"
related: []
---

## What happens

Its whitelist, reserve and RW-list mints need an ECDSA signature that recovers to the signer SkyverseMint stores. If that account takes real code those mints revert; an EIP-7702 delegation keeps working. The sale is dormant: sold out at 5,000, its windows passed, but the owner can reopen it.

## Evidence

- [whiteListMint](https://etherscan.io/address/0x951e4aa480f6612d89b31502c45aefc0edd0a667#code) recovers the signature with ECDSA and requires the stored signer; it never asks that account.
- [setDesignatedSigner](https://etherscan.io/address/0x951e4aa480f6612d89b31502c45aefc0edd0a667#code) replaces the signer, and only the owner can call it.
- A real whitelist mint ([0xe538…8da5](https://etherscan.io/tx/0xe538a88bcf2aef1d64b0b57eb6a2bded0ef44da56c0d9b87fc421e2c67148da5)) recovered 0x2141…0611, the stored signer, an account without code.

## Reviewer notes

### Mechanism

whiteListMint (SkyverseMint.sol line 110), reserveListMint (141) and rwListMint (177) call getSigner(_whitelist) (SkyverseSigner.sol line 20), which hashes an EIP-712 WhiteList(userAddress, listType) and calls ECDSAUpgradeable.recover (line 47). recover runs the ecrecover precompile (ECDSAUpgradeable.sol line 169); an empty result becomes InvalidSignature (170-171) and reverts "ECDSA: invalid signature" (27). Each mint requires the recovered address to equal designatedSigner (120, 151, 187), set in initialize (94) and replaced by setDesignatedSigner (253, onlyOwner). Guards at the block: whiteListStartTime 1652029156 and whiteListEndTime 1652158800, reserveListEndTime 1652245200, rwListEndTime 1652331600, all past; totalSupply 5000 = MAX_SUPPLY 5000 (the reserve and rw mints check it, 162 and 197); paused false, and a pause would block the mint's transfer (341). So the signed path is dormant, not closed: the owner 0xa5adef82… is an EOA with nonce 6 and can call setWhiteListStartTime (238), setWhiteListEndTime (313), setReserveListEndTime (318), setRWListEndTime (323) and setMAX_SUPPLY (298). Under EIP-8151 the signer 0x2141fc90… recovers to nothing once its account has real code, so every signed mint reverts; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getSigner calls ECDSAUpgradeable.recover directly, and neither isValidSignature selector is in the implementation's code.
- Ruled out: a signer already affected: 0x2141fc90… has no code and has sent transactions, and getSigner returns it for a real whitelist signature.
- Ruled out: the path closed for good: every guard has a setter the live owner can call, so the ended sale and the reached cap are dormancy, not closure.
- Ruled out: the implementation used alone: owner() on 0x951e… is zero, so its own storage was never initialized; the code is in use through this proxy.
- Ruled out: a signature-free mint that replaces the signed one: publicMint (209) needs no signature, but it takes no whitelist signature and has also ended at the block.
- Ruled out: a signature another party holds and the contract checks later: each mint carries its signature in the same call, so nothing is rechecked afterwards.
- Ruled out: the per-buyer caps: each is counted per address, a new address has bought no spot, and the owner can change each cap.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call (169), not a low-level call with a gas limit, and the study's record holds no replay of this contract.
- Ruled out: other copies: the study counts two addresses running this code; this dossier names only this proxy and its implementation 0x951e…, which is not used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
