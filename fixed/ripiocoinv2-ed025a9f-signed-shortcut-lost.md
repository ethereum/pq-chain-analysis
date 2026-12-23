---
id: ripiocoinv2-ed025a9f-signed-shortcut-lost
format: 2
title: Ripio Coin holders lose permit if their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed025a9fe4b30bcd68460bca42583090c2266468'
  name: RipioCoinV2
  code: verified
  code_url: https://etherscan.io/address/0x7174a7c1e016c95903890150160d08eefdd15ce6#code
  proxy_of: '0x7174a7c1e016c95903890150160d08eefdd15ce6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd3da8a5a790bd2a21d8685dbff3efa383afe9469'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their accounts move to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7174a7c1e016c95903890150160d08eefdd15ce6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x7174a7c1e016c95903890150160d08eefdd15ce6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the holder's own tokens
  for:
  - evidence-1
  - what
  - whose
- id: approve-direct
  source: '0x7174a7c1e016c95903890150160d08eefdd15ce6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0xed025a9fe4b30bcd68460bca42583090c2266468'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: permit-selector
  selector: '0x7174a7c1e016c95903890150160d08eefdd15ce6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - what
- id: no-1271
  selector: '0x7174a7c1e016c95903890150160d08eefdd15ce6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-ed025a9f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ripio Coin proxy running RipioCoinV2 0x7174a7c1: permit accepts only an ECDSA signer equal to
    the owner, no ERC-1271, guarded only by deadline and nonce (pause never gates it; not paused): live; approve
    direct. Re-rated LOW to INFORMATIONAL, PQ-19; no amount stated; project empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RipioCoinV2 permit ECDSA signer must equal owner, no 1271; not gated by pause (live); approve direct"
  claims: "d741c2b263473449e231f8cfbda89acef769c98b9679686b4d648fc06b69ea6c"
related: []
---

## What happens

The Ripio Coin token lets a holder approve a spender with an ECDSA-signed permit, and permit is not paused. A holder whose account moves to real code can no longer sign a permit; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x7174a7c1e016c95903890150160d08eefdd15ce6#code) recovers the signer with ECDSA and requires it to equal the owner before approving.
- [approve](https://etherscan.io/address/0x7174a7c1e016c95903890150160d08eefdd15ce6#code) lets the caller set an allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to RipioCoinV2, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 56-75) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover and requires signer == owner, then calls _approve. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the require fails. There is no ERC-1271 branch. ERC20Upgradeable.approve (lines 141-145) sets the allowance for msg.sender without a signature. The pause flag gates transfers through _beforeTokenTransfer, not permit; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the implementation source has no isValidSignature call; permit compares the recovered address only (line 72).
- Ruled out: a dormant path: paused() is false at the block, and permit's _approve does not go through the pause check.
- Ruled out: a gas fault: ECDSAUpgradeable.recover calls ecrecover with all gas, so nothing fails under EIP-8151 with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
