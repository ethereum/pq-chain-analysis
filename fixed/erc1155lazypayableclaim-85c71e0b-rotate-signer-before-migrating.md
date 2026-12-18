---
id: erc1155lazypayableclaim-85c71e0b-rotate-signer-before-migrating
format: 2
title: Manifold signed claim mints stop if a claim's signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a claim's signing key moves to real code; the creator's admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  name: ERC1155LazyPayableClaim
  project: manifold
  code: verified
  code_url: https://etherscan.io/address/0x85c71e0bde93a1719b1be9358172ad472090217c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new signing address with updateClaim before a claim's signing key moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 221
  has: address signer = message.recover(signature);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 222
  has: if (message != expectedMessage || signer != signingAddress) revert InvalidSignature();
  says: the mint reverts unless the recovered address is the claim's signing address
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/ERC1155LazyPayableClaim.sol
  line: 288
  has: _checkSignatureAndUpdate(creatorContractAddress, instanceId, signature, message, nonce, claim.signingAddress,
    mintFor, expiration, mintCount);
  says: mintSignature checks the signature against the claim's stored signing address
  for:
  - evidence-1
  - what
- id: init-sets
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/ERC1155LazyPayableClaim.sol
  line: 74
  has: 'signingAddress: claimParameters.signingAddress'
  says: initializeClaim stores the signing address the creator chooses
  for:
  - what
- id: update
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/ERC1155LazyPayableClaim.sol
  lines:
  - 84
  - 88
  has: creatorAdminRequired(creatorContractAddress)
  says: updateClaim can be called by an admin of the creator's contract
  for:
  - action
  - evidence-3
  - justification
- id: update-sets
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/ERC1155LazyPayableClaim.sol
  line: 112
  has: 'signingAddress: claimParameters.signingAddress'
  says: updateClaim overwrites the claim's signing address
  for:
  - action
  - evidence-3
  - justification
- id: creator-admin
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 67
  has: require(creatorCoreContract.isAdmin(msg.sender), "Wallet is not an administrator for contract");
  says: the caller must be an admin of the creator's contract
  for:
  - action
  - evidence-3
  - justification
- id: tx
  tx: '0x347fffb9124e032020d9615c616f20726c7118239d0e6455087352bb2025f0eb'
  to: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  ok: true
  says: a mintSignature call to this contract succeeded
  for:
  - evidence-2
- id: claim
  call: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  fn: getClaim(address,uint256)((uint32,uint32,uint32,uint48,uint48,uint8,bytes32,string,uint256,uint256,address,address,address))
  args:
  - '0xd2758bf8991a12a9120fc5f8d3ead41754e0474f'
  - '77076720'
  is:
  - 8
  - 8
  - 1
  - 1694174400
  - 1695812400
  - 2
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - xGDwbxACM4jk5qmCeXmdBHne9Fd6qL27TZHJ_d1Sn1k
  - 2
  - 0
  - '0x7e3cdbbc82edd873f1cb9aa0ed45062fc6a5dbf6'
  - '0x0000000000000000000000000000000000000000'
  - '0x0c6a2f296c9694f1b3184647aa78407c9b5028d5'
  says: the claim of that mint stores signing address 0x0c6a2f29…; it is sold out and ended in 2023
  for:
  - evidence-2
- id: signer-code
  code: '0x0c6a2f296c9694f1b3184647aa78407c9b5028d5'
  is: empty
  says: that signing address is a key account without code
  for:
  - evidence-2
- id: fee
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 106
  has: 'payableCost += merkle ? MINT_FEE_MERKLE : MINT_FEE;'
  says: each mint adds Manifold's fee to the price
  for:
  - whose
- id: forward
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 117
  has: '(bool sent, ) = recipient.call{value: cost}("");'
  says: only the claim's cost goes on to the creator's receiver; the fee stays here
  for:
  - whose
- id: withdraw
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 79
  has: function withdraw(address payable receiver, uint256 amount) external override adminRequired {
  says: the contract's admins withdraw the ETH it holds
  for:
  - whose
- id: team
  source: '0x85c71e0bde93a1719b1be9358172ad472090217c'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 25
  has: '@author manifold.xyz'
  says: the verified source names Manifold as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85c71e0b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Manifold ERC1155LazyPayableClaim (verified): each claim stores its own ECDSA signing address
    and signed mints fail if that key moves to real code; an admin of the creator''s contract can set a new one
    with updateClaim (the old note named setMembershipAddress, which sets the fee-waiver contract, not a key). Migration
    notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recover/compare at LazyPayableClaim.sol:221-222, updateClaim by creator admin (line 112, 67); node shows the cited tx is mintSignature (0x74b84467) for instance 77076720 whose signer has no code."
  claims: "55b42346e54d42e03ffe7338a8479e562f1ce2f4b1c8483a545ecc1a80e1b571"
related: []
---

## What happens

Manifold's shared claim contract lets an NFT creator open a claim whose mints need an ECDSA signature from the claim's signing address. If that key's account moves to real code, signed mints for the claim fail; an EIP-7702 delegation keeps working.

## Evidence

- [mintSignature](https://etherscan.io/address/0x85c71e0bde93a1719b1be9358172ad472090217c#code) recovers the signature with ECDSA and requires it to match the claim's stored signing address.
- A [signed mint](https://etherscan.io/tx/0x347fffb9124e032020d9615c616f20726c7118239d0e6455087352bb2025f0eb) went through this contract for a claim whose signing address is a key account.
- [updateClaim](https://etherscan.io/address/0x85c71e0bde93a1719b1be9358172ad472090217c#code) lets an admin of the creator's contract replace a claim's signing address.

## Reviewer notes

### Mechanism

mintSignature (ERC1155LazyPayableClaim.sol, lines 278-304) reads the claim, checks its dates and that a signing address is set (_validateMintSignature, LazyPayableClaim.sol 188-193), then _checkSignatureAndUpdate (216-225) recovers the signature with ECDSA and reverts with InvalidSignature unless it equals claim.signingAddress. The signing address is set per claim by initializeClaim (line 74) and replaced by updateClaim (lines 84-117, line 112); both require msg.sender to be an admin of the creator's contract (creatorAdminRequired, LazyPayableClaim.sol 65-69). Mints pay the claim's cost to the creator's receiver and leave Manifold's fee in this contract, which its admins withdraw (line 79). The example signed mint is for creator 0xd2758bf8991a12a9120fc5f8d3ead41754e0474f, instance 77076720; that claim is sold out (8 of 8) and ended in 2023, and its signing address 0x0c6a2f296c9694f1b3184647aa78407c9b5028d5 has no code and nonce 0 at the block. Which claims carry a signing address and are open at the block needs the claim events and is not read here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signing address with code: _checkSignatureAndUpdate has none (LazyPayableClaim.sol lines 216-225).
- Ruled out: a fixed gas amount for the recovery: it uses OpenZeppelin ECDSA.recover, which forwards all gas.
- Ruled out: the old note's setter setMembershipAddress: it sets the fee-waiver membership contract, not a signing key (lines 87-89); the key is the per-claim signing address.
- Ruled out: a closed path: any creator admin can open a new claim with a signing address or update an existing one, so signed minting can always be used again.
- Ruled out: a direct path: a creator admin can still airdrop tokens of a claim without a signature (line 306-307), but buyers cannot mint by themselves on a signed claim (mint, mintBatch and mintProxy revert when a signing address is set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
