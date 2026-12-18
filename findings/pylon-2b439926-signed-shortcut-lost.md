---
id: pylon-2b439926-signed-shortcut-lost
format: 2
title: PYLON holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; delegate stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  name: PYLON
  code: verified
  code_url: https://etherscan.io/address/0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647#code
  copies: 3
  family: 8058406ce7304e3a6dc2263b07cced9b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: sig
  source: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  file: browser/PYLONGovernance.sol
  line: 80
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  file: browser/PYLONGovernance.sol
  line: 84
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct
  source: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  file: browser/PYLONGovernance.sol
  lines:
  - 31
  - 33
  has: return _delegate(msg.sender, delegatee);
  says: a holder can delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: sf
  call: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  fn: pylonsScalingFactor()(uint256)
  is: 0
  says: the scaling factor is zero, so initialize never ran here
  for:
  - what
- id: supply
  call: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: initsrc
  source: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  file: browser/PYLON.sol
  lines:
  - 366
  - 369
  has: pylonsScalingFactor = BASE; _pylonBalances[initial_owner] = initSupply_.mul(10**24 / (BASE));
  says: initialize sets the scaling factor and the first balance
  for:
  - what
- id: init-open
  call: '0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x6c94522100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a call of initialize succeeds at the block, so the token can still start
  for:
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
- who: r-2b4399261, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Standalone PYLON token never initialized (no supply, ETH or gov), but initialize is open to anyone,
    so this address can still become a token in use; delegateBySig is ecrecover only and delegate stays open: dormant
    PQ-19 INFORMATIONAL notice. The first author proposed a removal; its first refuter showed initialize succeeds
    from any caller, so the reader sent it back and a fresh author wrote this card, which its refuter accepted.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (PYLONGovernance.sol:80,84) delegates the ecrecover signer, delegate (31-33) stays direct; dormant stated from sf and supply 0, init-open call shows it can start"
  claims: "b24c216096d1acc57b2de32c701bb9da3ddb371fc57b74e925b94a916dce5c6b"
related: []
---

## What happens

This PYLON token was never initialized: it has no supply and no ETH, but initialize can still start it. Holders delegate votes with an ECDSA-signed delegateBySig or a direct delegate call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647#code) recovers the signer with ECDSA and moves that signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x2b439926c8d6aea20cf8ac1c972d4fe20fd61647#code) lets a holder choose its delegate by a direct call, without a signature.

## Reviewer notes

### Mechanism

delegateBySig (PYLONGovernance.sol lines 44-85) builds an EIP-712 digest, recovers the signatory with ecrecover (line 80), checks its nonce and expiry and calls _delegate(signatory, delegatee), which moves the signatory's underlying balance (line 150) to the new delegate. delegate (lines 31-33) does the same for msg.sender. Neither isValidSignature selector is in the code, so under EIP-8151 a holder whose account has real code recovers nothing and must use delegate. At the block the token is dormant: pylonsScalingFactor, totalSupply and initSupply are zero, so no holder has votes. PYLON.initialize (PYLON.sol lines 353-369) requires only a zero scaling factor and a non-zero supply, so it can still run once and create the first balance; after that the signed path applies to its holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a removal as a closed path: initialize can still run at the block (a call of it succeeds), so the token can start and the path is not closed for good.
- Ruled out: a proxy running this code: the address is no proxy target in the study's runs table (run_by_proxy 0, run_by_delegate 0); that table is a lead.
- Ruled out: the copies of this code (copies_same_deployer 2 in the runs table, one being 0xb38f29055eb14fe2671bb0b14ae05259f5e3719e, also uninitialized): each is its own address and not described here.
- Ruled out: a rated issue: nothing here fails under EIP-8151 with nobody migrating; the recovery forwards all gas and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
