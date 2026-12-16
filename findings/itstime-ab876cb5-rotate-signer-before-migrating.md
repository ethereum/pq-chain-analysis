---
id: itstime-ab876cb5-rotate-signer-before-migrating
format: 2
title: Whitelist mint stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code; the owner can transfer ownership
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  name: ItsTime
  code: verified
  code_url: https://etherscan.io/address/0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1fef21909b212b0ff78e9a79e40ce49d29679d55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new account before the current owner's account takes real code.
evidence_level: source
checks:
- id: collection
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: contracts/time.sol
  line: 39
  has: contract ItsTime is Ownable, ERC721A, ReentrancyGuard {
  says: ItsTime is an ERC-721 (ERC721A) collection
  for:
  - what
- id: mint
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: contracts/time.sol
  lines:
  - 86
  - 90
  has: require(isValidProof(_msgSender(), proof), "User has no valid proof");
  says: mintWhitelist requires a valid proof for the caller and mints one token
  for:
  - evidence-1
  - what
- id: proof
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: contracts/time.sol
  lines:
  - 133
  - 136
  has: return owner() == data.toEthSignedMessageHash().recover(proof);
  says: isValidProof recovers the proof with ECDSA and compares it with owner()
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-empty
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 156
  - 160
  has: if (signer == address(0)) {
  says: an empty ecrecover result is returned as InvalidSignature
  for:
  - evidence-1
  - what
- id: ecdsa-revert
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when ecrecover returns no address
  for:
  - what
- id: rotate
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 69
  - 72
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership lets the current owner replace the owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ruler
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: contracts/time.sol
  lines:
  - 56
  - 58
  has: function addTimeRuler(address a) public onlyOwner {
  says: the owner can make any address a time ruler
  for:
  - what
- id: burn
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: contracts/time.sol
  lines:
  - 96
  - 99
  has: function burnFromTime(uint256 tokenId) public onlyTimeRulers {
  says: a time ruler can burn an existing token, lowering totalSupply
  for:
  - what
- id: compliance
  source: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  file: contracts/time.sol
  lines:
  - 69
  - 73
  has: require(totalSupply() + _mintAmount <= maxSupply, 'Max supply exceeded!');
  says: mintCompliance rejects a mint once totalSupply plus the amount exceeds maxSupply
  for:
  - evidence-3
  - what
- id: supply
  call: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: totalSupply()(uint256)
  is: 4444
  says: all 4,444 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: max
  call: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: maxSupply()(uint256)
  is: 4444
  says: the collection cap is 4,444 tokens
  for:
  - evidence-3
  - what
- id: dormant
  call: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: mintWhitelist(bytes)
  args:
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Max supply exceeded!
  says: calling mintWhitelist at the block reverts at the supply cap
  for:
  - evidence-3
  - what
- id: owner
  call: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: owner()(address)
  is: '0x1fef21909b212b0ff78e9a79e40ce49d29679d55'
  says: the owner whose signature a whitelist proof must recover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x1fef21909b212b0ff78e9a79e40ce49d29679d55'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x1fef21909b212b0ff78e9a79e40ce49d29679d55'
  is: 16
  says: the owner has sent 16 transactions, so its key is live
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271-legacy
  bytecode: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  has: '0x20c13b0b'
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: sel-rotate
  selector: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: transferOwnership(address)
  says: transferOwnership is in the compiled runtime code
  for:
  - notes
- id: sel-ruler
  selector: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: addTimeRuler(address)
  says: addTimeRuler is in the compiled runtime code
  for:
  - notes
- id: sel-burn
  selector: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: burnFromTime(uint256)
  says: burnFromTime is in the compiled runtime code
  for:
  - notes
- id: paused
  call: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: paused()(bool)
  is: false
  says: paused reads false at the block
  for:
  - notes
- id: wl-flag
  call: '0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660'
  fn: whitelistMintEnabled()(bool)
  is: false
  says: whitelistMintEnabled reads false at the block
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
- who: r-ab876cb5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): Itstime verifies whitelist proofs with ECDSA.recover
    against the contract owner, with no ERC-1271 path; ownership can be transferred with transferOwnership. At block
    26,438,999 all 4,444 tokens are minted (totalSupply = maxSupply), so the whitelist mint is dormant (reverts
    at the supply cap) but reopenable by the live owner (no code, nonce 16) via addTimeRuler and burnFromTime; a
    signer account taking real code stops recovering until ownership moves, a 7702 delegation keeps working. Refuter
    agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: whitelist proofs recover ECDSA against owner(), transferOwnership rotates the owner, totalSupply equals maxSupply so mintWhitelist is dormant but the owner can reopen by burning; no ERC-1271."
  claims: "236243f22d2bd44b9fd7a18d49b07d9d220ff54f73e1bbc9ffb1937f952f6ecf"
related: []
---

## What happens

ItsTime is an ERC-721 collection; whitelist mint takes an owner-signed proof. If the owner's account takes real code, proofs fail until ownership moves; 7702 delegations still work. All 4,444 tokens are minted, so the whitelist mint is dormant; the owner can add a time ruler and burn one to reopen.

## Evidence

- The [verified source](https://etherscan.io/address/0xab876cb5fb3c0661e9e5b9ae9ce8842ad28e5660#code) checks whitelist proofs by recovering the signer with ECDSA and comparing it with owner().
- The [owner](https://etherscan.io/address/0x1fef21909b212b0ff78e9a79e40ce49d29679d55) is an account without code that transferOwnership can replace.
- At this [block](https://etherscan.io/block/26438999) all 4,444 tokens are minted, so the whitelist mint reverts with "Max supply exceeded!"

## Reviewer notes

### Mechanism

mintWhitelist (contracts/time.sol, lines 86-90) requires mintCompliance(1) and isValidProof(_msgSender(), proof). mintCompliance (lines 69-73) requires totalSupply() + 1 <= maxSupply. isValidProof (lines 133-136) hashes the caller's address with keccak256(abi.encodePacked(a)), recovers the signer from the proof with OpenZeppelin ECDSA.recover and compares it with owner(). OpenZeppelin ECDSA returns InvalidSignature when ecrecover gives no address, and recover reverts (ECDSA.sol lines 156-160 and 27); under EIP-8151 that happens once the owner's account has real code. owner() is Ownable's stored _owner, replaceable by transferOwnership (Ownable.sol lines 69-72, onlyOwner). At block 26,438,999 totalSupply() and maxSupply() are both 4,444, so mintWhitelist reverts with 'Max supply exceeded!' and the signed path is dormant. The owner, an account without code with nonce 16, can add a time ruler (addTimeRuler, lines 56-58) and burn a token (burnFromTime, lines 96-99) to lower totalSupply below the cap and reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the owner: neither ERC-1271 selector is in the runtime code, and isValidProof compares the ECDSA-recovered address with owner() (lines 133-136).
- Ruled out: a closed path: mintWhitelist reverts at the block because totalSupply equals maxSupply, but addTimeRuler (onlyOwner) and burnFromTime (onlyTimeRulers) can burn a token and lower totalSupply, and the owner is an account without code with nonce 16.
- Ruled out: a break with nobody migrating: the recovery is a normal ecrecover through OpenZeppelin ECDSA with no gas cap, so no fixed-gas issue; the dossier lists no replays and no recoveries for this address.
- Ruled out: not a proxy or an unused implementation: this address is a deployed collection with 4,444 tokens minted (totalSupply 4444).
- Ruled out: a direct path for the same act: mint(uint256) (line 81) is payable and costs 0.0033 ETH per token, not a free whitelist mint; the cap is reached anyway.
- Ruled out: a later re-check of the signature: isValidProof is called inside mintWhitelist in the same call, not after another party acted.
- Ruled out: the whitelistMintEnabled flag is false at the block and paused is false, but mintWhitelist reads neither flag; its gate is mintCompliance(1), which fails at the cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
