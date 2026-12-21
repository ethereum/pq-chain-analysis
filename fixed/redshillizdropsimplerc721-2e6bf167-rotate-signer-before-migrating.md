---
id: redshillizdropsimplerc721-2e6bf167-rotate-signer-before-migrating
format: 2
title: Dormant RedShilliz drop refuses passes from a signer with real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing mints at this block, and the owner, a live account, can replace the signer before its account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  name: RedShillizDropsImplERC721
  code: verified
  code_url: https://etherscan.io/address/0x2e6bf167e280e45d7558e2263e604f6523185bd8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd57ffd8e60912b0370f192058c00dedfed106612'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the designated signer with setDesignatedSigner before its account takes real code, if this drop
  is ever started.
evidence_level: source
checks:
- id: name
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: utils/RedShillizDropsImplERC721.sol
  line: 11
  has: contract RedShillizDropsImplERC721 is
  says: the verified contract is RedShilliz's ERC-721 drop
  for:
  - what
- id: mint
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 194
  - 207
  has: _validateCall(mintInfo, false);
  says: mintTokens checks every pass before it mints
  for:
  - evidence-1
  - what
- id: gate
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 74
  - 76
  has: if (getSigner(signedData) != designatedSigner) { revert InvalidSigner();
  says: a pass counts only if its recovered signer equals designatedSigner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: utils/RedShillizMinterWhitelist.sol
  line: 61
  has: return ECDSA.recover(digest, _signer.signature);
  says: the signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature
  for:
  - what
- id: zerorevert
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on a zero recovery'
  for:
  - what
- id: setter
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 235
  - 237
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner() { designatedSigner = _designatedSigner;
  says: the owner replaces the signer with setDesignatedSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setterowner
  source: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  fn: owner()(address)
  is: '0xd57ffd8e60912b0370f192058c00dedfed106612'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xd57ffd8e60912b0370f192058c00dedfed106612'
  is: 105
  says: the owner has sent 105 transactions
  for:
  - action
  - justification
- id: ownercode
  code: '0xd57ffd8e60912b0370f192058c00dedfed106612'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
- id: signer
  call: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  fn: designatedSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - justification
  - what
- id: groups
  call: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  fn: groupId()(uint8)
  is: 0
  says: no sale condition has been created
  for:
  - what
- id: supply
  call: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: before
  code: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  at: 22795501
  is: empty
  says: no code at this address at block 22,795,501
  for:
  - what
- id: deployed
  code: '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  at: 22795502
  is: contract
  says: the contract exists from block 22,795,502
  for:
  - what
- id: facowner
  call: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  fn: owner()(address)
  is: '0xd57ffd8e60912b0370f192058c00dedfed106612'
  says: the same owner runs the RedShilliz factory
  for:
  - what
- id: facimpl
  call: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  fn: redshillizDropsImplERC721()(address)
  is: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  says: the factory's ERC-721 drops now use a later implementation
  for:
  - what
- id: facspawn
  source: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  file: contracts/RedShillizFactory.sol
  lines:
  - 70
  - 97
  has: newDeployedProxy = _spawn(logicContract, initCalldata);
  says: createMints deploys each drop on the factory's stored implementation
  for:
  - what
- id: newname
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: utils/RedShillizDropsImplERC721.sol
  line: 16
  has: contract RedShillizDropsImplERC721 is
  says: the later implementation is the same product
  for:
  - what
- id: clone
  bytecode: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  has: 363d3d373d3d3d363d73f64f27a9ee91844bc85d19b3eb6257bc0fce41de5af4
  says: the factory's sixth drop is a clone of the later implementation
  for:
  - what
- id: fac1
  call: '0xe3050ce09862ff13c2940472f462364ec54620ff'
  fn: redshillizDropsImplERC721()(address)
  is: '0xaa24e73bc3fae0e858191a24eb65385e69a384bc'
  says: the owner's first factory uses another implementation
  for:
  - notes
- id: fac2
  call: '0x9493cf7df393dc0dd2eea9f70c348b5ac1570b5f'
  fn: redshillizDropsImplERC721()(address)
  is: '0x68d5464f132229f893ca28f1cd1b2431bf1f38f3'
  says: the owner's second factory uses another implementation
  for:
  - notes
- id: fac4
  call: '0x9ae58109d6ec4ed4730e6840e694fc86522818bd'
  fn: redshillizDropsImplERC721()(address)
  is: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  says: the owner's fourth factory uses the later implementation
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e6bf167e280e45d7558e2263e604f6523185bd8'
  is: 0
  says: the contract holds no ETH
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
- who: r-2e6bf167, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''its owner now runs newer drops'' is false. The owner runs the RedShilliz factory, but
    all six of the factory''s drops were created by and belong to another account, 0x8c1e7077. Write instead: ''its
    owner now runs the RedShilliz factory, whose drops use a later implementation.'' The rest of the card holds,
    and so does the dormant lane: this is a standalone drop that no factory or clone ever ran. (the card was edited
    after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedShilliz ERC-721 drop, standalone (the owner''s EOA deployed it at block 22,795,502, before
    any RedShilliz factory; no factory clone runs it): mints only with a pass from the stored designated signer;
    OZ recover reverts ''ECDSA: invalid signature'' on a zero recovery. Dormant: no signer, no sale condition, supply
    0; the owner (EOA) can set a signer (lane ruling 1). LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected
    that ''its owner now runs newer drops'' was false (another account owns the factory''s drops); I reworded it
    (''Its owner runs the RedShilliz factory; its drops run later code.'') and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified mint validation and pinned zero-signer state establish the dormant PQ-17 path; the live owner's setters permit restart and signer rotation, and no duplicate is listed."
  claims: "88976bad927e616c3ffab3815776fc4e7fc975fd3d304b7588237ee1146630c7"
related: []
---

## What happens

This RedShilliz drop mints only with a pass from one stored signer key that the owner can replace. Unset since block 22,795,502, it has no signer, so nothing mints. Its owner runs the RedShilliz factory; its drops run later code. A signer with real code would fail; an EIP-7702 delegation would not.

## Evidence

- [mintTokens](https://etherscan.io/address/0x2e6bf167e280e45d7558e2263e604f6523185bd8#code) mints only if ECDSA recovers designatedSigner; the owner replaces it with setDesignatedSigner.

## Reviewer notes

### Mechanism

mintTokens (RedShillizDropsImplERC721.sol 194-233, the only call to _mint) runs _validateCall (67-116) on every pass. getSigner (RedShillizMinterWhitelist.sol 61) recovers the EIP-712 digest with OpenZeppelin 4.9 ECDSA.recover, which reverts "ECDSA: invalid signature" when ecrecover returns zero (ECDSA.sol 139-141, 27); a non-zero result must equal designatedSigner or the call reverts InvalidSigner (line 74). setDesignatedSigner (235-237, onlyOwner) replaces the key. At block 26,438,999 designatedSigner is zero, so every pass reverts; groupId is 0 (no sale conditions) and totalSupply is 0. The owner 0xd57f...6612, set at deployment (block 22,795,502), has no code and nonce 105, so it can set a signer, a supply and sale conditions and start the drop: the path is dormant, not closed. Under EIP-8151 a signer whose account has real code recovers to zero, so its passes revert "ECDSA: invalid signature"; an EIP-7702 delegation still recovers. The same owner's RedShillizFactory 0x235e...ed76 now creates ERC-721 drops as EIP-1167 clones of a later RedShillizDropsImplERC721, 0xf64f...41de.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateCall and getSigner have none (lines 67-116; whitelist line 61), only ECDSA recovery.
- Ruled out: a removal as an unused implementation: none of the owner's four factories names this address as its ERC-721 code, and their drops are clones of other implementations; nothing found runs this code, while the owner can still start it here, so it is dormant.
- Ruled out: path closed for good: the signer is unset, but the owner is a live account that can set it with setDesignatedSigner.
- Ruled out: breaks by itself: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: holdings: the contract holds no ETH and has minted no tokens, so whose is left empty; who would buy from it cannot be named before it starts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
