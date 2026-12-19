---
id: cybergorillas-1e1b4e12-signed-shortcut-lost
format: 2
title: Cyber Gorillas holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  name: CyberGorillas
  code: verified
  code_url: https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code
  copies: 1
  upgradeable: 'no'
  admin: '0x920c45c8b55ef02ecccd7e321e45077d858aec31'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and permitAll stop once their account takes real code; approve and setApprovalForAll
  by a direct call still work.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  line: 203
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer's address with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  line: 207
  has: require(recoveredAddress == owner || isApprovedForAll[owner][recoveredAddress], "INVALID_SIGNER");
  says: permit accepts the recovered address only as the token's owner or its operator
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permitall-recover
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  lines:
  - 236
  - 241
  has: (recoveredAddress != address(0) && recoveredAddress == owner) || isApprovedForAll[owner][recoveredAddress],
  says: permitAll compares the recovered address with the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  line: 188
  has: require(block.timestamp <= deadline, "PERMIT_DEADLINE_EXPIRED");
  says: the deadline the signer picks is the time guard on permit
  for:
  - notes
- id: no-1271
  bytecode: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-pause
  selector: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: paused()
  absent: true
  says: the deployed code has no paused() function
  for:
  - notes
- id: approve-direct
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  lines:
  - 103
  - 111
  has: require(msg.sender == owner || isApprovedForAll[owner][msg.sender], "NOT_APPROVED");
  says: approve lets the token's owner set a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approveall-direct
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  lines:
  - 113
  - 117
  has: isApprovedForAll[msg.sender][operator] = approved;
  says: setApprovalForAll sets an operator for the caller by a direct call
  for:
  - action
  - evidence-2
  - what
- id: approve-fn
  selector: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - evidence-2
- id: approveall-fn
  selector: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: setApprovalForAll(address,bool)
  says: the deployed code has setApprovalForAll
  for:
  - evidence-2
- id: permitall-live
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: permitAll(address,address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x21b321660d782673492dada0d0414cae08218948'
  - '0x000000000000000000000000000000000000bEEF'
  - 4000000000
  - 28
  - '0x7bae454b99975280570545d8b8a1005dd2de8b73f42bb54691305967da7cae07'
  - '0x5913bdf076530669b1fef25cb38402ea9b09ac9f1b51bd6b793649a8d2f01004'
  is: 0x
  says: at the block permitAll accepts a fresh ECDSA signature from the owner it names
  for:
  - evidence-3
- id: permit-nonowner
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: permit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 4000000000
  - 27
  - '0x824e992261a6b3fd549ccb742b09a5eb80dbecabbd87c372429c55e7d0adb313'
  - '0x6495d1f2bb2c32da9d5e56b59ecb1cb8859f6ed5148fd72e734aef856db1adbe'
  reverts_with: INVALID_SIGNER
  says: a permit signed by a key that is not token 1's owner reverts in the deployed code
  for:
  - evidence-3
- id: owner-slot
  storage: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  slot: '0xabd6e7cb50984ff9c2f3e18a2660c3353dadf4e3291deeb275dae2cd1e44fe05'
  is: '0x18e9c370e0eed38964e9fea88533154a89fd7ecb'
  says: the storage slot permit reads for token 1 holds that token's owner
  for:
  - evidence-3
- id: permit-live
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: permit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 4000000000
  - 27
  - '0x824e992261a6b3fd549ccb742b09a5eb80dbecabbd87c372429c55e7d0adb313'
  - '0x6495d1f2bb2c32da9d5e56b59ecb1cb8859f6ed5148fd72e734aef856db1adbe'
  override:
    '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821':
      stateDiff:
        '0xabd6e7cb50984ff9c2f3e18a2660c3353dadf4e3291deeb275dae2cd1e44fe05': '0x00000000000000000000000021b321660d782673492dada0d0414cae08218948'
  is: 0x
  says: the same permit succeeds once the token's owner is set to its signer
  for:
  - evidence-3
  - what
- id: supply
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: totalSupply()(uint256)
  is: 2411
  says: 2,411 tokens exist to be approved at the block
  for:
  - whose
- id: holder
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x18e9c370e0eed38964e9fea88533154a89fd7ecb'
  says: token 1 belongs to a holder other than the contract
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e1b4e12, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CyberGorillas 0x1e1b4e12 (verified ERC-721, not upgradeable): permit and permitAll accept only
    a holder''s ECDSA signature (no ERC-1271 selector in the code), so a holder whose account takes real code loses
    the signed approval route; approve and setApprovalForAll by a direct call still work. Live at the block: a permitAll
    signed by its named owner returns, a permit signed by a non-owner reverts INVALID_SIGNER, and a permit succeeds
    when the token''s owner is stubbed to its signer. PQ-19 INFORMATIONAL confirmed. The presale signer is a separate
    filed card (cybergorillas-1e1b4e12-rotate-signer-before-migrating); the same permit is also an ECDSA-only holder
    signature a CRQC could forge (PQ-1), noted for the lead, not part of this row. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and permitAll recover with ecrecover and require the signer to be the owner or an operator; approve and setApprovalForAll work by direct call; the signed path is live."
  claims: "83604aa19d348cc124b9ba76e1e697dab05496a2eac2483d4b72ecbe100998f9"
related: []
---

## What happens

Holders approve a spender with an ECDSA-signed permit or permitAll. A holder whose account takes real code can no longer sign for itself; an EIP-7702 delegation keeps it. The signed path is live. A direct approve or setApprovalForAll call still works, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) and [permitAll](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) recover the signature with ecrecover and accept it only as the token's owner or an operator.
- [approve](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) and [setApprovalForAll](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) need no signature: the holder calls them directly.
- [The signed path](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#readContract) is live: a permitAll call signed by its owner returns, while a permit signed by another key reverts.

## Reviewer notes

### Mechanism

permit (ERC721.sol 180-213) builds an EIP-712 digest from DOMAIN_SEPARATOR, PERMIT_TYPEHASH, the spender, tokenId, nonces[tokenId]++ and the deadline, recovers the signer with ecrecover (203) and requires it to be non-zero and either ownerOf[tokenId] or an operator approved for all (207), then sets getApproved[tokenId] (210). permitAll (215-247) does the same with the owner as an argument and noncesForAll[owner]++ (236-244). Neither function is overridden in CyberGorillas.sol and neither has a modifier; the deployed code has no paused() function, and the only guards are the signer's deadline (188, 223) and the per-token or per-owner nonce, so the path is live: totalSupply is 2,411 and token 1 has an owner, a permitAll call signed by its owner returns without reverting, a permit signed by a key that is not token 1's owner reverts INVALID_SIGNER, and the same permit succeeds when the token's owner is set to its signer. approve (103-111) lets the owner approve directly and setApprovalForAll (113-117) sets an operator for msg.sender, so the same acts need no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's own signature stops counting here; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: the deployed code holds neither the 1626ba7e nor the 20c13b0b selector, and permit compares the recovered address with the owner directly (ERC721.sol 203-207).
- Ruled out: a dormant or closed path: permit has no modifier and the code has no paused() function; at the block a permitAll call signed by its owner succeeds and a permit signed by a non-owner reverts INVALID_SIGNER.
- Ruled out: a holder left with no way to act: approve and setApprovalForAll are direct calls (ERC721.sol 103-117) and their selectors are in the deployed code; the holder's own transaction also moves the token (transfer 74-93, transferFrom 119-147).
- Ruled out: the presale signer: isWhitelisted compares the recovered address with the stored passwordSigner (CyberGorillas.sol 101-106, 119-122); that is this address's other card, a different root issue.
- Ruled out: a rated issue under the change: ecrecover is Solidity's builtin, which forwards all gas, and the study's tables list no replay or recovery for this code.
- Ruled out: another root issue on the same permit: the ECDSA-only check also lets a forged holder key approve a spender and move the token, which is a quantum-exposure card of its own, not this notice.
- Ruled out: copies: the dossier lists no other address running this code, and this address is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
