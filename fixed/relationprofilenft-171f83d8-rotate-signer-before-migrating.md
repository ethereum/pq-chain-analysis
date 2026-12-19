---
id: relationprofilenft-171f83d8-rotate-signer-before-migrating
format: 2
title: Name registry minter keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed registrations stop if a minter key's account takes real code; the owner can add a new minter
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x171f83d8e5b9c915b726784871f7f9f205f55365'
  name: RelationProfileNFT
  code: verified
  code_url: https://etherscan.io/address/0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5#code
  proxy_of: '0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5'
  copies: 4
  family: 99c9921cac4eb903cbc0ed5f11b2749b
  upgradeable: 'yes'
  admin: '0x5098ed229bc3f536b66c3679b8b156994677190b'
value:
  usd: 393
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new minter key with setMinter before moving a minter key's account to real code.
evidence_level: source
checks:
- id: sig
  source: '0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5'
  file: contracts/relation/RelationProfileNFT.sol
  line: 60
  has: 'require(_minters[NameServiceLogic.recoverAddress(address(this), msg.sender, name, deadline, _mintCount,
    price, signature)], "NameService: invalid signature");'
  says: the ETH-paid register accepts only a signature whose recovered signer is a stored minter
  for:
  - evidence-1
  - justification
  - what
- id: sig2
  source: '0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5'
  file: contracts/relation/RelationProfileNFT.sol
  line: 69
  has: 'require(_minters[NameServiceLogic.recoverAddress(address(this), msg.sender, name, tokenAddress, deadline,
    _mintCount, price, signature)], "NameService: invalid signature");'
  says: the token-paid register makes the same minter check
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5'
  file: contracts/libraries/NameServiceLogic.sol
  line: 147
  has: return hash.recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - what
- id: setminter
  source: '0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5'
  file: contracts/core/SemanticSBTUpgradeable.sol
  lines:
  - 322
  - 323
  has: function setMinter(address addr, bool _isMinter) external onlyOwner {
  says: the owner can add or remove a minter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x171f83d8e5b9c915b726784871f7f9f205f55365'
  fn: owner()(address)
  args: []
  is: '0x2Ed282Aeb0bf84ca60bCd0CEFeB56eb1a7778cC7'
  says: the owner who can call setMinter
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x2ed282aeb0bf84ca60bcd0cefeb56eb1a7778cc7'
  is: empty
  says: the owner is an account without code, so it can still send setMinter
  for:
  - action
  - justification
- id: minter-signer
  call: '0x171f83d8e5b9c915b726784871f7f9f205f55365'
  fn: minters(address)(bool)
  args:
  - '0x4e19fcd5848934bc58d009ca6e7fb051329cffff'
  is: 'true'
  says: a minter key set at deployment is still a minter at the block
  for:
  - what
- id: minter-signer-code
  code: '0x4e19fcd5848934bc58d009ca6e7fb051329cffff'
  is: empty
  says: that minter key has no code, so it signs today
  for:
  - notes
- id: minter-logs
  logs: '0x171f83d8e5b9c915b726784871f7f9f205f55365'
  topic: '0x1f96bc657d385fd83da973a43f2ad969e6d96b6779b779571a7306db7ca1cd00'
  from: 17159561
  to: 17159571
  count: 2
  says: two minters were set at deployment
  for:
  - notes
- id: paused
  call: '0x171f83d8e5b9c915b726784871f7f9f205f55365'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the signed register path is open at the block
  for:
  - what
- id: direct
  source: '0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5'
  file: contracts/relation/RelationProfileNFT.sol
  line: 53
  has: whenNotPaused onlyMinter returns (uint tokenId)
  says: a minter can also register a name directly, without a signature
  for:
  - notes
- id: withdraw
  source: '0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5'
  file: contracts/relation/RelationProfileNFT.sol
  line: 45
  has: payable(owner()).transfer(address(this).balance);
  says: the ETH held goes to the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x171f83d8e5b9c915b726784871f7f9f205f55365'
  is: '218000000000000000'
  says: the contract holds 0.218 ETH
  for:
  - whose
- id: minter-signer-nonce
  nonce: '0x4e19fcd5848934bc58d009ca6e7fb051329cffff'
  is: 0
  says: that minter key has never sent a transaction
  for:
  - notes
- id: minter-2
  call: '0x171f83d8e5b9c915b726784871f7f9f205f55365'
  fn: minters(address)(bool)
  args:
  - '0xeeeee2c6884e4811af3864552b64372dd953f54b'
  is: 'true'
  says: the other minter set at deployment is still a minter
  for:
  - notes
- id: minter-2-code
  code: '0xeeeee2c6884e4811af3864552b64372dd953f54b'
  is: empty
  says: that minter has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x2ed282aeb0bf84ca60bcd0cefeb56eb1a7778cc7'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-171f83d8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RelationProfileNFT: paid register paths accept an ECDSA signature only from a stored minter key,
    replaceable by the live owner with setMinter; both deploy-time minters still hold the role. Moved from signed-shortcut-lost
    to rotate-signer-before-migrating (PQ-17), INFORMATIONAL; the old note described SyntheticPunks. Refuter agreed
    (a minter''s direct register cannot collect the user''s price).'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Paid register (RelationProfileNFT.sol:60,69) needs an ECDSA-recovered stored minter (NameServiceLogic.sol:147); onlyOwner setMinter (SemanticSBTUpgradeable.sol:322) can add another; owner is a live EOA"
  claims: "6e036370a5d3a8530ad5b1a53528540d3900ea98388eab8df2379236acbecbd3"
related: []
---

## What happens

This name registry lets a user register a name by paying and showing an ECDSA signature from a minter key it stores. A minter key whose account takes real code stops being accepted; an EIP-7702 delegation keeps working. The owner can add another minter.

## Evidence

- [register](https://etherscan.io/address/0xd3b9f44cb5c8b5db3fe60a954bda3126c1c9a8e5#code) accepts a paid registration only if the recovered signer is a stored minter; setMinter (owner only) changes the minters.

## Reviewer notes

### Mechanism

The proxy runs RelationProfileNFT. register(name, deadline, mintCount, price, signature) and its ERC-20 twin (RelationProfileNFT.sol lines 57-73) call the library NameServiceLogic.recoverAddress, which hashes the contract, the caller, the deadline, the mint count, the price and the name, and recovers the signer with OpenZeppelin ECDSA (NameServiceLogic.sol lines 135-163). The result must be in the _minters mapping. setMinter (SemanticSBTUpgradeable.sol lines 322-325) is onlyOwner; the owner at the block is an account with no code that has sent transactions. At deployment two minters were set (SetMinter logs at blocks 17159561 and 17159571): one key that has sent transactions and one that has never sent any, both still minters at the block and both without code. The contract is not paused. A minter can also register a name for anyone directly (register(owner, name, resolve), line 53, onlyMinter), without a signature, so a minter with code keeps that direct path; the user-paid signed path is what is lost. The ETH the contract holds goes to the owner through the public withdraw (line 45).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for minters with code: recoverAddress returns the ECDSA result only and register compares it with the mapping (NameServiceLogic.sol lines 135-163; RelationProfileNFT.sol lines 60 and 69).
- Ruled out: a signed shortcut of the user (the old root issue): the recovered address is the minter's key, not the caller; the caller is only part of the signed message.
- Ruled out: a fixed gas amount: the recovery uses the ECDSA library, which forwards all gas; the dossier lists no replay that fails.
- Ruled out: the full minter set: only the two SetMinter logs of the deployment window were read; later SetMinter calls cannot be listed without a wider log scan, and the card names no key.
- Ruled out: SemanticSBTLogicUpgradeable.recoverSignerFromSignature: no function of this contract calls it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
