---
id: erc1155nontransferable-bad188ec-signed-shortcut-lost
format: 2
title: Boson token owner whose account takes real code loses relayed admin calls
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the relayed path if its account takes real code; direct admin calls still work.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  name: ERC1155NonTransferable
  code: verified
  code_url: https://etherscan.io/address/0xbad188ec8b4e168df2a39c462a7293955ef04bf8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x382c3b0d2a7ec72057cbb4ac6fb754780fe6cbc6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call mint, burn, pause, unpause and setUri directly before the owner account takes real code.
evidence_level: source
checks:
- id: boson
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/MetaTransactionReceiver.sol
  line: 45
  has: abi.encodePacked("boson:"
  says: 'the relayed call hashes its payload under a boson: prefix'
  for:
  - what
- id: token
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  lines:
  - 10
  - 17
  has: Non transferable token contract, implementing ERC-1155
  says: the contract is a non-transferable ERC-1155 token
  for:
  - evidence-2
  - what
- id: meta-external
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/MetaTransactionReceiver.sol
  lines:
  - 32
  - 36
  has: function executeMetaTransaction(
  says: executeMetaTransaction is external and takes a nonce, data and signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: is-valid
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/MetaTransactionReceiver.sol
  line: 74
  has: address from = _hashedData.recover(_signature);
  says: the signature is recovered with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: signer-zero
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a failed recovery makes ECDSA.recover revert
  for:
  - justification
  - what
- id: owner-match
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/MetaTransactionReceiver.sol
  line: 75
  has: require(owner() == from, "METATX_UNAUTHORIZED");
  says: the recovered address must equal the contract's owner
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/MetaTransactionReceiver.sol
  line: 57
  has: address(this).call(_data);
  says: the contract calls itself with the signed data
  for:
  - evidence-1
  - what
- id: msg-sender
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  lines:
  - 145
  - 147
  has: 'return msg.sender == address(this) ? payable(owner()) : msg.sender;'
  says: a call from the contract itself reports the owner as sender
  for:
  - evidence-2
  - what
- id: owner-or-self
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/MetaTransactionReceiver.sol
  line: 24
  has: require(msg.sender == owner() || msg.sender == address(this), "UNAUTHORIZED_O_SELF");
  says: the owner or the contract itself passes the admin check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  line: 41
  has: ) external override onlyOwnerOrSelf {
  says: mint is restricted to the owner or the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  line: 73
  has: ) external override onlyOwnerOrSelf {
  says: burn is restricted to the owner or the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  line: 120
  has: function pause() external override onlyOwnerOrSelf {
  says: pause is restricted to the owner or the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  line: 127
  has: function unpause() external override onlyOwnerOrSelf {
  says: unpause is restricted to the owner or the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-uri
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  line: 135
  has: function setUri(string memory _newUri) external onlyOwnerOrSelf {
  says: setUri is restricted to the owner or the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: non-transferable
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/ERC1155NonTransferable.sol
  lines:
  - 108
  - 112
  has: 'ERC1155NonTransferable: Tokens are non transferable'
  says: the transfer hook reverts when sender and recipient are both non-zero
  for:
  - evidence-2
- id: paused
  call: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  fn: paused()(bool)
  is: true
  says: paused() returns true at the block
  for:
  - what
- id: owner
  call: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  fn: owner()(address)
  is: '0x382c3b0d2a7ec72057cbb4ac6fb754780fe6cbc6'
  says: the contract's owner is 0x382c3b0d2a7ec72057cbb4ac6fb754780fe6cbc6
  for:
  - action
  - evidence-3
  - what
- id: owner-eoa
  code: '0x382c3b0d2a7ec72057cbb4ac6fb754780fe6cbc6'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x382c3b0d2a7ec72057cbb4ac6fb754780fe6cbc6'
  is: 4
  says: the owner account has sent 4 transactions
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: no-1271-legacy
  bytecode: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-3
- id: ownable-sender
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: Ownable's onlyOwner compares the owner with _msgSender()
  for:
  - notes
- id: transfer-ownership
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 63
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can replace itself directly with transferOwnership
  for:
  - notes
- id: code
  code: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  is: contract
  bytes: 13352
  says: the address has 13,352 bytes of code at the block
  for:
  - notes
- id: meta-open
  source: '0xbad188ec8b4e168df2a39c462a7293955ef04bf8'
  file: contracts/MetaTransactionReceiver.sol
  lines:
  - 32
  - 61
  has: ) external {
  says: executeMetaTransaction is external with no caller modifier; its body checks only the nonce and the owner's
    signature
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bad188ec, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is marked Fixed by: vouch, and the card''s own sentences show the signer (owner)
    loses the relayed path while someone other than the signer (a relayer) sends the checking call, so the card
    needs `unfixed: no-vouch`; without it the card is judged as covered and goes to fixed/.; what-2: the card should
    say why a vouch does not help: the relayer sends executeMetaTransaction and the owner''s account code cannot
    run first to vouch (the same reason as unfixed: no-vouch). (the card was edited after this answer)'
- who: reader-187, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-19 INFORMATIONAL migration notice, covered by the amended text (no unfixed): Boson''s
    ERC-1155 token recovers the owner''s ECDSA signature in executeMetaTransaction and direct mint, burn, pause,
    unpause and setUri calls stay open. Refuter objection resolved by the reader: the lead''s 00:40 ruling holds
    no-vouch only where someone else sends the checking call; executeMetaTransaction is external with no caller
    modifier (MetaTransactionReceiver.sol lines 32-61), so the owner can send it itself and its account code can
    run first to vouch. Added the meta-open check, the sentence to what and the ruled-out line; draft resubmitted
    --correct (ACCEPTED) and checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: executeMetaTransaction is external with no caller modifier and checks only the nonce and the owner's ECDSA signature, then self-calls the contract where _msgSender reports the owner; direct mint, burn, pause, unpause and setUri calls accept the owner directly; the owner can send the relayed call itself so its account can vouch, and no ERC-1271 path exists; no other card covers this contract."
  claims: "26f0104a486773a87b39a7f59ff98b535908e95cc251d413cd286bf23b36f96d"
related: []
---

## What happens

Boson's ERC-1155 token lets its owner mint, burn, pause, unpause and set the URI directly or by relay. An owner whose account takes real code loses the relayed path but can send it itself; direct calls stay open, and a 7702 delegation works. The token is paused; the owner can unpause directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbad188ec8b4e168df2a39c462a7293955ef04bf8#code) recovers the signer with ECDSA and requires it to equal the owner, then calls the contract itself.
- [mint, burn, pause, unpause and setUri](https://etherscan.io/address/0xbad188ec8b4e168df2a39c462a7293955ef04bf8#code) accept the owner directly on this non-transferable token; a self-call also counts as the owner.
- The owner at the block is an account with no code (nonce 4); [ECDSA.recover](https://etherscan.io/address/0xbad188ec8b4e168df2a39c462a7293955ef04bf8#code) calls ecrecover and no ERC-1271 selector is in the code.

## Reviewer notes

### Mechanism

executeMetaTransaction (MetaTransactionReceiver.sol lines 32-61) is external; it checks an unused nonce (line 39) and the owner's signature (line 47) before calling the contract itself. It hashes chainid, this address, _nonce and _data under the "boson:" prefix (line 45); isValidOwnerSignature recovers the signer with ECDSA.recover (line 74) and requires owner() == from (line 75). It marks the nonce used (line 52) and calls address(this) with _data (line 57). _msgSender() (lines 145-147) returns owner() when msg.sender is address(this); onlyOwnerOrSelf (line 24) accepts owner() or address(this). So the self-call passes the owner checks on mint, mintBatch, burn, burnBatch, pause, unpause and setUri (ERC1155NonTransferable.sol lines 41, 58, 73, 88, 120, 127, 135) and _beforeTokenTransfer (line 108); the owner can call them directly too (Ownable.sol line 43). ECDSA.recover calls ecrecover (ECDSA.sol line 67) and reverts when it returns address(0) (line 68). Under EIP-8151 ecrecover returns nothing for an account with real code, so the owner loses the relayed path; an EIP-7702 delegation still recovers. At the block owner() is 0x382c…cbc6 (no code, nonce 4) and paused() is true; the owner can unpause directly (line 127). executeMetaTransaction is external with no caller restriction (lines 32-36), so the owner can send it itself and vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or other path for a signer with code: the source recovers only through ECDSA.recover (MetaTransactionReceiver.sol line 74), and neither isValidSignature selector is in the code.
- Ruled out: An unused address or implementation: this address is not a proxy, has 13,352 bytes of code, its own owner and a paused state at the block.
- Ruled out: The owner key is live and not a contract: owner() is 0x382c3b0d2a7ec72057cbb4ac6fb754780fe6cbc6 (no code, nonce 4).
- Ruled out: A closed path: the token is paused, but the owner can unpause directly; onlyOwnerOrSelf accepts msg.sender == owner().
- Ruled out: A fixed-gas recovery or a replay: ECDSA.recover calls ecrecover directly without a gas cap, and the row has no replay.
- Ruled out: Another signed function: only executeMetaTransaction and isValidOwnerSignature use recover.
- Ruled out: A different root issue: the owner keeps the same acts by direct call and can replace itself with transferOwnership, so this is the signed-shortcut notice.
- Ruled out: Replay: the nonce is checked (line 39) and marked used (line 52); the hash binds chainid, this address, the nonce and the data (line 45).
- Ruled out: A no-vouch case: executeMetaTransaction is external with no caller modifier and its body checks only the nonce and the owner's signature (lines 32-61), so the owner can send it itself and vouch.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
