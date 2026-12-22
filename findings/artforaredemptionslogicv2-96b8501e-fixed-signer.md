---
id: artforaredemptionslogicv2-96b8501e-fixed-signer
format: 2
title: Artfora redemptions stop if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if Artfora's signer key moves to real code; a new contract with a new key avoids it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  name: ArtforaRedemptionsLogicV2
  project: artfora
  code: verified
  code_url: https://etherscan.io/address/0x96b8501e98411a502e0d84d9352ce6c78cf55bfd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a redemption contract with a new signer and authorize it in the storage contract before the signer
  key moves to real code.
evidence_level: source
checks:
- id: redeem721
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  line: 881
  has: function redeemERC721(RedemptionData calldata _redemptionData, bytes calldata _signature) payable external
    {
  says: the ERC-721 redemption takes the redemption data and a signature with a payment
  for:
  - what
- id: owner-gate
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  line: 898
  has: require(msg.sender == ERC721(contractAddress).ownerOf(tokenId), "Not owner");
  says: the token's holder sends the redemption
  for:
  - what
- id: compare
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  lines:
  - 901
  - 902
  has: require(signer == SIGNER, "Signature invalid or unauthorized");
  says: the recovered address must equal the constant SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: compare1155
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  lines:
  - 942
  - 943
  has: require(signer == SIGNER, "Signature invalid or unauthorized");
  says: the ERC-1155 redemption makes the same comparison
  for:
  - evidence-1
- id: recover
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  lines:
  - 963
  - 966
  has: return ECDSA.recover(digest, _signature);
  says: the signature is recovered with ECDSA only, with no ERC-1271 path
  for:
  - what
- id: const
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  line: 877
  has: address private constant SIGNER = 0x3f93dBe17b6EbEb073759288b52504d92192E105; //SET ARTFORA SIGNER HERE
  says: the signer is a constant in the code, named Artfora's signer, with no setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  lines:
  - 907
  - 917
  has: '(bool success, ) = artforaAddress.call{value: fundsToArtfora}("");'
  says: a redemption pays the artist and Artfora
  for:
  - what
- id: domain
  source: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  file: ArtforaRedemptionsLogicV2.sol
  line: 874
  has: string private constant SIGNING_DOMAIN = "Artfora";
  says: the contract's signing domain names Artfora
  for:
  - project
- id: signer-eoa
  code: '0x3f93dbe17b6ebeb073759288b52504d92192e105'
  is: empty
  says: the signer key's account has no code, so it signs here today
  for:
  - justification
- id: signer-nonce
  nonce: '0x3f93dbe17b6ebeb073759288b52504d92192e105'
  is: 0
  says: 'the signer has sent no transaction: a key presumed live'
  for:
  - justification
- id: authorized
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  data: '0x59d14b4100000000000000000000000096b8501e98411a502e0d84d9352ce6c78cf55bfd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the storage contract lists this contract as an allowed caller
  for:
  - evidence-2
- id: auth-slot
  storage: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  slot: '0xfc8b9ff118a185402490699d59454561a93c50ea8abfd470b0f1ec4240201b4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the flag for this contract in the storage contract's mapping at slot 2 is set
  for:
  - evidence-2
- id: redeem-ok
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  from: '0x96b8501e98411a502e0d84d9352ce6c78cf55bfd'
  data: '0x1e9a695000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: storage.redeem succeeds when this contract calls it
  for:
  - evidence-2
- id: redeem-refused
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  from: '0x00000000000000000000000000000000000a11ce'
  data: '0x1e9a695000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Caller not authorized
  says: storage.redeem refuses an unrelated caller
  for:
  - evidence-2
- id: toggle
  bytecode: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  has: 6001600160a01b03166000908152600260205260409020805460ff19811660ff90911615179055
  says: the storage contract's function 0xcf8fbec9 flips the slot-2 caller flag of the address it is given
  for:
  - action
- id: toggle-owner
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  data: '0xcf8fbec900000000000000000000000096b8501e98411a502e0d84d9352ce6c78cf55bfd'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the storage contract's owner may flip a caller flag
  for:
  - action
- id: storage-owner
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  fn: owner()(address)
  is: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
  says: the storage contract's owner, who can authorize a new redemption contract
  for:
  - action
- id: owner-eoa
  code: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
  is: empty
  says: that owner is a plain account
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x96b8501e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Artfora''s redemption logic accepts a redemption only when the EIP-712 signature recovers to a SIGNER
    constant in its code; holders send the redemption. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness,
    unfixed third-party (PQ-17 rulings of 2026-12-19); the fix is a new redemption contract that the storage contract''s
    owner authorizes, read from its bytecode. Project artfora from the verified EIP-712 domain. The refuter agreed;
    no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SIGNER is a constant (line 877) compared after ECDSA.recover only (lines 901-902, 942-943); holder sends redeem (898); storage auth, owner toggle and owner nonce 10 re-read"
  claims: "2b5397c95a47efaffa2604de75e8bedd504af291692ad0f304554d32406280c4"
related: []
---

## What happens

Token holders redeem an NFT here by paying the artist and Artfora, with a signature from one Artfora key fixed in the code. If that key's account takes real code, every redemption fails; an EIP-7702 delegation keeps working. The holder sends the transaction and cannot make Artfora's key vouch.

## Evidence

- [redeemERC721](https://etherscan.io/address/0x96b8501e98411a502e0d84d9352ce6c78cf55bfd#code) and redeemERC1155 accept only a signature that recovers to the constant SIGNER.
- The [storage contract](https://etherscan.io/address/0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068) accepts this contract as a caller and refuses others.

## Reviewer notes

### Mechanism

redeemERC721 (lines 881-920) and redeemERC1155 (lines 922-961) check that the token is not yet redeemed in the storage contract 0x3fb1...a068, that msg.value equals the two payments, that the expiration has not passed and that the caller owns the token. _verify (lines 963-966) hashes the RedemptionData with EIP-712 (_hash, lines 968-971) and recovers it with OpenZeppelin 4.7 ECDSA.recover, which calls ecrecover and reverts on a zero result (lines 669-671). The result must equal SIGNER, a constant (line 877), so nothing in this contract can replace the key; owner() can only change artforaAddress and withdraw ETH (lines 973-980). Then storage.redeem marks the token and the contract forwards both payments. The storage contract keeps a mapping (slot 2) of callers allowed to call redeem; this contract is set to true at the block. Its owner-only function 0xcf8fbec9 flips that flag for any address (bytecode at 0x042e-0x0455, owner check at 0x04cd), so the owner, the plain account 0xdff7...aba9 (nonce 10), can authorize a new redemption contract with a new signer. The signer 0x3f93...e105 has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the contract calls ECDSA.recover only (lines 963-966) and compares with SIGNER (lines 902, 943).
- Ruled out: a direct path for the signer's key: both redeem functions require the caller to own the token and the signature; no function is gated on the signer's address.
- Ruled out: a code-size gate on the redeemer: the caller check is ownerOf or balanceOf only (lines 898, 939), so a token holder whose account has real code still redeems.
- Ruled out: funds held here: each payment is forwarded in the same call (lines 908-917); the tool read 0 ETH and no priced tokens at the block.
- Ruled out: a fault that breaks with nobody migrating: ECDSA.recover forwards all gas to the precompile; no fixed gas amount is on the path.
- Ruled out: the storage owner can authorize another address and call storage.redeem directly, but that only marks a token redeemed; it does not perform the paid redemption this contract runs.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
