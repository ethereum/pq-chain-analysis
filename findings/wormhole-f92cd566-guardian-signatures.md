---
id: wormhole-f92cd566-guardian-signatures
format: 2
title: Wormhole Solana bridge pays out locked tokens on 13 guardian signatures
status: confirmed
severity: HIGH
justification: Thirteen forged guardian keys pay out locked tokens; with no owner or upgrade, only 13 guardians acting can fix it.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xf92cd566ea4864356c5491c177a430c222d7e678"
  name: "Wormhole"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf92cd566ea4864356c5491c177a430c222d7e678#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 356072
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have 13 guardians sign transfers that pay the locked tokens out to their owners, and tell users to stop locking tokens here.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 142
  has: require(ecrecover(parsed_vaa.hash, v, r, s) == guardian_set.keys[index], "VAA signature invalid");
  says: each signature is recovered with ecrecover and must give the guardian at its index; there is no other branch
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 130
  has: require(((guardian_set.keys.length * 10 / 3) * 2) / 10 + 1 <= len_signers, "no quorum");
  says: 'a message needs signatures from ((n*10/3)*2)/10+1 guardians: 13 of 19'
  for:
  - what
  - evidence-1
- id: rotate
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 94
  - 96
  has: require(parsed_vaa.guardian_set_index == guardian_set_index, "only the current guardian set can change the
    guardian set");
  says: a guardian-set change must be signed by the current set
  for:
  - evidence-3
  - notes
- id: update
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 149
  - 168
  has: guardian_sets[old_guardian_set_index].expiration_time = uint32(block.timestamp) + guardian_set_expirity;
  says: vaaUpdateGuardianSet installs the new set and gives the old one an expiration time
  for:
  - evidence-3
  - notes
- id: payout
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 208
  has: IERC20(token_address).safeTransfer(target_address, amount);
  says: a transfer message pays out locked Ethereum tokens
  for:
  - what
  - evidence-2
  - justification
  - action
- id: lock
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 252
  has: IERC20(asset).safeTransferFrom(msg.sender, address(this), amount);
  says: lockAssets takes the caller's tokens into the bridge
  for:
  - whose
  - evidence-2
  - action
- id: noowner
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 15
  has: contract Wormhole is ReentrancyGuard {
  says: the bridge inherits no owner or admin role
  for:
  - evidence-3
  - justification
  - action
- id: idx
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: guardian_set_index()(uint32)
  is: '1'
  says: the current guardian set is set 1
  for:
  - what
  - evidence-1
- id: set1
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - '1'
  is:
  - - '0x187727cdd17c8142fe9b29a066f577548423af0e'
    - '0xe4276d2ef965b37a492c5f0f85e9a558f82895bd'
    - '0x854e8be1ee471e70a152b3fbb093057efbb9e20f'
    - '0x43f98818f1f0e93a921c2a74ed868213946a3580'
    - '0x79071c82011b4a542c7d67f290ef4181ce6b2b0f'
    - '0x7580aa7e036dc199bf0e152c71004716ae0aa747'
    - '0xe7af00e4b5f69b8e8e49adbe7b1a2b6bdd81f346'
    - '0xc155a290149bb2f58332aba8dc31217df483501e'
    - '0xf73c0e6f9a242b3564f9e65fbd94fcbc332a0deb'
    - '0x1fca1307c7beef596f209cf393f3d50d41e4a0f9'
    - '0xf51a742452e9c2b4bd131a934c10f97b80455669'
    - '0xe0718fca4dc271f4ef43ff624a6b730a339ef104'
    - '0x1bb88a04dda307bc4f5e97c4856c068d1a4182a8'
    - '0x5cf8ca288d9077160ff9d6583b63aa20eff40b7d'
    - '0xde2e046412ebcc6563831aa7a9b2104e0c58b351'
    - '0x4ed7abb1408f91058bfedac3caecb03f8ec22c1b'
    - '0xe3727bbc8342f631ec9a20d8a6fb44fe97c6dfcd'
    - '0x9f09c8e49757486e98887b49373620290d963729'
    - '0xe263fdfedf000121046578253312861e83f28bd5'
  - '0'
  says: set 1 has 19 guardians and no expiration time
  for:
  - what
  - evidence-1
- id: slot
  storage: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty: the bridge is not a proxy'
  for:
  - evidence-3
  - justification
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf92cd566ea4864356c5491c177a430c222d7e678'
  is: '217227939'
  says: the bridge holds 2.17227939 WBTC
  for:
  - what
  - evidence-2
  - notes
- id: last
  tx: '0x76744f27958864c9955c95fe81461f1d8f5d3cef4dd25362bae45afd1450fb79'
  to: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  ok: true
  says: a submitVAA in block 26,259,430 succeeded
  for:
  - notes
- id: locktx
  tx: '0xa653c1f57fc461f822e49fb36ec0f11d4fb78dcbc2332121a707d3bbf6564533'
  to: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  ok: true
  says: a lockAssets call in block 26,335,260 succeeded
  for:
  - notes
- id: incoming
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 183
  - 198
  has: require(target_chain == CHAIN_ID, "transfer must be incoming");
  says: a transfer message is for a transfer from another chain to Ethereum; a token from another chain is minted
    as a wrapped asset
  for:
  - what
  - evidence-2
- id: solana
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 303
  has: please use lockETH to transfer ETH to Solana
  says: the bridge's own message names Solana as where locked ETH goes
  for:
  - what
- id: expiry
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 128
  has: guardian_set.expiration_time == 0 || guardian_set.expiration_time > block.timestamp
  says: a set with expiration time 0 never expires
  for:
  - what
  - notes
- id: wa1
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: isWrappedAsset(address)(bool)
  args:
  - '0xabaddd54181facd35f36c990096b189eaa70aea0'
  is: true
  says: 0xabaddd54181facd35f36c990096b189eaa70aea0 is a wrapped asset this bridge deployed
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2639a-307f-7309-abd8-a6f530e1b1f2, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 13 of 19 set-1 guardians, ecrecover only (Wormhole.sol 130, 142), pay any held token (208); only ReentrancyGuard, slot empty; set 1 current, no expiry: live"
  claims: "681501ab742160f4cd90dda70b15f90d57099870133f8fa8d8e87aa6dadabf2f"
related: []
---

## What happens

This Wormhole bridge to Solana holds tokens users locked and pays them out, or mints wrapped tokens, when 13 of its 19 guardians sign a message with ECDSA. A quantum attacker who derives 13 guardian keys can sign payouts of everything it holds to any address. Nothing can change that check.

## Evidence

- [parseAndVerifyVAA](https://etherscan.io/address/0xf92cd566ea4864356c5491c177a430c222d7e678#code) requires ECDSA signatures of 13 of the 19 guardians of set 1, each recovered with ecrecover.
- A signed transfer message [pays out locked tokens](https://etherscan.io/address/0xf92cd566ea4864356c5491c177a430c222d7e678#code) to its target; the bridge holds 2.17 WBTC among others.
- The [bridge](https://etherscan.io/address/0xf92cd566ea4864356c5491c177a430c222d7e678#code) has no owner and no upgrade; a new guardian set is again ECDSA keys, signed by the current set.

## Reviewer notes

### Mechanism

submitVAA (Wormhole.sol 89-105) calls parseAndVerifyVAA (109-147): the named set must not have expired (128); 13 signatures are needed for the 19 keys of set 1 (130); each, in ascending index order, must ecrecover to the guardian at its index (142). Action 0x10 mints a wrapped asset for a foreign token or pays an Ethereum token out to the target address (208); action 0x01 installs a new set signed by the current set, of ECDSA addresses again. The path is live: set 1 is current and has no expiration time, and no function pauses submitVAA. The contract inherits only ReentrancyGuard and the EIP-1967 slot is empty: nothing can change the verification. The guardians' public keys are recoverable from the signatures in redeemed messages. lockAssets succeeded in block 26,335,260 and submitVAA in block 26,259,430.

Rated HIGH (exposure rubric, steps 2 and 3). The current core bridge and the NTT managers are MEDIUM because an act changes their check: a guardian-signed upgrade of the core bridge, an owner's upgrade or added verifier in a manager. This bridge has no owner and no upgrade, and a new guardian set is ECDSA again, so no act changes its check. The only fix is to empty it: 13 of 19 independent guardians sign the locked tokens out, or every holder redeems, which takes the same signatures. That is many independent parties, so no fix can be counted on. Not CRITICAL: the guardian keys are presumed live, and their quorum can still pay everything out.

### Checks

- eth_getCode at block 26,600,000: 9,648 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xf92cd566ea4864356c5491c177a430c222d7e678: verified, name Wormhole
- value at block 26,600,000: 0.00 ETH + 15 priced tokens = $356,072
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.
- The current core bridge (0x98f3c9e6e3face36baad05fe09d375ef1464288b) is another contract, with its own card.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader of another model family (task #1700) against the verified source and at block 26,600,000. HIGH kept by steps 2 and 3 of the exposure rubric: no owner and no upgrade, and the only fix needs 13 guardians. "First" dropped from the title and text (no check backs it); the live state added.
