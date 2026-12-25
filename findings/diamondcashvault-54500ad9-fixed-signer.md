---
id: diamondcashvault-54500ad9-fixed-signer
format: 2
title: Vault deposits stop once its fixed price signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the deposit and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54500ad9781070c8da0b215b28f1e37fa644432d'
  name: DiamondCashVault
  code: verified
  code_url: https://etherscan.io/address/0x66ff25c75a0c572780efa03a64a5d1b000ea90c2#code
  proxy_of: '0x66ff25c75a0c572780efa03a64a5d1b000ea90c2'
  copies: 19
  family: ef6872b127c7f784f167c73d65495e9a
  upgradeable: 'no'
value:
  usd: 9
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the price signer key off real code; before it moves, deploy a new implementation with a new signer.
evidence_level: source
checks:
- id: pricer-imm
  source: '0x66ff25c75a0c572780efa03a64a5d1b000ea90c2'
  file: contracts/DiamondCashVault.eth.sol
  line: 48
  has: address public immutable pricer;
  says: the price signer is an immutable of the implementation
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-sig
  source: '0x66ff25c75a0c572780efa03a64a5d1b000ea90c2'
  file: contracts/DiamondCashVault.eth.sol
  line: 148
  has: if (_recover(h, sig) != pricer) revert BadSig();
  says: a deposit reverts unless the pricer signed the fund value
  for:
  - evidence-1
  - justification
  - what
- id: redeem
  source: '0x66ff25c75a0c572780efa03a64a5d1b000ea90c2'
  file: contracts/DiamondCashVault.eth.sol
  lines:
  - 174
  - 178
  has: return _redeem(msg.sender, shares, minAmounts, to);
  says: redeem burns the caller's own shares with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pricer
  call: '0x54500ad9781070c8da0b215b28f1e37fa644432d'
  fn: pricer()(address)
  args: []
  is: '0x5579fb54f0c618f059eeb5c90006a97a8375d50e'
  says: the price signer at the block
  for:
  - action
  - what
- id: pricer-eoa
  code: '0x5579fb54f0c618f059eeb5c90006a97a8375d50e'
  is: empty
  says: the price signer has no code today
  for:
  - action
  - what
- id: supply
  call: '0x54500ad9781070c8da0b215b28f1e37fa644432d'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000'
  says: one share unit outstanding
  for:
  - whose
- id: mgr-shares
  call: '0x54500ad9781070c8da0b215b28f1e37fa644432d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc90b28b382ace7eacd1dae91b2fc43e1a2eb4788'
  is: '999999999999999000'
  says: the manager holds every share but the 1,000 burned at the first deposit
  for:
  - whose
- id: "who-sends"
  source: "0x66ff25c75a0c572780efa03a64a5d1b000ea90c2"
  file: "contracts/DiamondCashVault.eth.sol"
  line: 148
  has: "if (_recover(h, sig) != pricer) revert BadSig();"
  says: "the deposit stops at the price signature; it does not test who sends it"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-54500ad9, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DiamondCashVault: deposits need the immutable price signer''s signature, so they stop once that
    key takes code; holders redeem directly with no signature, so nothing locks: a migration notice. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositors hold the key's signature and lose the deposit; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "7573ca94183a96ff7acfb3a0d120e1134e77b6d8c3706c6a75114b47f4069256"
related: []
---

## What happens

Deposits mint shares at a fund value that a fixed Diamond price signer signs with ECDSA. Once that signer's account takes real code, no deposit goes through. Depositors cannot make it vouch; an EIP-7702 delegation keeps working. Holders still redeem by a direct call.

## Evidence

- [depositEth](https://etherscan.io/address/0x66ff25c75a0c572780efa03a64a5d1b000ea90c2#code) requires the recovered address to equal the immutable pricer; redeem burns the caller's shares with no signature.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of 0x66ff25c7. depositEth (lines 136-170) hashes (vault, navWei, expectedTs, deadline) with the EIP-191 prefix and reverts unless _recover (lines 299-310, plain ecrecover) returns pricer. pricer is an immutable set in the implementation's constructor (lines 48, 97-100); no function changes it and the clone cannot be upgraded. redeem (lines 174-178) burns msg.sender's shares and pays the pro-rata holdings with no signature and no pause. The manager also trades by a direct call (rebalance) beside rebalanceBySig. Amended text: depositors send the key's signature and lose the deposit when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path for a pricer with code: _recover only calls ecrecover (lines 299-310).
- Ruled out: locked funds: redeem needs no signature and cannot be paused (lines 174-227).
- Ruled out: a fault from the manager signature: rebalanceBySig has the direct rebalance beside it (lines 234-253).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
