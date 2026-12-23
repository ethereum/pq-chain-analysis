---
id: wpearl-07696dca-signed-shortcut-lost
format: 2
title: Wrapped Pearl holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  name: WPearl
  code: verified
  code_url: https://etherscan.io/address/0xfd03064ff0f29e3113a1198c2694fc8c10bd35e5#code
  proxy_of: '0xfd03064ff0f29e3113a1198c2694fc8c10bd35e5'
  copies: 3
  family: 7652d82cc32952d17ecc59fea243d1e9
  upgradeable: 'yes'
  admin: '0xc07c5b10fa35c0db94ab47484b9f667b7b649762'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 70551
impact: liveness
action: Before moving your account to real code, switch to direct approve calls; permit signatures stop counting
  after the move.
evidence_level: source
checks:
- id: permit-recover
  source: '0xfd03064ff0f29e3113a1198c2694fc8c10bd35e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xfd03064ff0f29e3113a1198c2694fc8c10bd35e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the owner's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0xfd03064ff0f29e3113a1198c2694fc8c10bd35e5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fd03064ff0f29e3113a1198c2694fc8c10bd35e5'
  says: the proxy runs the WPearl implementation
  for:
  - notes
- id: nonce-used
  call: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  fn: nonces(address)(uint256)
  args:
  - '0x84382d8dfba7529d99837b2501e81579fd309b07'
  is: '148'
  says: one holder has used 148 permits, so the signed path is in use
  for:
  - notes
- id: controller
  call: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  fn: bridgeController()(address)
  is: '0xA6571B73489d4eBFA269a107208665dF7C80Aef5'
  says: the bridge attestation logic sits in a separate controller contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07696dca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped Pearl (WPRL, about 3.94M supply, proxy to the WPearl code) uses OpenZeppelin permit, which
    accepts only the holder''s ECDSA signature with no ERC-1271 path; approve still works. Kept as an INFORMATIONAL
    PQ-19 migration notice; permit is in real use (one holder''s nonce is 148). The bridge attester quorum of the
    old note lives in the BridgeController 0xa6571b73, a separate contract left for its own row. The refuter agreed;
    no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers with ECDSA and reverts unless owner (ERC20PermitUpgradeable.sol:64-66, no ERC-1271 branch); direct approve (ERC20Upgradeable.sol:143-146) stays open; all checks ok"
  claims: "0dd528106205f7cbb725acb20c726757fde564f388aebb1ab9259c14ba0f566a"
related: []
---

## What happens

Wrapped Pearl lets a holder approve a spender with a signed permit, checked with ECDSA against the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xfd03064ff0f29e3113a1198c2694fc8c10bd35e5#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0xfd03064ff0f29e3113a1198c2694fc8c10bd35e5#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to the WPearl implementation (implementation slot read at the block). permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (line 64), reverts unless it equals owner (line 65), then sets owner's allowance (line 69). There is no ERC-1271 branch. approve (ERC20Upgradeable, lines 143-147) sets the caller's allowance directly. The permit path is in use: nonces of one holder is 148 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 64-69).
- Ruled out: a pause on permit: WPearl does not inherit Pausable; the freeze flag guards transfers only (_update, lines 293-303), not approvals.
- Ruled out: the bridge attester quorum: it lives in the BridgeController at 0xa6571b73489d4ebfa269a107208665df7c80aef5 (bridgeController() at the block), a separate contract and row, not this token's code.
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas; the scan reports no gas constant and no failed recoveries in its window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
