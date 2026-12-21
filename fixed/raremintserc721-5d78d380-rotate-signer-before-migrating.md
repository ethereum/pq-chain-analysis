---
id: raremintserc721-5d78d380-rotate-signer-before-migrating
format: 2
title: Henrys Pandas presale passes fail if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Owner-signed passes fail once its account takes real code without ERC-1271; the owner can hand over
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  name: RaremintsERC721
  code: verified
  code_url: https://etherscan.io/address/0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f#code
  copies: 19
  family: 4c33722043f02889d73b055d60754d0d
  upgradeable: 'no'
  admin: '0xb9a4ae7b57ce5ac58c45e657a3a0660157707583'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner's account takes real code, give that code ERC-1271 support or transfer ownership to a key
  that signs passes.
evidence_level: source
checks:
- id: presale
  source: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  file: contracts/RaremintsERC721.sol
  lines:
  - 51
  - 55
  has: require(_verify(_hash(msg.sender), signature), "Invalid signature");
  says: a presale mint reverts unless the signature checks
  for:
  - evidence-1
  - what
- id: verify
  source: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  file: contracts/RaremintsERC721.sol
  line: 66
  has: SignatureChecker.isValidSignatureNow(owner(), digest, signature);
  says: the signer checked is the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 26
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is first recovered with ECDSA
  for:
  - justification
  - what
- id: erc1271
  source: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 31
  - 34
  has: signer.staticcall(
  says: if ECDSA does not match, the signer is asked through ERC-1271
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 62
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can transfer ownership to a new address
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  file: contracts/RaremintsERC721.sol
  lines:
  - 148
  - 152
  has: function withdraw() public payable onlyOwner returns (uint256) {
  says: the sale proceeds are withdrawn by the owner
  for:
  - whose
- id: mint
  source: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  file: contracts/RaremintsERC721.sol
  lines:
  - 45
  - 49
  has: require( !_isPresale,                           "Presale only" );
  says: public mint needs no signature, only that the sale is not paused or presale-only
  for:
  - what
- id: owner
  call: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  fn: owner()(address)
  is: '0xb9a4ae7b57ce5ac58c45e657a3a0660157707583'
  says: the owner is 0xb9a4ae7b...
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb9a4ae7b57ce5ac58c45e657a3a0660157707583'
  is: empty
  says: the owner is a plain account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  fn: _paused()(bool)
  is: 'false'
  says: the sale is not paused
  for:
  - what
- id: presale-flag
  call: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  fn: _isPresale()(bool)
  is: 'false'
  says: the public sale is open
  for:
  - what
- id: supply-old
  call: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  fn: totalSupply()(uint256)
  is: '101'
  at: 16500000
  says: supply was 101 at block 16,500,000
  for:
  - what
- id: supply-now
  call: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  fn: totalSupply()(uint256)
  is: '101'
  says: supply is 101 at the pinned block
  for:
  - what
- id: collection
  call: '0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f'
  fn: name()(string)
  is: Henrys Pandas
  says: the collection's name is Henrys Pandas
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d78d380, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Henrys Pandas (RaremintsERC721, verified): presaleMint needs the owner''s signature via SignatureChecker
    (ECDSA, then ERC-1271); passes fail only if the new code does not answer ERC-1271. The live owner (120 txs)
    can hand over with transferOwnership. Public mint open (101 of 10,000). PQ-17, INFORMATIONAL. Refuter agreed;
    no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Henrys Pandas (RaremintsERC721, verified): presaleMint needs the owner's signature via SignatureChecker (ECDSA, then ERC-1271); passes fail only if the new code does not answer ERC-1271. The live o..."
  claims: "66d182869f29275e77fceeec022a2c918ecb3f23dd51a5972722a3f86fd9d116"
related: []
---

## What happens

Henrys Pandas presale mints need the owner's signature, checked with ECDSA first and then ERC-1271. The owner is a plain account; if it takes real code without ERC-1271, passes stop counting. The public sale is open without a pass; supply has stayed at 101 since block 16,500,000.

## Evidence

- [presaleMint](https://etherscan.io/address/0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f#code) accepts a pass only if SignatureChecker confirms the owner's signature.
- [transferOwnership](https://etherscan.io/address/0x5d78d380fc25e90376ddc6a237c5f948b1b8eb4f#code) lets the owner, a plain account, hand the signing role to a new address.

## Reviewer notes

### Mechanism

presaleMint (RaremintsERC721.sol 51-55) requires !_paused and _verify(_hash(msg.sender), signature); _verify (63-67) calls OpenZeppelin 4.4.1 SignatureChecker.isValidSignatureNow with owner() as signer: ECDSA.tryRecover compared with the owner (line 26-27), then a staticcall of isValidSignature on the owner (31-34). Under EIP-8151, if the owner's account takes real code, ecrecover returns nothing and only the new code's ERC-1271 answer counts; an EIP-7702 delegation still recovers. The signer is the owner itself, replaceable by transferOwnership (Ownable 62-65). The owner has no code and nonce 120 at the block. At the block _paused and _isPresale are false, so mint (45-49) is open to anyone without a pass at the same price; the owner can make the pass the only way in with setIsPresale (136-138). Supply has been 101 from block 16,500,000 to the pinned block, so the sale is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: path closed: not closed; _paused is false, presaleMint does not check _isPresale, and the live owner controls both flags (setPause 132-134, setIsPresale 136-138).
- Ruled out: unused implementation: this address is a deployed collection with its own state (name Henrys Pandas, 101 tokens), not a proxy implementation; other copies of the code are separate collections and were not read.
- Ruled out: owner shortcut: airdrop (126-130) lets the owner mint to addresses without a pass, but without payment, so it does not replace a buyer's paid presale mint.
- Ruled out: withdraw (148-152) sends the balance to the owner with send (2,300 gas); the contract held 0 ETH at the block, so nothing is locked today; an owner moving to real code whose receive costs more would need to withdraw first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
