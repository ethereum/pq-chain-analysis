---
id: cosmicgearsbyfrankmullerimpl-ae03a166-rotate-signer-before-migrating
format: 2
title: Cosmic Gears signed mints stop if a minting signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer key moves to real code; the owner can register a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae03a16647824a4d80186c8c1837a3888ac17966'
  name: CosmicGearsbyFrankMullerImpl
  code: verified
  code_url: https://etherscan.io/address/0x774ea6eaab1bd2ed8885c655907929fe0b5a738d#code
  proxy_of: '0x774ea6eaab1bd2ed8885c655907929fe0b5a738d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x994899087b2d35da8493129d7269d2b90c2b6a2a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a new signer key with editMinter, and re-sign open mint approvals, before moving a signer key's
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x774ea6eaab1bd2ed8885c655907929fe0b5a738d'
  file: src/CosmicGearsbyFrankMullerImpl.sol
  line: 81
  has: address signer = msgForSign.recover(_signature);
  says: mintFromShadow recovers the signer of the mint request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: type2
  source: '0x774ea6eaab1bd2ed8885c655907929fe0b5a738d'
  file: src/CosmicGearsbyFrankMullerImpl.sol
  lines:
  - 83
  - 84
  has: if(m.minterType != 2) revert notMinter();
  says: the recovered address counts only if it is stored as a minter of type 2
  for:
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0x774ea6eaab1bd2ed8885c655907929fe0b5a738d'
  file: src/CosmicGearsbyFrankMullerImpl.sol
  line: 89
  has: _mint(msg.sender, _id);
  says: the signed mint gives the token to the caller
  for:
  - what
  - whose
- id: precompile
  source: '0x774ea6eaab1bd2ed8885c655907929fe0b5a738d'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: edit
  source: '0x774ea6eaab1bd2ed8885c655907929fe0b5a738d'
  file: src/CosmicGearsbyFrankMullerImpl.sol
  lines:
  - 92
  - 96
  has: function editMinter(address _minter, uint256 _minterType, uint256 _cap, uint256 _startId) external onlyOwner
    {
  says: the owner can set any address's minter type, cap and start id
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xae03a16647824a4d80186c8c1837a3888ac17966'
  fn: owner()(address)
  is: '0x994899087b2d35da8493129d7269d2b90c2b6a2a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x994899087b2d35da8493129d7269d2b90c2b6a2a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x994899087b2d35da8493129d7269d2b90c2b6a2a'
  is: 14
  says: the owner has sent 14 transactions, a live key
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xae03a16647824a4d80186c8c1837a3888ac17966'
  fn: totalSupply()(uint256)
  is: 144
  says: 144 tokens exist at the block
  for:
  - whose
- id: ownerminter
  call: '0xae03a16647824a4d80186c8c1837a3888ac17966'
  fn: minters(address)(uint256,uint256,uint256,uint256)
  args:
  - '0x994899087b2d35da8493129d7269d2b90c2b6a2a'
  is:
  - 0
  - 0
  - 0
  - 0
  says: the owner itself is not registered as a minter
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae03a16647824a4d80186c8c1837a3888ac17966'
  is: 0
  says: the proxy holds no ETH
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
- who: r-ae03a166, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Cosmic Gears (verified implementation): signed mints need a type-2 minter''s ECDSA signature (no
    ERC-1271); the live owner (no code, 14 txs) can register a new signer with editMinter: moved to rotate-signer-before-migrating.
    The refuter found the current signer 0x88f95d75 stored as a type-2 minter at the block, so the path is open
    (253 of 2000 minted). Candidate (signer listing needs logs). PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Cosmic Gears (verified implementation): signed mints need a type-2 minter's ECDSA signature (no ERC-1271); the live owner (no code, 14 txs) can register a new signer with editMinter: moved to rotat..."
  claims: "817db4daec6a57f472b3aa0194159be1ef6f38ed4a17d30cd884a9e0a85fb1b6"
related: []
---

## What happens

This NFT collection lets a caller mint a token when a stored signer key, registered by the owner, signed the request with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, an account without code, can register another signer.

## Evidence

- [mintFromShadow](https://etherscan.io/address/0x774ea6eaab1bd2ed8885c655907929fe0b5a738d#code) recovers the signer with ECDSA and accepts it only if the owner registered it as a signed-mint minter.
- [editMinter](https://etherscan.io/address/0x774ea6eaab1bd2ed8885c655907929fe0b5a738d#code) lets the [owner](https://etherscan.io/address/0x994899087b2d35da8493129d7269d2b90c2b6a2a) set any address's minter type, cap and start id.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to CosmicGearsbyFrankMullerImpl (UUPS, upgrade restricted to the owner). mintFromShadow (lines 71-90) hashes msg.sender, the contract, the chain id, a one-time pid and the token id, recovers the signer with OpenZeppelin ECDSA.recover (line 81, which calls the ecrecover precompile, ECDSA.sol line 142), and requires minters[signer].minterType == 2, the signer's cap not reached and the id not below its startId; it then mints the id to msg.sender. editMinter (lines 92-97, onlyOwner) sets minterType, cap and startId of any address, so the owner can register a new signer key or retire an old one. onlyOwner checks msg.sender only, so the owner can still call it after its own account takes real code. At the block the owner is an account without code that has sent 14 transactions, and 144 tokens exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old root issue): the signer is not fixed until an upgrade; editMinter, callable by the live owner, sets which addresses are signed-mint minters (lines 92-97).
- Ruled out: an ERC-1271 path for signers with code: mintFromShadow has none; the recovered address is only looked up in minters.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover builtin (ECDSA.sol line 142), which forwards the remaining gas.
- Ruled out: a signature another party relies on (rated issue): an unused approval only lets its holder mint a new token, and the owner can withdraw it by setting that signer's minter type to another value with editMinter, so nothing someone already holds is lost.
- Ruled out: path closed: the contract has no pause, the owner is live (nonce 14), and the owner's own entry is not a signed-mint minter (minters(owner) is all zero), so the signer is another address.
- Ruled out: a direct path: mint (lines 62-69) lets a type-1 minter mint by direct call without a signature; the owner can register one with editMinter.
- Ruled out: value: the proxy holds no ETH; withdrawETH uses a 2,300-gas transfer to the owner, but there is nothing to withdraw.
- Ruled out: copies: the dossier lists none; this proxy is initialized and in use on its own (144 tokens exist).

### Questions

- editMinter emits no event, so the signed-mint signer keys (minters with minterType 2) cannot be listed from state: which addresses hold minterType 2 at the block, and are any of them able to mint (minted below cap)? Mint transactions calling mintFromShadow (selector of mintFromShadow(uint256,bytes,uint256)) would show the recovered signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
