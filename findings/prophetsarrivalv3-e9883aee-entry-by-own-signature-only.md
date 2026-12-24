---
id: prophetsarrivalv3-e9883aee-entry-by-own-signature-only
format: 2
title: Bidders whose accounts take real code cannot buy a Great Prophet here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9883aee5828756216fd7df80eb56bff90f6e7d7'
  name: ProphetsArrivalV3
  code: verified
  code_url: https://etherscan.io/address/0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6#code
  proxy_of: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x97fcc2ae862d03143b393e9fa73a32b563d57a6e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Accept ERC-1271 signatures for bidders with real code, or tell bidders to finish buying before their account
  takes real code.
evidence_level: source
checks:
- id: gate
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: contracts/ProphetsArrival.sol
  line: 154
  has: ) public onlyOwner isEventOver {
  says: mintGreat is restricted to the owner and to the time after the event ends
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: contracts/ProphetsArrival.sol
  line: 155
  has: keccak256(abi.encode(BID_TYPEHASH, address(this), _bid, _nonce)).toEthSignedMessageHash()
  says: the signed hash binds the bid and nonce to this contract
  for:
  - what
- id: recover
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: contracts/ProphetsArrival.sol
  line: 156
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: mintGreat recovers the bidder from the signed bid with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: contracts/ProphetsArrival.sol
  line: 163
  has: weth.safeTransferFrom(signer, BABYLON_TREASURY, _amount);
  says: the recovered bidder pays WETH to the treasury, not to the owner who sends
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: contracts/ProphetsArrival.sol
  line: 164
  has: prophetsNft.mintGreatProphet(signer, _id);
  says: the Great Prophet is minted to the recovered bidder
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 173
  has: if (signer == address(0)) {
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: throw
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 188
  - 189
  has: _throwError(error);
  says: recover throws the error from the recovery check
  for:
  - evidence-2
  - what
- id: revert-msg
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the whole call
  for:
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  file: contracts/ProphetsArrival.sol
  line: 183
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner alone authorises an upgrade of the implementation
  for:
  - action
- id: owner-set
  call: '0xe9883aee5828756216fd7df80eb56bff90f6e7d7'
  fn: owner()(address)
  is: '0x97FcC2Ae862D03143b393e9fA73A32b563d57A6e'
  says: the proxy's owner is the Safe 0x97fcc2ae862d03143b393e9fa73a32b563d57a6e
  for:
  - justification
  - what
- id: threshold
  call: '0x97fcc2ae862d03143b393e9fa73a32b563d57a6e'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two owner signatures to execute a transaction
  for:
  - what
- id: owners
  call: '0x97fcc2ae862d03143b393e9fa73a32b563d57a6e'
  fn: getOwners()(address[])
  is:
  - '0xf2af6345349818f20618c66642575a44fbaf8f69'
  - '0xfb41a4d71570d68393e8ee9e6544dab483cb425f'
  - '0x0b5dbd066aa03742ae0bb25000616435bac0192d'
  - '0x85584b54061b15cb790c7c0d0ea15545731569c0'
  - '0x6b85bc3055d98f88db15aa5903479a445dcac6bf'
  says: the owner Safe has five owners
  for:
  - what
- id: safe-nonce
  call: '0x97fcc2ae862d03143b393e9fa73a32b563d57a6e'
  fn: nonce()(uint256)
  is: 475
  says: the owner Safe has executed 475 transactions
  for:
  - what
- id: event-end
  call: '0xe9883aee5828756216fd7df80eb56bff90f6e7d7'
  fn: eventEndsTS()(uint256)
  is: 1637366400
  says: the event ended at timestamp 1637366400 in November 2021
  for:
  - notes
- id: nft-minter
  call: '0x26231a65ef80706307bbe71f032dc1e5bf28ce43'
  fn: minter()(address)
  is: '0xE9883Aee5828756216FD7DF80eb56Bff90f6E7D7'
  says: the proxy is the Prophets NFT's minter
  for:
  - what
- id: great-8001
  call: '0x26231a65ef80706307bbe71f032dc1e5bf28ce43'
  fn: ownerOf(uint256)(address)
  args:
  - 8001
  is: '0x9D616E9D0B074a4aa1106C68F13F54054ed22382'
  says: Great Prophet 8001 is minted, so the sale has been used
  for:
  - notes
- id: great-8500-open
  call: '0x26231a65ef80706307bbe71f032dc1e5bf28ce43'
  fn: ownerOf(uint256)(address)
  args:
  - 8500
  reverts: true
  says: Great Prophet 8500 does not exist yet, so unminted Great Prophets remain
  for:
  - notes
- id: no-1271
  bytecode: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 selector
  for:
  - action
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector either
  for:
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9883aee, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ProphetsArrivalV3 proxy: mintGreat is onlyOwner and recovers the bidder from the bid with ECDSA,
    then takes WETH from it and mints the Great Prophet; the owner Safe (2-of-5) sends the call, so a bidder whose
    account takes real code cannot buy and cannot vouch first. PQ-21 INFORMATIONAL migration notice, unfixed: no-vouch
    under the lead''s ruling of 2026-12-21 (#4194). The sale is open (event over since 2021, Great Prophet 8500
    unminted, 8001 minted) and the owner Safe can upgrade. Refuter agreed, no objections; no corrections.'
- who: "reader-182"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintGreat is onlyOwner, recovers the bidder with ECDSA (line 156) and reverts on empty; owner Safe 2-of-5 live, event over, 8500 unminted, no ERC-1271; PQ-21 no-vouch."
  claims: "1095acfbeccc9d79ad6bb5c116cc5ae0951190a3c955ea0855a863960e8e8667"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the owner Safe sends mintGreat and earns nothing, so no-vouch stays; the bidder's WETH goes to the treasury; checks ok on node"
  claims: "b4685a2cfb39bed1ac945412fd7e56a6ee130756a004a73609d8292dba1c16e8"
related: []
---

## What happens

The owner submits a signed bid to mintGreat: the recovered bidder pays WETH to the treasury and gets the Great Prophet. The owner is a set party that earns nothing, so a bidder with real code cannot vouch; an EIP-7702 delegation still works. The bidder's funds stay in its wallet.

## Evidence

- [mintGreat](https://etherscan.io/address/0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6#code) is onlyOwner, recovers the bidder with ECDSA, takes WETH from it and mints the Great Prophet.
- [ECDSA.recover](https://etherscan.io/address/0x2db4b49254683efa5c38bc4cfed3ebf53e5a36d6#code) reverts with 'ECDSA: invalid signature' when ecrecover returns no address; the code has no ERC-1271 path.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and keeps EIP-7702 delegations.

## Reviewer notes

### Mechanism

mintGreat (contracts/ProphetsArrival.sol lines 146-166) is onlyOwner and requires block.timestamp > eventEndsTS. It hashes Bid(_bid,_nonce) with this contract's address (line 155), recovers the signer with ECDSA.recover (line 156), requires _bid >= _amount >= getStartingPrice(_id) and the nonce bit free, then transfers _amount WETH from the signer to BABYLON_TREASURY (line 163), mints Great Prophet _id to it (line 164) and marks the nonce (line 165). batchMintGreat (lines 132-144) calls mintGreat under the same gates. ECDSA.tryRecover maps ecrecover's empty answer for an account with real code to InvalidSignature (ECDSA.sol lines 170-173); recover throws it and reverts with 'ECDSA: invalid signature' (line 24), so such a bidder cannot have its bid executed. The owner is the Safe 0x97fcc2ae...7a6e (Safe 1.3.0, 2-of-5, 475 executed transactions); mintGreat sends the bidder's WETH to BABYLON_TREASURY and mints the NFT to the bidder, paying the owner nothing (checks owner-set, pay). Under the owner's sender ruling the owner is a set party that loses nothing if the check fails, so no-vouch stays. _authorizeUpgrade is onlyOwner (line 183), so the owner can upgrade. The proxy is the Prophets NFT's minter; Great Prophet 8001 is minted and 8500 is not.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation's runtime code holds neither 1626ba7e nor 20c13b0b, and the source has no isValidSignature call; a signer with real code has no second path here.
- Ruled out: Unused implementation: the implementation 0x2db4b492...36d6 answers owner() as 0; the proxy's owner is the Safe 0x97fcc2ae...7a6e, it is the NFT's minter and Great Prophet 8001 is minted, so the proxy is the address in use.
- Ruled out: Path closed: mintGreat is open after the event ends: eventEndsTS is 1637366400 (19 November 2021), the block is later, the owner Safe has executed 475 transactions, and Great Prophet 8500 is not minted yet.
- Ruled out: Direct path: mintGreat and batchMintGreat are onlyOwner; mintProphet and batchMintProphet are isEventOpen (closed since November 2021) and mint regular prophets, not Great Prophets.
- Ruled out: Rechecked later: the signature is checked in the same call that transfers the bidder's WETH and mints the NFT; nothing was acted on before the check, so this is not a rechecked signature.
- Stays no-vouch: the owner Safe sends mintGreat and earns nothing; the WETH goes to the treasury (checks owner-set, pay).
- Ruled out: Gas: the source calls Solidity's ecrecover with no gas cap, so no fixed-gas issue; the dossier lists no replay.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the owner sends and earns nothing; stays no-vouch.
