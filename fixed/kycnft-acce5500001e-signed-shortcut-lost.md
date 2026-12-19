---
id: kycnft-acce5500001e-signed-shortcut-lost
format: 2
title: The owner's signed mint and transfer stop once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed mint and transfer stop; the owner can still mint and transfer by a direct call,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  name: KycNFT
  code: verified
  code_url: https://etherscan.io/address/0xacce5500001e226153d70a6d014ce9dddc100d42#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56e44874f624ebde6efcc783efd685f0fbdc6dcf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep minting and moving tokens by direct call; the owner's signed mint and transfer stop once its account
  takes real code.
evidence_level: source
checks:
- id: owner
  call: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  fn: owner()(address)
  is: '0x56e44874f624ebde6efcc783efd685f0fbdc6dcf'
  says: owner() is the address the signed calls compare the recovered signer with
  for:
  - evidence-1
- id: owner-code
  code: '0x56e44874f624ebde6efcc783efd685f0fbdc6dcf'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x56e44874f624ebde6efcc783efd685f0fbdc6dcf'
  min: 1
  says: the owner account has sent 224 transactions, so its key is live
  for:
  - evidence-3
  - what
- id: modifier
  source: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  file: contracts/KycNFT.sol
  line: 31
  has: if (owner() != ECDSA.recover(hash, signature)) revert BadSignature();
  says: the signed calls revert unless the signature recovers to owner()
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  file: '@1inch/solidity-utils/contracts/libraries/ECDSA.sol'
  line: 125
  has: pop(staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20))
  says: the recovery calls precompile 0x01 and passes the gas it has left, so no fixed amount
  for:
  - evidence-1
  - what
- id: signed-mint
  source: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  file: contracts/KycNFT.sol
  line: 77
  has: function mint(address to, uint256 tokenId, bytes calldata signature) external onlyOwnerSignature(to, tokenId,
    signature)
  says: anyone can mint with a signature of the owner
  for:
  - what
- id: signed-transfer
  source: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  file: contracts/KycNFT.sol
  line: 60
  has: function transferFrom(address from, address to, uint256 tokenId, bytes calldata signature) public onlyOwnerSignature(to,
    tokenId, signature)
  says: anyone can move a token with a signature of the owner
  for:
  - what
- id: direct-mint
  source: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  file: contracts/KycNFT.sol
  line: 69
  has: function mint(address to, uint256 tokenId) external onlyOwner
  says: the owner can mint by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  file: contracts/KycNFT.sol
  line: 49
  has: function transferFrom(address from, address to, uint256 tokenId) public override onlyOwner()
  says: the owner can move a token by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: one-per-address
  source: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  file: contracts/KycNFT.sol
  line: 94
  has: if (to != address(0) && balanceOf(to) > 0) revert OnlyOneNFTPerAddress();
  says: an address can hold only one of these tokens
  for:
  - what
- id: no-1271
  bytecode: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 signature check
  for:
  - what
- id: sig-accepted
  call: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999999
  - '0x3d74eb6630252f63e521c456a32e1446f62d692536e4f1a2635f8a5bac2f317514b69468daf6e7a853e985d3f8c76a41d243a333745130a905ac7324883a19b51b'
  override:
    '0xacce5500001e226153d70a6d014ce9dddc100d42':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: a mint with a signature that recovers to owner() succeeds (the call returns nothing)
  for:
  - justification
  - what
- id: sig-rejected
  call: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999999
  - '0x3d74eb6630252f63e521c456a32e1446f62d692536e4f1a2635f8a5bac2f317514b69468daf6e7a853e985d3f8c76a41d243a333745130a905ac7324883a19b51b'
  reverts_with: '0x5cd5d233'
  says: the same signature reverts when it does not recover to owner()
  for:
  - what
- id: direct-mint-owner
  call: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999998
  from: '0x56e44874f624ebde6efcc783efd685f0fbdc6dcf'
  is: 0x
  says: the owner mints by a direct call with no signature (the call returns nothing)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer-owner
  call: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 42
  from: '0x56e44874f624ebde6efcc783efd685f0fbdc6dcf'
  override:
    '0xacce5500001e226153d70a6d014ce9dddc100d42':
      stateDiff:
        '0xfbefd6df65b5da21e9f0dc3da2df6dc37be71551086f5aba2b0ad548c4758150': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xabd6e7cb50984ff9c2f3e18a2660c3353dadf4e3291deeb275dae2cd1e44fe05': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with token 42 and its holder set by override, the owner's direct transfer succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-mint-stranger
  call: '0xacce5500001e226153d70a6d014ce9dddc100d42'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999998
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: the direct mint is the owner's alone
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
- who: r-acce1e22, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KycNFT 0xacce5500001e22, verified source read at the block: the owner signs a message anyone can
    submit to mint or move a token, and each act also has a direct owner-only twin, so the owner keeps the same
    acts by direct call and this is the signed-shortcut notice (PQ-19, INFORMATIONAL, liveness), not the row''s
    rotate-signer issue. The owner 0x56E44874F624EbDE6efCc783eFD685f0FBDC6dcF has no code and nonce 224; the address
    holds $0 and had 0 calls in the 90 days, and the card claims nothing about activity. One refuter read the card
    and raised a single objection: that evidence-3''s link is the contract''s code page instead of the owner account.
    I checked the file and the objection does not hold: the bullet''s link is https://etherscan.io/address/0x56E44874F624EbDE6efCc783eFD685f0FBDC6dcF
    in both draft.json and the card the refuter read, and the sentence it backs (owner-code, owner-nonce) is what
    the refuter marked false. No correction was needed; the card is unchanged since submit ACCEPTED, and a model
    check then accepted it.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KycNFT.sol:31 compares ECDSA.recover to owner(), with owner-only mint and transferFrom at 69 and 49; the owner is code-less with nonce 224, so the relayed path stops and the direct one remains."
  claims: "b997efbefba65e75b8b0196e30b1cefb5319e6e41f848cf06a42a0634a72328c"
related: []
---

## What happens

KycNFT mints one access token per address. Its owner mints or moves a token by calling directly, and can sign a message anyone can submit to do the same. If the owner's account takes real code, that signature stops counting and the signed calls revert, while the direct calls keep working.

## Evidence

- [The signature check](https://etherscan.io/address/0xacce5500001e226153d70a6d014ce9dddc100d42#code) recovers the signer with ECDSA and requires the contract owner's address.
- [mint and transferFrom](https://etherscan.io/address/0xacce5500001e226153d70a6d014ce9dddc100d42#code) also let the owner do the same by a direct call, with no signature.
- [The owner account](https://etherscan.io/address/0x56E44874F624EbDE6efCc783eFD685f0FBDC6dcF) holds no code and has sent transactions, so it signs with an ECDSA key today.

## Reviewer notes

### Mechanism

onlyOwnerSignature (KycNFT.sol 28-33) builds message = abi.encodePacked(address(this), block.chainid, to, nonces[tokenId]++, tokenId), hashes it under the Ethereum signed-message prefix, and reverts BadSignature() unless owner() equals ECDSA.recover(hash, signature). The 1inch library's recover (ECDSA.sol 97-130) calls precompile 0x01 with gas() and reads the returned word, so no gas amount is fixed and there is no ERC-1271 fallback. The modifier guards mint(to, tokenId, signature) (line 77) and transferFrom(from, to, tokenId, signature) (line 60); each has a direct owner-only twin (lines 69 and 49). At the block owner() is 0x56E44874F624EbDE6efCc783eFD685f0FBDC6dcF, an account with no code and nonce 224. A signed mint whose signature recovers to owner() succeeds when slot 0 is overridden to the signer, and the same signature reverts BadSignature without that override; a direct mint and a direct transfer of a token placed by override both succeed from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: none; the library passes the gas it has left to the precompile (ECDSA.sol line 125), so no signature fails on activation day.
- Ruled out: An ERC-1271 path that would keep a contract owner's signature counting: neither ERC-1271 selector is in the runtime code (0x1626ba7e and 0x630b135d3f60e11b absent).
- Ruled out: A stored key the holder must rotate (the row's old root issue): the owner can do the same two acts by direct call (mint and transferFrom, both onlyOwner), so nothing is lost but the relay; this is the signed-shortcut notice, not the rotate one.
- Ruled out: A dead or renounced owner: owner() returns 0x56E44874F624EbDE6efCc783eFD685f0FBDC6dcF, an account with no code and nonce 224, so a live key can use the signed path.
- Ruled out: A different contract: the dossier's facts record no proxy or upgrade slot and the verified source is this address's; the KycNFT at 0xacce550000159e70908c0499a1119d04e7039c28 runs a different code hash (its mint calls _mint, this one _safeMint) and has its own card.
- Ruled out: A real transaction failing at its sender's gas limit: the dossier lists no replay for this contract, so nothing of that kind is filed beside this notice.
- Ruled out: Dormancy and use: the dossier carries no activity lead, so this card claims nothing about recent use; the signed path is open while the owner key is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
