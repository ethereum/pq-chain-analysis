---
id: floorstore-8b37dbb9-rotate-signer-before-migrating
format: 2
title: Pack sales stop if the store's signing key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  name: FloorStore
  code: verified
  code_url: https://etherscan.io/address/0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2abe3fc24e45966d995a19d15621d8d5bbf2a180'
value:
  usd: 487
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing key with setSigningAddress before the current signing key's account moves to real code.
evidence_level: source
checks:
- id: gate
  source: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  file: contracts/FloorStore.sol
  line: 45
  has: external payable requiresAllowlist(signature, packId, accountId)
  says: mintPack, which takes ETH, runs the signature check
  for:
  - what
- id: recover
  source: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  file: contracts/mason/utils/EIP712Common.sol
  line: 58
  has: address recoveredAddress = digest.recover(signature);
  says: the approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  file: contracts/mason/utils/EIP712Common.sol
  line: 60
  has: if (recoveredAddress != signingKey) revert InvalidSignature();
  says: the recovered address must be the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: price
  source: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  file: contracts/FloorStore.sol
  line: 53
  has: if (msg.value < config.salePrice) revert NotEnoughFunds();
  says: a purchase pays the pack's price in ETH
  for:
  - what
  - whose
- id: key
  storage: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  slot: '0x3'
  is: '0x000000000000000000000000789c6798c2b626eaf2061ddceb87a6e9dc8b6d38'
  says: the stored signing key is 0x789c...6d38
  for:
  - action
  - evidence-1
  - what
- id: keycode
  code: '0x789c6798c2b626eaf2061ddceb87a6e9dc8b6d38'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: setter
  source: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  file: contracts/FloorStore.sol
  lines:
  - 110
  - 114
  has: function setSigningAddress( address _signingAddress ) external onlyOperatorsAndOwner { signingKey = _signingAddress;
    }
  says: setSigningAddress replaces the signing key, for the owner or an operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who
  source: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  file: contracts/mason/utils/Administrable.sol
  line: 26
  has: if (owner() != msg.sender && !hasRole(OPERATOR_ROLE, msg.sender))
  says: onlyOperatorsAndOwner admits the owner or an operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  fn: owner()(address)
  is: '0x2abe3fc24e45966d995a19d15621d8d5bbf2a180'
  says: the owner is set, not zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x2abe3fc24e45966d995a19d15621d8d5bbf2a180'
  is: 77
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: ops
  call: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: 0
  says: no account holds the operator role
  for:
  - notes
- id: mint
  tx: '0xcafb8e04ec2d8fc91f0c83a91b02d030a70aed1486d0c7e8480036484472ce9b'
  to: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  ok: true
  says: a signed purchase succeeded
  for:
  - evidence-3
- id: pack
  call: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  fn: getConfig(string)((address,uint64,uint64,bool,bool))
  args:
  - b3cf5ecc-bfbd-4a54-b0dc-51e7c7c9fd0f
  is:
  - '0xf0ba876cf0c4b554de50b3f1b92c9400208aada8'
  - 15000000000000000
  - 1
  - true
  - true
  says: the pack of that purchase is configured and active at the block, at 0.015 ETH
  for:
  - evidence-3
- id: withdraw
  source: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  file: contracts/FloorStore.sol
  lines:
  - 102
  - 104
  has: function withdraw() external onlyOperatorsAndOwner { Address.sendValue(payable(treasuryAddress), address(this).balance);
  says: the owner withdraws the whole balance to the treasury
  for:
  - whose
- id: treasury
  storage: '0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28'
  slot: '0x9'
  is: '0x0000000000000000000000002abe3fc24e45966d995a19d15621d8d5bbf2a180'
  says: the treasury is the owner's address
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8b37dbb9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FloorStore: each pack purchase needs an ECDSA approval from one stored signing key; the owner
    (nonce 77) replaces it with setSigningAddress. PQ-17 migration notice, INFORMATIONAL (re-rated from LOW); the
    0.27 ETH is the operator''s sale proceeds. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requiresAllowlist (EIP712Common.sol:58-60) reverts unless recover == signingKey (slot 3, 0x789c...6d38); setSigningAddress (FloorStore.sol:110-114) is owner/operator; cited mint used pack b3cf5ecc, active at block"
  claims: "4c6bd7cecc1cdf2a6e9d0c43e262b30c7c84b251375ca0b6f9b721561194695c"
related: []
---

## What happens

This store sells packs for ETH; each purchase needs an approval signed with ECDSA by one stored signing key. If that key's account moves to real code, every purchase is refused; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [requiresAllowlist](https://etherscan.io/address/0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28#code) recovers the approval with ECDSA and reverts unless it comes from the stored signing key.
- [setSigningAddress](https://etherscan.io/address/0x8b37dbb9d6ecf1748e89f35bf6f181f33193cb28#code) lets the owner or an operator replace that key.
- [A purchase](https://etherscan.io/tx/0xcafb8e04ec2d8fc91f0c83a91b02d030a70aed1486d0c7e8480036484472ce9b) signed by the stored key succeeded; its pack is still active.

## Reviewer notes

### Mechanism

mintPack (FloorStore.sol line 41-58) runs the requiresAllowlist modifier (EIP712Common.sol lines 36-62): it reverts if signingKey is unset, builds an EIP-712 digest of the buyer, pack id and account id, recovers the signer with the Solady-style ECDSA library (staticcall to precompile 0x01 forwarding gas()), and reverts with InvalidSignature unless the recovered address equals signingKey. Then it checks the pack config is configured and active and that msg.value covers the price, and calls airdropSingle on the pack contract. signingKey is storage slot 3, 0x789c6798c2b626eaf2061ddceb87a6e9dc8b6d38 at the block: no code, nonce 0 (a signing key that never sent a transaction, presumed live). setSigningAddress (lines 110-114) is onlyOperatorsAndOwner; owner() is 0x2abe3fc24e45966d995a19d15621d8d5bbf2a180 (no code, nonce 77) and OPERATOR_ROLE has no members. The pack from the cited purchase is configured and active at the block, price 0.015 ETH; nothing called the store in the 90 days to the block. The 0.27 ETH held is sale proceeds that withdraw (line 102-104) sends to the treasury, slot 9, which is the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the ECDSA library only calls precompile 0x01 and the modifier compares the result with signingKey.
- Ruled out: a fixed gas amount: the library forwards gas() to the precompile, so nothing breaks under the change with nobody migrating.
- Ruled out: a direct purchase without a signature: mintPack is the only function that mints, and it always runs requiresAllowlist; the buyer itself signs nothing.
- Ruled out: an unset or already migrated key: slot 3 holds 0x789c...6d38, which has no code at the block.
- Ruled out: a closed path: the pack of the cited purchase is active at the block, and the owner can configure more with setConfig.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
