---
id: nftairdropsandsales-7a04ac0b-fixed-signer
format: 2
title: Stored airdrop signers cannot be replaced; claims stop if one takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  name: NFTAirdropsAndSales
  code: verified
  code_url: https://etherscan.io/address/0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b8c253517b6bd003369173109693b01cb6841b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Add a new airdrop under a new slug with a fresh signer before the signer takes real code; ask the collection
  owner to return ownership.
evidence_level: source
checks:
- id: recover
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 130
  has: 'require(ECDSA.recover(ECDSA.toEthSignedMessageHash(message), v, r, s) == signer, "LEVX: UNAUTHORIZED");'
  says: claim recovers the signature with ECDSA and requires the airdrop's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-read
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 123
  has: (address signer, uint64 deadline) = (airdrop.signer, airdrop.deadline);
  says: claim reads the signer and deadline stored for that airdrop
  for:
  - evidence-1
  - what
- id: claim-mint
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 155
  has: INFT721(nftContract).mint(to, tokenId, data);
  says: claim ends by minting the token on the collection contract
  for:
  - what
- id: add-set
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 102
  has: airdrop.signer = signer;
  says: add writes the airdrop's signer
  for:
  - evidence-2
  - justification
  - what
- id: add-once
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 100
  has: 'require(airdrop.signer == address(0), "LEVX: ADDED");'
  says: add refuses a slug that already has a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-owner
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 98
  has: ) external onlyOwner {
  says: add is restricted to the owner
  for:
  - action
  - evidence-2
  - what
- id: setminter
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 43
  has: isMinter[account] = _isMinter;
  says: setMinter writes the minter flag, not an airdrop signer
  for:
  - notes
- id: mint-gate
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: contracts/NFTAirdropsAndSales.sol
  line: 77
  has: 'require(msg.sender == owner() || isMinter[msg.sender], "LEVX: FORBIDDEN");'
  says: mint is gated by the caller's address, not by a signature
  for:
  - notes
- id: ecrecover
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature check calls the ecrecover precompile
  for:
  - what
- id: ecdsa-zero
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0)) {
  says: ecrecover returning no address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - justification
  - what
- id: spec
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned EIP: ecrecover returns nothing for real code, and an EIP-7702 delegation still recovers'
  for:
  - justification
  - what
- id: nftcontract
  call: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  fn: nftContract()(address)
  is: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  says: the collection contract is 0xb8B07d0f2990DDd5b99b6DB59Dd8356Ca2b1302D
  for:
  - evidence-3
  - what
- id: nft-owner
  call: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  fn: owner()(address)
  is: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  says: the collection's owner at the block is 0x612ef87bfcd858687160294b0effaca0cba342e2
  for:
  - action
  - evidence-3
  - what
- id: nft-mint
  call: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  data: '0x94d008ef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  reverts_with: 'SHOYU: FORBIDDEN'
  says: the collection refuses this contract's mint call
  for:
  - evidence-3
  - what
- id: nft-mint-owner
  call: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  data: '0x94d008ef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  is: 0x
  says: the collection's owner can mint, so the refusal is the owner check
  for:
  - notes
- id: nft-transfer
  call: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  data: '0xf2fde38b0000000000000000000000007a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  from: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  is: 0x
  says: the collection's owner can transfer ownership to this contract
  for:
  - action
  - evidence-3
  - what
- id: nft-transfer-no
  call: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  data: '0xf2fde38b0000000000000000000000007a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  from: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  reverts_with: 'SHOYU: FORBIDDEN'
  says: another caller cannot transfer the collection's ownership
  for:
  - notes
- id: nft-owner-live
  code: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  is: empty
  says: the collection owner's account has no code
  for:
  - action
  - evidence-3
  - what
- id: nft-owner-nonce
  nonce: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  min: 1
  says: the collection owner's account has sent transactions
  for:
  - action
  - evidence-3
  - what
- id: nft-mint-req
  source: '0x7e05ab4fd91fc097c2503af1392cd9d1bfe70de4'
  file: contracts/base/BaseNFT721.sol
  line: 127
  has: 'require(owner() == msg.sender || _factory == msg.sender, "SHOYU: FORBIDDEN");'
  says: the collection's mint allows only its owner or factory
  for:
  - notes
- id: nft-impl
  bytecode: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  has: 7e05ab4fd91fc097c2503af1392cd9d1bfe70de4
  says: the collection proxy delegatecalls implementation 0x7e05ab4f…e70de4
  for:
  - notes
- id: ours-owner
  call: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  fn: owner()(address)
  is: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  says: the owner at the block is 0x5b8C253517b6Bd003369173109693B01cb6841B5
  for:
  - action
  - evidence-2
- id: owner-live
  code: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  is: empty
  says: the contract owner's account has no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  min: 1
  says: the contract owner's account has sent transactions
  for:
  - action
  - evidence-2
- id: add-ok
  call: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  data: '0xeace9ea50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  is: 0x
  says: the owner can add a new airdrop with a signer
  for:
  - action
  - evidence-2
- id: add-no
  call: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  data: '0xeace9ea50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot add an airdrop
  for:
  - notes
- id: no-1271
  bytecode: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: upgrade-impl-slot
  storage: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: upgrade-admin-slot
  storage: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - upgradeable
- id: nft-old-owner
  call: '0xb8b07d0f2990ddd5b99b6db59dd8356ca2b1302d'
  fn: owner()(address)
  at: 15000000
  is: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  says: this contract owned the collection at block 15,000,000
  for:
  - notes
- id: adds
  logs: '0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6'
  topic: '0x466d87c3193987331bbb2ed81a7632a53c430f2394bc692e2a314c4d0dd79fbd'
  from: 14712571
  count: 1
  has: '0xe9d4afb6f8c9196972c6d9a74d5e54bbb7721f5b'
  says: the contract emitted one Add event from deployment to the block, naming signer 0xe9d4afb6f8c9196972c6d9a74d5e54bbb7721f5b
  for:
  - what
- id: signercode
  code: '0xe9d4afb6f8c9196972c6d9a74d5e54bbb7721f5b'
  is: empty
  says: the only airdrop signer has no code at the block
  for:
  - what
- id: "who-sends"
  source: "0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6"
  file: "contracts/NFTAirdropsAndSales.sol"
  lines: [110, 120]
  has: "function claim("
  says: "claim is open to any sender: a claimant, or someone for them, sends it with the signature"
  for:
  - what
  - justification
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
- who: r-7a04ac0b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17): NFTAirdropsAndSales 0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6''s
    claim recovers the signature with ECDSA and requires airdrops[slug].signer (NFTAirdropsAndSales.sol 130); add
    (onlyOwner, 92-108) writes the signer only once (100) and nothing replaces it. One Add event exists (block 14,713,075),
    naming signer 0xe9d4afb6f8c9196972c6d9a74d5e54bbb7721f5b, which has no code at the block. The path is not active
    at the block: the collection 0xb8B07d0f2990DDd5b99b6DB59Dd8356Ca2b1302D refuses this contract''s mint call,
    and its owner can call transferOwnership to return it. Refuter agreed; answered the log question as a correction:
    one Add event names that signer, backed by a logs check and a code check.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim checks ECDSA.recover against airdrops[slug].signer (NFTAirdropsAndSales.sol:130) and add writes it only when zero (:100); no setter replaces it, no ERC-1271 selector in code."
  claims: "8681bd79ec692383ce63ce6f35d63146e2e16ea69ac2a2c4254a12138d2299c1"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim checks ECDSA.recover against airdrops[slug].signer (NFTAirdropsAndSales.sol:130) and add writes it only when zero (:100); no setter replaces it, no ERC-1271 selector in code."
  claims: "8681bd79ec692383ce63ce6f35d63146e2e16ea69ac2a2c4254a12138d2299c1"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A signed claim mints an NFT, a refused act; the path is shut by the collection's owner check and only an owner reopens it; the signer is add-once; 35 checks pass, one ref not re-run."
  claims: "2bb7b8d5ce4d2e25ba025e36653799bf984cd84f17dd1f91879a6d20aec3ab2f"
related: []
---

## What happens

Claims mint an NFT on an ECDSA signature of a signer that add sets once; nothing replaces it. If its account takes real code, claims fail and claimants can't make it vouch; a 7702 delegation works. One airdrop exists. The path isn't active at the block: the collection's owner can return it.

## Evidence

- [claim](https://etherscan.io/address/0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6#code) recovers the signature with ECDSA and requires the signer stored for that airdrop; the code has no ERC-1271 check.
- [add](https://etherscan.io/address/0x7a04ac0b32cbcd1bd9d20e9a7aff54fb9c1947b6#code) is onlyOwner and sets the signer once; owner 0x5b8c…41b5 can call it; no function replaces it.
- [the collection](https://etherscan.io/address/0xb8B07d0f2990DDd5b99b6DB59Dd8356Ca2b1302D) refuses this contract's mint call; its owner 0x612ef87b…42e2 can call transferOwnership to return it.

## Reviewer notes

### Mechanism

claim (NFTAirdropsAndSales.sol 110-156) reads airdrops[slug].signer (123), requires it non-zero (125), checks deadline (126) and unused slug/id (127), hashes slug, id, tokenId and price (129), and requires ECDSA.recover of the eth-signed hash to equal it (130). OpenZeppelin ECDSA calls ecrecover (ECDSA.sol 169) and reverts "ECDSA: invalid signature" on an empty result (170-172, 27); under EIP-8151 an account with real code recovers nothing, an EIP-7702 delegation still recovers. add (92-108) is onlyOwner (98) and writes airdrop.signer (102) only when zero (100), so a stored signer cannot be replaced; setMinter (42-46) writes isMinter, gating mint/mintBatch by msg.sender only. claim ends with INFT721(nftContract).mint (155) on collection 0xb8B07d0f2990DDd5b99b6DB59Dd8356Ca2b1302D, running 0x7e05ab4fd91fc097c2503af1392cd9d1bfe70de4 (BaseNFT721.sol 122-130): mint allows only its owner or factory. Its owner 0x612ef87bfcd858687160294b0effaca0cba342e2 is a live EOA and can call transferOwnership to return the collection; so mint from this contract reverts SHOYU: FORBIDDEN at the block. No upgrade path: EIP-1967 slots zero, upgradeTo absent. One Add event was emitted at block 14,713,075, naming signer 0xe9d4afb6f8c9196972c6d9a74d5e54bbb7721f5b, which has no code at the block. Amended text: claimants need the key's signature and lose the airdrop when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode; claim compares only ECDSA.recover with the stored signer (130).
- Ruled out: setMinter as signer setter: it writes isMinter[account] (43), which gates mint and mintBatch by msg.sender; it never writes airdrop.signer.
- Ruled out: a function that replaces a stored signer: add is the only writer of airdrop.signer (102) and reverts LEVX: ADDED when a slug has one (100); all 19 selectors match the source; no upgrade.
- Ruled out: a direct unsigned path for the signer: mint/mintBatch require msg.sender == owner() or isMinter[msg.sender]; the signer is not shown to be either.
- Ruled out: the claim path closed for good: not active at the block (collection owner is another account; mint reverts SHOYU: FORBIDDEN); that owner (0x612ef87b…42e2) can call transferOwnership, and the contract owner (0x5b8c…41b5) can call add.
- Ruled out: unused code or a copy: deployed at block 14,712,571 and owned the collection at block 15,000,000; copies: 1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
