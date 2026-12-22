---
id: seekersfounder-79752909-signed-shortcut-lost
format: 2
title: SeekersFounder holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only signed relayed calls of a holder that moves to real code stop; the same calls made directly
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x797529090e03c9410a450270ef1053333d553e66'
  name: SeekersFounder
  code: verified
  code_url: https://etherscan.io/address/0x797529090e03c9410a450270ef1053333d553e66#code
  copies: 1
  upgradeable: 'no'
  admin: '0x906af7bd8a78f9041df5f0cf4e265d575bcdd113'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that signed relayed calls stop once their account takes real code, and that direct calls keep
  working.
evidence_level: source
checks:
- id: relay-entry
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1006
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public and carries no pause or flag modifier
  for:
  - what
- id: verify-call
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1014
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction checks the signature against the user named in the call
  for:
  - evidence-1
  - what
- id: user-cmp
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1065
  has: signer ==
  says: verify compares the named user with the recovered address
  for:
  - evidence-1
  - justification
- id: ecr
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1066
  has: ecrecover(
  says: the signer is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1029
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender-direct
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1103
  has: sender = payable(msg.sender);
  says: on a direct call the acting account is the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender-override
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1897
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is the meta-transaction sender resolution
  for:
  - evidence-2
  - what
- id: transfer-sender
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1505
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises by _msgSender, so a holder can call it directly
  for:
  - evidence-2
- id: no-pause-transfer
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 2235
  has: ) internal override {
  says: the transfer hook carries no pause modifier
  for:
  - what
- id: mint-guards
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 2182
  has: whenNotPaused publicMintIsActive
  says: public minting needs the contract unpaused and its flag on
  for:
  - notes
- id: vip-guards
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 2171
  has: whenNotPaused vipListMintIsActive isVipListed
  says: VIP minting needs the contract unpaused, its flag on and a listed caller
  for:
  - notes
- id: link-guards
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 2014
  has: whenNotPaused linkToFlowIsActive
  says: linkToFlow needs the contract unpaused and its flag on
  for:
  - notes
- id: burn-guards
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 2028
  has: whenNotPaused burnToFlowIsActive
  says: burnToFlow needs the contract unpaused and its flag on
  for:
  - notes
- id: unpause
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 2243
  has: function unpause() public onlyOwner {
  says: the owner can lift the pause
  for:
  - notes
- id: activate-public
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 2096
  has: function activatePublicMint() public onlyOwner {
  says: the owner can turn public minting on
  for:
  - notes
- id: domain-init
  source: '0x797529090e03c9410a450270ef1053333d553e66'
  file: SeekersFounder.sol
  line: 1830
  has: _initializeEIP712(_name);
  says: the constructor sets the EIP-712 domain the relay signs against
  for:
  - notes
- id: owner
  call: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: owner()(address)
  args: []
  is: '0x906af7bd8a78f9041df5f0cf4e265d575bcdd113'
  says: the owner, who can unpause and set the flags, is a nonzero account
  for:
  - notes
- id: paused
  call: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: flag-vip
  call: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: vipListMintActive()(bool)
  args: []
  is: false
  says: VIP minting is off at the block
  for:
  - what
- id: flag-public
  call: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: publicMintActive()(bool)
  args: []
  is: false
  says: public minting is off at the block
  for:
  - what
- id: flag-link
  call: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: linkToFlowActive()(bool)
  args: []
  is: false
  says: linkToFlow is off at the block
  for:
  - what
- id: flag-burn
  call: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: burnToFlowActive()(bool)
  args: []
  is: false
  says: burnToFlow is off at the block
  for:
  - what
- id: minted
  call: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: totalSupply()(uint256)
  args: []
  is: 83
  says: 83 tokens have been minted, so holders have something to relay
  for:
  - what
- id: relay-sel
  selector: '0x797529090e03c9410a450270ef1053333d553e66'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the runtime code dispatches executeMetaTransaction (0x0c53c51c)
  for:
  - what
- id: no-1271
  bytecode: '0x797529090e03c9410a450270ef1053333d553e66'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - action
  - what
- id: no-1271-shifted
  bytecode: '0x797529090e03c9410a450270ef1053333d553e66'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-79752909, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SeekersFounder''s executeMetaTransaction
    checks ECDSA only against the user named in the call; the same calls stay open directly. Live: the relay has
    no guard and transfers no pause, with 83 tokens minted. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (SeekersFounder.sol:1062-1071) requires ecrecover to equal the named user; ContextMixin.msgSender (1092-1104) gives the caller directly; paused and all four flags read false"
  claims: "a02b8c52d99fc20647bbdcbc982b63c4b20274b5ab9eb95e4b9cc25758c68e2c"
related: []
---

## What happens

SeekersFounder, an NFT collection, runs a call a holder signed with ECDSA and a relayer sent. A holder whose account takes real code loses that path; an EIP-7702 delegation keeps working, as do direct calls. The relay is live; minting and the Flow link and burn are off.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x797529090e03c9410a450270ef1053333d553e66#code) recovers the signer with ecrecover and runs the call only if it is the user named in it.
- [_msgSender](https://etherscan.io/address/0x797529090e03c9410a450270ef1053333d553e66#code) returns the caller on a direct call, so relayed functions like transferFrom are open to the holder directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1000-1034) builds a MetaTransaction from the user's nonce, calls verify (1014), which requires the named user to be nonzero (1063) and to equal ecrecover of the EIP-712 hash (1064-1071), raises the nonce and calls the contract itself with the user's address appended (1028-1029). _msgSender is overridden (1891-1898) to read that appended address when the caller is the contract itself, and the caller otherwise (1092-1104). The EIP-712 domain is set in the constructor (1830). The relay has no modifier; transfers have no pause (_beforeTokenTransfer, 2231-2237). Relayed mints also need the contract unpaused and a mint flag on (2171, 2182) and relayed linkToFlow and burnToFlow their flags (2014, 2028); the self-call forwards no ETH. At the block the contract is not paused and all four flags are off, so relayed minting, linking and burning are dormant; the owner (a nonzero account) can reopen them with unpause and the activate functions (2243, 2082-2133).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature, and the runtime code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: PQ-17: the recovered address is compared with the user named in the call (1065), not a stored key.
- Ruled out: a function only the relay reaches: every relayed function reads _msgSender, which is the caller on a direct call (1103).
- Ruled out: not in use: the contract is deployed with a constructor (1935-1943) and holds its own state; it is no proxy's implementation.
- Ruled out: withdraw pays the owner with a 2,300-gas transfer (2218): not a recovery, so not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
