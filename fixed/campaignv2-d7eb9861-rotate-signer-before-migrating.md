---
id: campaignv2-d7eb9861-rotate-signer-before-migrating
format: 2
title: Campaign payouts and refunds stop if the operator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the operator account moves to real code, and two admins can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  name: CampaignV2
  code: verified
  code_url: https://etherscan.io/address/0x7577785fddf55e07c1352f2008f0aa5d4d60b332#code
  proxy_of: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  copies: 1
  upgradeable: 'yes'
  admin: '0xde670410d2af06dd63486a0a00ceda0384db2d80'
value:
  usd: 10
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Ask the two admins to replace the operator with setOpertor before moving that account to real code.
evidence_level: source
checks:
- id: compare
  source: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  file: contracts/CampaignV2.sol
  lines:
  - 601
  - 611
  has: address signer = getSignerAddress(ethSignedMessageHash, signature); return operator == signer;
  says: the recovered signer must equal the stored operator for the call to pass
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  file: ECDSAUpgradeable.sol
  lines:
  - 139
  - 139
  has: address signer = ecrecover(hash, v, r, s);
  says: signatures are recovered with the ecrecover precompile only, no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  file: contracts/CampaignV2.sol
  lines:
  - 326
  - 334
  has: if (verifySignatureAndUpdateNonce(messageHash, signature) == false) { revert InvalidSignature();
  says: the deposit refund reverts unless the operator's signature verifies
  for:
  - what
- id: claimm
  source: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  file: contracts/CampaignV2.sol
  lines:
  - 373
  - 375
  has: if (verifySignatureAndUpdateNonce(getMessageHash(msg.sender, data), signature) == false) { revert InvalidSignature();
    }
  says: claimMergeReward reverts unless the operator's signature verifies
  for:
  - what
- id: claimr
  source: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  file: contracts/CampaignV2.sol
  lines:
  - 449
  - 451
  has: if (verifySignatureAndUpdateNonce(getMessageHash(msg.sender, data), signature) == false) { revert InvalidSignature();
    }
  says: claimReward reverts unless the operator's signature verifies
  for:
  - what
- id: rotate
  source: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  file: contracts/CampaignV2.sol
  lines:
  - 283
  - 287
  has: function setOpertor( address _operator ) external onlyAdmins { operator = _operator; }
  says: setOpertor writes the operator key; only the admins may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminsgate
  source: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  file: contracts/CampaignV2.sol
  lines:
  - 88
  - 99
  has: if (memAdmins[idx] == msg.sender)
  says: onlyAdmins requires the caller to be one of the stored admins
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator
  storage: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  slot: 161
  is: '0x000000000000000000000000e6d43da25f2a2c92e69dc8cd14896e0603cfc504'
  says: the stored operator address that the recovered signer is compared with
  for:
  - what
- id: operatorkey
  code: '0xe6d43da25f2a2c92e69dc8cd14896e0603cfc504'
  is: empty
  says: the operator account is a plain account with no real code at the block
  for:
  - notes
- id: admins
  storage: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  slot: 159
  is: 2
  says: the admins list that can rotate the key has two entries
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin0
  storage: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  slot: '0x0bc14066c33013fe88f66e314e4cf150b0b2d4d6451a1a51dbbd1c27cd11de28'
  is: '0x0000000000000000000000004ebc5728224e067f27b6fa83199a2fe01ebf5496'
  says: the first admin
  for:
  - notes
- id: admin1
  storage: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  slot: '0xbc14066c33013fe88f66e314e4cf150b0b2d4d6451a1a51dbbd1c27cd11de29'
  is: '0x000000000000000000000000b8d61dc88c4cb9e4590992a2e3a70bd75a187989'
  says: the second admin
  for:
  - notes
- id: paused
  storage: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  slot: 163
  is: 0
  says: the contract is not paused, so the signed paths are live
  for:
  - notes
- id: nonce
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getNonce()(uint72)
  is: 225
  says: the counter that each signed call advances stands at 225
  for:
  - what
- id: idle
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getNonce()(uint72)
  at: 21182999
  is: 225
  says: the counter was already 225 at block 21,182,999, so no signed call succeeded in the 730 days before the
    review block
  for:
  - what
- id: idlestart
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getNonce()(uint72)
  at: 19244999
  is: 218
  says: the counter was 218 at block 19,244,999, so the signed path was in use between the two blocks
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  is: 9097707
  says: the USDT held equals campaigns 2-4's remaining amounts (495,823 + 2,092,828 + 6,509,056)
  for:
  - evidence-3
  - whose
- id: camp2
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getCampaignInfo(uint24)(address,address,uint256,uint32,uint32)
  args:
  - 2
  is:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '0xB8D61dc88c4cb9e4590992a2e3a70bd75a187989'
  - 495823
  - 1699024040
  - 0
  says: campaign 2's remaining USDT and its owner
  for:
  - evidence-3
  - whose
- id: camp3
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getCampaignInfo(uint24)(address,address,uint256,uint32,uint32)
  args:
  - 3
  is:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '0xB8D61dc88c4cb9e4590992a2e3a70bd75a187989'
  - 2092828
  - 1699713116
  - 1702132326
  says: campaign 3's remaining USDT and its owner
  for:
  - evidence-3
  - whose
- id: camp4
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getCampaignInfo(uint24)(address,address,uint256,uint32,uint32)
  args:
  - 4
  is:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '0xB8D61dc88c4cb9e4590992a2e3a70bd75a187989'
  - 6509056
  - 1700556681
  - 0
  says: campaign 4's remaining USDT and its owner
  for:
  - evidence-3
  - whose
- id: camp0
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getCampaignInfo(uint24)(address,address,uint256,uint32,uint32)
  args:
  - 0
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0xB8D61dc88c4cb9e4590992a2e3a70bd75a187989'
  - 427608259998258
  - 1699023599
  - 0
  says: campaign 0's remaining ETH and its owner
  for:
  - evidence-3
  - whose
- id: camp5
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getCampaignInfo(uint24)(address,address,uint256,uint32,uint32)
  args:
  - 5
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x4EBC5728224e067f27b6fa83199A2fE01eBf5496'
  - 1000000000000
  - 1702315063
  - 1704077999
  says: campaign 5's remaining ETH and its owner
  for:
  - evidence-3
  - whose
- id: camp1
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: getCampaignInfo(uint24)(address,address,uint256,uint32,uint32)
  args:
  - 1
  is:
  - '0x6982508145454Ce325dDbE47a25d4ec3d2311933'
  - '0xB8D61dc88c4cb9e4590992a2e3a70bd75a187989'
  - 5000000000000000000000
  - 1699023851
  - 0
  says: campaign 1's recorded PEPE amount
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  is: 428608259998258
  says: the ETH held equals campaigns 0 and 5's remaining amounts (427,608,259,998,258 + 1,000,000,000,000)
  for:
  - evidence-3
  - whose
- id: pepe
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  is: 5372320000000000000000
  says: the PEPE held is campaign 1's 5,000 plus 372.32 more
  for:
  - notes
- id: allgas
  bytecode: '0x7577785fddf55e07c1352f2008f0aa5d4d60b332'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the runtime code's call to the signature precompile pushes address 0x01 and forwards all remaining gas,
    not a literal amount
  for:
  - notes
- id: upgradeowner
  call: '0xde670410d2af06dd63486a0a00ceda0384db2d80'
  fn: owner()(address)
  is: '0x4EBC5728224e067f27b6fa83199A2fE01eBf5496'
  says: the proxy's admin contract is owned by admins[0], so the code can be upgraded
  for:
  - notes
- id: ozowner
  call: '0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2'
  fn: owner()(address)
  is: '0x08163d215C604b70809e5EBcf1dB86b81727109d'
  says: the unused OpenZeppelin owner, which gates no function of this contract
  for:
  - notes
- id: admin0live
  nonce: '0x4ebc5728224e067f27b6fa83199a2fe01ebf5496'
  min: 1
  says: the first admin has sent transactions, a live key
  for:
  - notes
- id: admin1live
  nonce: '0xb8d61dc88c4cb9e4590992a2e3a70bd75a187989'
  min: 1
  says: the second admin has sent transactions, a live key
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
- who: r-d7eb9861, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CampaignV2 proxy, the live deployment of implementation 0x7577785f (removed as an uninitialized
    implementation): campaign deposits exit only through three functions gated on an ECDSA signature recovering
    to the stored operator (slot 161, a live key account), which two admins can replace with setOpertor. INFORMATIONAL
    PQ-17 notice with impact funds-locked, not LOW: if the operator account takes real code, every claim and withdrawal
    fails until the admins rotate the key. Idle since before block 21,182,999 (the signed-call nonce is the same
    there and at the block); the held value is USDT matching campaigns 2-4 exactly and ETH matching 0 and 5, with
    users'' unpriced refundable balances in other campaigns noted in the card. The verified source compiles byte-identical
    to the deployed runtime, so the storage layout is pinned. Refuter agreed and found the users'' refundable campaigns
    himself; no corrections.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the three paying paths gate on an ECDSA recovery matching the stored operator, only the two-entry admins list can replace it with setOpertor, and the held USDT and ETH equal the named campaigns' remaining amounts exactly"
  claims: "f584a35554cf6a49a7015b36892548e5c36950837e5d07f9cb22e5c47faf647e"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the two admins replace the operator with setOpertor before or after that account takes code (a plain caller check, no signature), and the vouch is a second way for the three paying paths; the payouts are general calls, so nothing else locks'
related: []
---

## What happens

This contract pays campaign rewards and refunds deposits only on an ECDSA signature that recovers to the operator address it stores. If that account moves to real code, every claim and withdrawal fails until the two admins replace the key. Its last accepted signed call was more than two years ago.

## Evidence

- The [verified source](https://etherscan.io/address/0x7577785fddf55e07c1352f2008f0aa5d4d60b332#code) recovers each signature with ecrecover and accepts it only when it matches the stored operator.
- [setOpertor](https://etherscan.io/address/0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2#code) replaces the operator; only an address in its two-entry admins list may call it.
- Its USDT [balance](https://etherscan.io/address/0xd7eb9861bbafd3c072e8e71e0f0703d055db92f2) equals campaigns 2, 3 and 4's remaining amounts exactly, and its ETH equals campaigns 0 and 5's.

## Reviewer notes

### Mechanism

The paying paths are withdrawFundCampaign (line 326), claimMergeReward (351) and claimReward (427). Each first calls verifySignatureAndUpdateNonce (lines 601-611): it hashes keccak256(nonce, msg.sender, data) as an Ethereum signed message and recovers the signature with ECDSAUpgradeable.recover (line 617, a plain ecrecover; the runtime code's only precompile-0x01 call forwards all remaining gas). The call passes only when the recovered address equals the stored operator (line 610); otherwise the three functions revert InvalidSignature (lines 333, 374, 450). No other function moves held funds out: no sweep or rescue path. setOpertor (lines 283-287) writes the operator variable; only an address in the admins array may call it (_checkAdmins, lines 88-100): two entries at the block, neither the operator, so the key holder cannot rotate alone (checks admin0, admin1, admin0live, admin1live). Under EIP-8151 the precompile returns nothing when the recovered account holds real code, so all three paths revert with the key unchanged; an EIP-7702 delegation still recovers. The way out: have an admin set a new operator before migrating that account, or upgrade first (the proxy's admin contract is owned by admins[0], check upgradeowner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas (the study's other root issue): the recovery call forwards all remaining gas, not a literal amount (bytes 0x60019060a0016020604051602081039080840390855afa occur once; check allgas).
- Ruled out: An ERC-1271 path for an operator with code: none - the only check is the ecrecover comparison at line 610 (checks compare, ecdsa).
- Ruled out: The re-check root issue does not fit: the operator's signature is verified inside the paying call, not after another party acted on it.
- Ruled out: The OZ owner() (check ozowner) gates no function here; the proxy admin contract is owned by admins[0] (check upgradeowner), so an upgrade is also available.
- Ruled out: Nothing fails with nobody migrating: the recovery forwards all gas, so the higher price only lands on the sender's gas budget; no replay of a real transaction exists here to make that a separate finding.
- Ruled out: State at the block: not paused (check paused); the operator is a plain account (check operatorkey); the signed counter was 225 at the review block and already 225 before block 21,182,999, 218 before block 19,244,999 - the last accepted call lies between them (checks nonce, idle, idlestart).
- Ruled out: Whose funds: the balances match the campaigns' recorded amounts - USDT 9,097,707 equals campaigns 2-4, ETH equals campaigns 0 and 5, the other tokens their campaigns' amounts (PEPE 372.32 above campaign 1's) - campaign owners' deposits and claimers' rewards (checks usdt, eth, and the campaign reads).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
