---
id: gmstudioaeons-18c58716-rotate-signer-before-migrating
format: 2
title: 'GmStudioAeons: replace a mint signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: A signed mint needs a signer's ECDSA signature; the owner can replace it before it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18c587168b32c86ce032ae56991a8c433790c790'
  name: GmStudioAeons
  code: verified
  code_url: https://etherscan.io/address/0x18c587168b32c86ce032ae56991a8c433790c790#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedb7c032fef116163214fcdb6ca481e94794b187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace each mint signer with changeSigners before its account takes real code and before the mint is reopened.
evidence_level: source
checks:
- id: code-here
  code: '0x18c587168b32c86ce032ae56991a8c433790c790'
  is: contract
  bytes: 15605
  says: the address runs its own 15,605 bytes of NFT code
  for:
  - notes
- id: mint-body
  source: '0x18c587168b32c86ce032ae56991a8c433790c790'
  file: contracts/collections/Aeons/Aeons.sol
  line: 253
  has: function _mintSigned(
  says: the signed mint is defined here
  for:
  - what
- id: check
  source: '0x18c587168b32c86ce032ae56991a8c433790c790'
  file: contracts/collections/Aeons/Aeons.sol
  line: 273
  has: signers.requireValidSignature(message, signature);
  says: the mint checks the signature against the stage's signer set
  for:
  - evidence-1
  - what
- id: recover-lib
  source: '0x18c587168b32c86ce032ae56991a8c433790c790'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signer is recovered with ECDSA and looked up in the set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x18c587168b32c86ce032ae56991a8c433790c790'
  file: contracts/collections/Aeons/Aeons.sol
  line: 577
  has: function changeSigners(
  says: the owner can replace the signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x18c587168b32c86ce032ae56991a8c433790c790'
  fn: owner()(address)
  is: '0xedb7c032fef116163214fcdb6ca481e94794b187'
  says: the owner is set at this block
  for:
  - evidence-2
  - what
- id: signers
  call: '0x18c587168b32c86ce032ae56991a8c433790c790'
  fn: getSigners(uint8)(address[])
  args:
  - '0'
  is:
  - '0x5312fa01617678dcf4940c66b3adb5a468bc7cef'
  says: the early-access stage has one signer
  for:
  - notes
- id: no-1271
  bytecode: '0x18c587168b32c86ce032ae56991a8c433790c790'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x18c587168b32c86ce032ae56991a8c433790c790'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: mint-shut
  call: '0x18c587168b32c86ce032ae56991a8c433790c790'
  fn: mintEarlyAccess(address,uint16,uint16,uint128,bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '1'
  - '1'
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x17efbd6b'
  says: the early-access mint is shut at this block
  for:
  - action
  - what
- id: config-setter
  source: '0x18c587168b32c86ce032ae56991a8c433790c790'
  file: contracts/collections/Aeons/Aeons.sol
  line: 166
  has: function setMintConfig(MintConfig calldata config) external onlyOwner {
  says: the owner can reopen the mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18c58716, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 (and the action''s closing clause ''or its signed mints stop''): the signed mint is shut
    at the block, since mintEarlyAccess and mintPublic both revert MintDisabled (mintConfig 1702659600/1702659601/1703264400:
    the windows ended 2023-12-22) and only setMintConfig (owner-only, owner 0xedb7c032fef116163214fcdb6ca481e94794b187,
    live, supply 139 of 512) reopens it; the card should say the mint is shut and that the signer is replaced before
    its account takes real code and before the mint is reope (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GmStudioAeons: _mintSigned (Aeons.sol line 253) hashes the contract, receiver, numMax and nonce (line
    266) and requires ECDSA.recover(message, signature) to be in the stage''s signer set (SignatureChecker.sol line
    78); changeSigners (line 577) is owner-gated. PQ-17, INFORMATIONAL: a signer whose account takes real code stops
    recovering, and the owner can replace it. The mint is shut at the block (mintEarlyAccess reverts MintDisabled,
    the windows ended in 2023) and the owner can reopen it with setMintConfig, so the card now says both. The refuter''s
    objection was that the card spoke as if signed mints were running; fixed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "67ece806a59eca0fd5bc4f653d1d314d8eb015813e273db3f075caab73f40a78"
related: []
---

## What happens

GmStudioAeons mints a signed allocation only when the signature recovers to one of its signers; the mint is shut at this block. A signer whose account takes real code stops recovering; the owner can replace it with changeSigners. The owner can reopen the mint with setMintConfig.

## Evidence

- [_mintSigned](https://etherscan.io/address/0x18c587168b32c86ce032ae56991a8c433790c790#code) requires a signature that recovers to a member of the stage's signer set.
- [changeSigners](https://etherscan.io/address/0x18c587168b32c86ce032ae56991a8c433790c790#code) lets the owner replace the signers with no signature.

## Reviewer notes

### Mechanism

_mintSigned (Aeons.sol line 253) hashes the contract, receiver, numMax and nonce into an Ethereum-signed message (line 266) and calls signers.requireValidSignature (line 273), which requires ECDSA.recover(message, signature) to be in the stage's AddressSet (SignatureChecker.sol line 78). changeSigners (Aeons.sol line 577) removes and adds signers for a stage and is callable only by the owner, which is set at this block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover is a Solidity call, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: the recovered address is looked up in the stage's signer set, which is the signed path this card is about.
- Ruled out: A signature another party holds and the contract checks later: the mint spends the signature in the same call, and numMintedFrom caps the total for that message.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A dead owner: owner() is set at this block, so the signers can be replaced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
