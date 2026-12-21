---
id: friendsinhighplaces-92d89652-entry-by-own-signature-only
format: 2
title: FriendsinHighPlaces whitelist mints stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a buyer that moves its account to real code; nothing a buyer already holds is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  name: FriendsinHighPlaces
  code: verified
  code_url: https://etherscan.io/address/0x92d89652181901d3292ba4d8ff423ea18373ce7c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c08b7baac36b73cee8e3c6dffcf7c4e59cb4751'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn buyers that whitelist mints stop for accounts with real code; the owner can reopen a phase without
  the whitelist or gift tokens.
evidence_level: source
checks:
- id: name
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: name()(string)
  is: FriendsinHighPlaces
  says: the collection names itself FriendsinHighPlaces
  for:
  - what
- id: nft
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  line: 10
  has: contract FriendsinHighPlaces is ERC721A, EIP712, Ownable, Payment {
  says: the contract is an ERC721A sale contract
  for:
  - what
- id: sig1
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  line: 93
  has: require(!phase1Whitelist || check(name, signature) == msg.sender, "Signature Invalid");
  says: mintPhase1 requires the recovered signer to equal the caller when the whitelist is on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig2
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  line: 111
  has: require(!phase2Whitelist || check(name, signature) == msg.sender, "Signature Invalid");
  says: mintPhase2 requires the recovered signer to equal the caller when the whitelist is on
  for:
  - justification
  - what
- id: sig3
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  line: 129
  has: require(!phase3Whitelist || check(name, signature) == msg.sender, "Signature Invalid");
  says: mintPhase3 requires the recovered signer to equal the caller when the whitelist is on
  for:
  - justification
  - what
- id: check-fn
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  lines:
  - 219
  - 221
  has: function check(string memory name, bytes memory signature) public view returns (address) {
  says: check returns the recovered address for a name and signature
  for:
  - what
- id: verify
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  lines:
  - 223
  - 226
  has: return ECDSA.recover(digest, signature);
  says: the check recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: hash
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  lines:
  - 228
  - 233
  has: keccak256("Web3Struct(string name)")
  says: the signed message is an EIP-712 struct holding a caller-chosen name
  for:
  - evidence-2
- id: ecrec
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: zero
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: ECDSA.sol
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: throw
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when the recovery returns nothing
  for:
  - evidence-2
  - justification
  - what
- id: sig-call
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: check(string,bytes)(address)
  args:
  - hello
  - '0xb6d76cc4e23a8747c0a28fb414b18bb2485279f5db62ae70218977888556294f73585b80520bd7994f6ca038be9d16d38d7a4787b576e33af6c0c576f523b9cc1b'
  is: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  says: a valid signature over hello recovers to its signer
  for:
  - what
- id: whitelist-on-ok
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: mintPhase1(uint256,string,bytes)
  args:
  - 1
  - hello
  - '0xb6d76cc4e23a8747c0a28fb414b18bb2485279f5db62ae70218977888556294f73585b80520bd7994f6ca038be9d16d38d7a4787b576e33af6c0c576f523b9cc1b'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  override:
    '0x92d89652181901d3292ba4d8ff423ea18373ce7c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000100000101'
  reverts_with: ETH input is wrong
  says: with the phase and whitelist on, the signer's own signature passes and the call stops at the payment check
  for:
  - what
- id: whitelist-on-other
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: mintPhase1(uint256,string,bytes)
  args:
  - 1
  - hello
  - '0xb6d76cc4e23a8747c0a28fb414b18bb2485279f5db62ae70218977888556294f73585b80520bd7994f6ca038be9d16d38d7a4787b576e33af6c0c576f523b9cc1b'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0x92d89652181901d3292ba4d8ff423ea18373ce7c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000100000101'
  reverts_with: Signature Invalid
  says: the same signature from another caller fails the signature check
  for:
  - what
- id: whitelist-off
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: mintPhase1(uint256,string,bytes)
  args:
  - 1
  - hello
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0x92d89652181901d3292ba4d8ff423ea18373ce7c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000100'
  reverts_with: ETH input is wrong
  says: with the whitelist off, the same mint needs no signature and stops at the payment check
  for:
  - action
- id: phase1-closed
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: mintPhase1(uint256,string,bytes)
  args:
  - 1
  - hello
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Public sale is not active
  says: phase 1 is off at the block
  for:
  - evidence-3
  - what
- id: genesis-sold-out
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: mintGenesis(uint256)
  args:
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: This phase is sold out
  says: the genesis mint is sold out at the block
  for:
  - what
- id: flags
  storage: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  slot: '0xd'
  is: 1
  says: 'slot 13 holds 1: genesis sale on, all three phases and whitelists off'
  for:
  - evidence-3
  - what
- id: genesis-supply
  storage: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  slot: '0x12'
  is: 100
  says: the genesis supply cap is 100
  for:
  - what
- id: phase1-supply
  storage: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  slot: '0x13'
  is: 300
  says: the phase 1 supply cap is 300
  for:
  - notes
- id: total-genesis
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: totalGenesis()(uint256)
  is: 100
  says: 100 genesis tokens are minted at the block
  for:
  - what
- id: total-phase1
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: totalPhase1()(uint256)
  is: 0
  says: no phase 1 tokens are minted at the block
  for:
  - what
- id: total-supply
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: totalSupply()(uint256)
  is: 100
  says: 100 tokens exist at the block
  for:
  - notes
- id: max-supply
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: maxSupply()(uint256)
  is: 1000
  says: the supply cap is 1,000
  for:
  - notes
- id: owner
  call: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: owner()(address)
  is: '0x1c08b7baac36b73cee8e3c6dffcf7c4e59cb4751'
  says: the owner at the block is 0x1c08b7baac36b73cee8e3c6dffcf7c4e59cb4751
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x1c08b7baac36b73cee8e3c6dffcf7c4e59cb4751'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x1c08b7baac36b73cee8e3c6dffcf7c4e59cb4751'
  is: 17
  says: the owner has sent 17 transactions; it is a live key
  for:
  - evidence-3
  - what
- id: set-phase
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  lines:
  - 260
  - 271
  has: function setPhase1(bool _status) public onlyOwner {
  says: the owner opens or closes the phases with setGenesis and setPhase1..3
  for:
  - action
  - evidence-3
  - what
- id: set-whitelist
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  lines:
  - 273
  - 282
  has: function setPhase1Whitelist(bool _status) public onlyOwner {
  says: the owner switches each phase's whitelist with setPhase1Whitelist..3
  for:
  - action
  - evidence-3
  - what
- id: onlyowner
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: Ownable.sol
  lines:
  - 40
  - 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner can call the onlyOwner functions
  for:
  - action
  - what
- id: gift
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  line: 156
  has: function giftPhase1(uint256 _tokenAmount, address addr) public onlyOwner {
  says: the owner can mint phase tokens to a chosen address with no signature
  for:
  - action
- id: withdraw
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  line: 315
  has: function withdraw() public payable onlyOwner {
  says: the owner withdraws the contract's ETH without a signature
  for:
  - notes
- id: release
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: Payment.sol
  line: 102
  has: function release(address payable account) public virtual {
  says: the payment splitter pays a payee's share without a signature
  for:
  - notes
- id: txorigin
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  line: 101
  has: require(tx.origin == msg.sender); //stop contract buying
  says: each mint requires the caller to be the transaction origin
  for:
  - action
- id: no-1271
  bytecode: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: addr-code
  code: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  is: contract
  bytes: 21560
  says: '21,560 bytes of code: a contract, not an EIP-7702 delegation'
  for:
  - notes
- id: no-proxy
  storage: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account's own code vouch for one signature in the transaction that uses it
  for:
  - notes
- id: mint1-body
  source: '0x92d89652181901d3292ba4d8ff423ea18373ce7c'
  file: FriendsinHighPlaces.sol
  lines:
  - 91
  - 107
  has: _safeMint(msg.sender, s + i, "");
  says: mintPhase1 mints new tokens to the caller and moves no existing tokens
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: reader-166, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-166, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Re-rated from LOW PQ-20 to INFORMATIONAL PQ-21 (candidate): 0x92d89652 is FriendsinHighPlaces, a
    verified ERC721A NFT sale contract, not account logic. mintPhase1-3 require check(name, signature) == msg.sender
    when the phase''s whitelist is on; all three phases and whitelists are off at the block (genesis is sold out)
    and the owner can reopen a phase and whitelist, so entry by signature has no direct equivalent now; a buyer
    whose account takes real code loses those whitelisted mints. Under the amended text the buyer sends the transaction
    and its own account can vouch, so no unfixed. Card friendsinhighplaces-92d89652-entry-by-own-signature-only;
    refuter agreed.'
- who: "reader-166"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's pattern, signed whitelist mint checks, dormant phase flags, owner controls, balances and amended-text coverage hold on the re-run checks."
  claims: "b3cafce18d19907bc90bb20c30dffbd6786e3b964b0c423cd142f745abd44bad"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's pattern, signed whitelist mint checks, dormant phase flags, owner controls, balances and amended-text coverage hold on the re-run checks."
  claims: "b3cafce18d19907bc90bb20c30dffbd6786e3b964b0c423cd142f745abd44bad"
related: []
---

## What happens

FriendsinHighPlaces sells NFTs in phases; a whitelisted mint needs the caller's own signature. A buyer whose account takes real code cannot mint then; an EIP-7702 delegation keeps working. At the block genesis is sold out and the other phases are off; the owner can reopen a phase and its whitelist.

## Evidence

- [mintPhase1](https://etherscan.io/address/0x92d89652181901d3292ba4d8ff423ea18373ce7c#code) requires the recovered signer to equal the caller while the phase's whitelist is on.
- [check](https://etherscan.io/address/0x92d89652181901d3292ba4d8ff423ea18373ce7c#code) recovers the signer with ECDSA from an EIP-712 struct; an empty recovery reverts.
- The [owner](https://etherscan.io/address/0x1c08b7baac36b73cee8e3c6dffcf7c4e59cb4751) has no code and can reopen a phase and its whitelist; the three public phases are off at the block.

## Reviewer notes

### Mechanism

FriendsinHighPlaces is an ERC721A NFT sale contract. mintPhase1 (FriendsinHighPlaces.sol 91-107) requires check(name, signature) == msg.sender while phase1Whitelist is on (93); mintPhase2 (109-125) and mintPhase3 (127-143) do the same at 111 and 129 and mint to the caller (103). check (219-221) calls _verify (223-226), which hashes a caller-chosen name as Web3Struct(string name) (228-233) and calls ECDSA.recover; recover calls ecrecover (ECDSA.sol 169) and reverts 'ECDSA: invalid signature' when the recovery returns address(0) (170-172, 26-27). Under EIP-8151 ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers. mintGenesis (74-89) needs no signature but is sold out at the block (totalGenesis 100 = genesisSupply 100). Phases 1-3 and their whitelists are off at the block (slot 13 = 1); the owner, an EOA with nonce 17 and no code, can open a phase and its whitelist (setPhase1..3, setPhase1Whitelist..3, 263-282, onlyOwner). With a whitelist off the same mint needs no signature (override check). Each mint requires tx.origin == msg.sender (101). No ERC-1271 selector exists. The contract holds 0 ETH; withdraw (315-318) and Payment.release (Payment.sol 102) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old root issue (account logic that accepts only its own key): this is an ERC721A NFT sale; the recovered address is compared with msg.sender, not the address the code runs at.
- Ruled out: an ERC-1271 path: the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and _verify calls ECDSA.recover directly.
- Ruled out: a stored or fixed signer: check recovers the signer of a caller-chosen name and compares it with msg.sender.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin and forwards the remaining gas; the dossier lists no replay.
- Ruled out: a direct path at the block: mintGenesis needs no signature but is sold out, and phases 1-3 are off; the owner can open a phase with the whitelist off (no signature).
- Ruled out: a path closed for good: the owner is an account without code (nonce 17) and setPhase1..3 and setPhase1Whitelist..3 are onlyOwner, so a whitelist phase can be reopened.
- Ruled out: funds at stake: the contract holds 0 ETH at the block; withdraw (onlyOwner) and Payment.release need no signature.
- Ruled out: an implementation not in use: this address is a plain contract set up by its constructor (name, symbol, 100 tokens minted), not a proxy; the EIP-1967 slot is empty, no upgrade exists, and no other address runs its code.
- Ruled out: the amended text: the buyer sends the transaction and its own account is the signer, so its code can vouch; not unfixed; impact liveness, covered and goes to fixed/ by the sweep.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
