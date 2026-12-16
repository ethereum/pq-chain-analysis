---
id: caloriereadytoken-604b1a24-signed-shortcut-lost
format: 2
title: CREADY holders whose accounts take real code lose signed approvals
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
  address: '0x604b1a248d4140fe7cb047742875c82c23e670d6'
  name: CalorieReadyToken
  code: verified
  code_url: https://etherscan.io/address/0x0a812e697e5bda767c8aa11613bb411fe77d7a73#code
  proxy_of: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdcfbe6dab7fdb10349daadc25286e6a15355ec8f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: symbol
  call: '0x604b1a248d4140fe7cb047742875c82c23e670d6'
  fn: symbol()(string)
  is: CREADY
  says: the token's symbol is CREADY
  for:
  - what
- id: supply
  call: '0x604b1a248d4140fe7cb047742875c82c23e670d6'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: paused
  call: '0x604b1a248d4140fe7cb047742875c82c23e670d6'
  fn: paused()(bool)
  is: false
  says: the token is not paused at this block
  for:
  - what
- id: permit-fn
  selector: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation behind the proxy has the permit function
  for:
  - evidence-1
  - what
- id: permit-reaches
  call: '0x604b1a248d4140fe7cb047742875c82c23e670d6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x62791302'
  says: permit is reachable through the proxy and rejects an expired deadline
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered signer must equal the named owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  fn: approve(address,uint256)
  says: the implementation has the direct approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the allowance of the direct caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x604b1a248d4140fe7cb047742875c82c23e670d6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: a direct approve call succeeds through the proxy at this block
  for:
  - evidence-2
  - what
- id: delegatesig-fn
  selector: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the signed delegateBySig function
  for:
  - evidence-3
  - what
- id: delegatesig-reaches
  call: '0x604b1a248d4140fe7cb047742875c82c23e670d6'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4683af0e'
  says: delegateBySig is reachable through the proxy and rejects an expired signature
  for:
  - evidence-3
  - what
- id: delegatesig-body
  source: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 178
  - 185
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-3
  - what
- id: delegate-fn
  selector: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  fn: delegate(address)
  says: the implementation has the direct delegate function
  for:
  - evidence-3
  - what
- id: delegate-body
  source: '0x0a812e697e5bda767c8aa11613bb411fe77d7a73'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 159
  - 162
  has: address account = _msgSender();
  says: delegate sets the caller's own delegation with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-604b1a24, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: CREADY proxy (EIP-1967 slot names implementation 0x0a812e69) permit
    and delegateBySig use ECDSA with no ERC-1271, direct approve and delegate stay open; supply 100,000,000, not
    paused'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; CREADY proxy permit and delegateBySig use ECDSA against signer with no ERC-1271 selectors, direct approve and delegate stay open; supply 100,000,000 and not paused."
  claims: "d19c03b5a7c963c5f1ce1e00d3128630dfdb5d3bacdc2b5e7aebdf0d03ad9980"
related: []
---

## What happens

The CREADY token lets a holder approve a spender with an ECDSA-signed permit or delegate votes with a signed delegateBySig; approve and delegate do the same directly. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working and the direct calls remain.

## Evidence

- [permit](https://etherscan.io/address/0x0a812e697e5bda767c8aa11613bb411fe77d7a73#code) recovers the signer with ECDSA and requires it to equal the owner; the token never asks the owner's account.
- [approve](https://etherscan.io/address/0x0a812e697e5bda767c8aa11613bb411fe77d7a73#code) sets the caller's own allowance with no signature.
- [delegateBySig](https://etherscan.io/address/0x0a812e697e5bda767c8aa11613bb411fe77d7a73#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

CalorieReadyToken (implementation 0x0a812e697e5bda767c8aa11613bb411fe77d7a73 behind an ERC-1967 proxy) inherits ERC20PermitUpgradeable and ERC20VotesUpgradeable. permit (ERC20PermitUpgradeable.sol lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 64, ecrecover at ECDSA.sol line 190), reverts unless signer == owner (line 65), then calls _approve(owner, spender, value). delegateBySig (VotesUpgradeable.sol lines 167-186) recovers the signer from the EIP-712 digest (line 178), checks its nonce and calls _delegate(signer, delegatee) (line 185). Neither asks the signer's account for a contract signature, and the implementation code holds neither ERC-1271 selector. approve (ERC20Upgradeable.sol lines 143-147) sets _msgSender()'s allowance and delegate (VotesUpgradeable.sol lines 159-162) sets _msgSender()'s delegate, with no signature. Under EIP-8151 a recovered account with real code returns nothing, so permit and delegateBySig fail for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation code, and permit and delegateBySig call only ECDSA.recover.
- Ruled out: another signed function left out of the card: the verified source calls ECDSA.recover only in permit and delegateBySig (the hit in EIP712Upgradeable is a comment); approve and delegate are direct calls of _msgSender().
- Ruled out: a dormant or unused token: at the proxy, symbol() is CREADY, totalSupply() is 100,000,000 tokens, paused() is false, and a direct approve call from an ordinary address succeeds at block 26,438,999.
- Ruled out: a different code path: the proxy's own 170 bytes hold no selectors, so the selector and bytecode checks target the implementation 0x0a812e697e5bda767c8aa11613bb411fe77d7a73 that the EIP-1967 slot names; the row has one copy and no other addresses run this code.
- Ruled out: a rated issue beside the notice: no fixed gas amount (ECDSA.recover forwards all gas), no signature checked later by another party, and the dossier holds no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
