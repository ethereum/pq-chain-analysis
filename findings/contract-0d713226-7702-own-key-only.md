---
id: contract-0d713226-7702-own-key-only
format: 2
title: 'Sweep-guard logic takes orders only from the account''s own key'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0d7132267b8e7a7c05127bcc47cd488a663d01d0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0d7132267b8e7a7c05127bcc47cd488a663d01d0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: executed
checks:
- id: deleg
  code: '0x0d7132267b8e7a7c05127bcc47cd488a663d01d0'
  is: delegation
  target: '0xd2a3dc716b33ca0bb6f2a1d8ad62a37f0224a16f'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0xd2a3dc71'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0x0d7132267b8e7a7c05127bcc47cd488a663d01d0'
  is: 57
  says: 'the account''s transaction nonce is 57: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0d7132267b8e7a7c05127bcc47cd488a663d01d0']
  is: 20502636033536
  says: 'the account holds under 0.0001 ETH and 0.0292 USDT'
  for: [evidence-2, what]
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x0d7132267b8e7a7c05127bcc47cd488a663d01d0']
  is: 29199
  says: 'the account holds 0.0292 USDT'
  for: [evidence-2, what]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x5c0662790000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410338844099b059ddcaafa9fc3bd3fa625d0a7ddcec38a139ddea5696f89877ec5a02f9183dbac05e610f630d318d4b21a559491774d41475763a95b9c7f73e191b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100d2a3dc716b33ca0bb6f2a1d8ad62a37f0224a16f'
  is: '0x'
  says: 'with this logic delegated at a stand-in account, a third party''s order to switch the sweep on signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x5c0662790000000000000000000000003055e2210199ee05225142b58e82d4516887bafb000000000000000000000000000000000000000000000000000000000001518000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041bdf2269e65e38b50fe0eac019b6e1efe354aca50556bcad28fb054ea4fdf175c4d0c6426b92916284d70bd210bb25433c97819d9ef195371c576ed5540e7fcb11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100d2a3dc716b33ca0bb6f2a1d8ad62a37f0224a16f'
  reverts: true
  says: 'the same signed by another key reverts'
  for: [evidence-1, what, action, justification]
- id: switch
  call: '0x0d7132267b8e7a7c05127bcc47cd488a663d01d0'
  data: '0x7426bbc0'
  is: '0x000000000000000000000000c770f2ee1d4730b5a724574421be077a81c90334000000000000000000000000000000000000000000000000000000006c122e07000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003'
  says: 'the sweep is on at the block: recipient 0xc770f2ee, expiry 1,813,130,759 (16 June 2027)'
  for: [notes]
- id: reserve
  call: '0x0d7132267b8e7a7c05127bcc47cd488a663d01d0'
  fn: GAS_RESERVE()(uint256)
  is: 200000000000000
  says: 'the sweep always leaves 0.0002 ETH in the account; the account holds less than that'
  for: [what, notes]
- id: standin
  code: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  is: empty
  says: 'the stand-in account of these runs has no code at the block; its key is a throwaway'
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [action, justification, what]
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for: [what]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a907-e76b-724e-b7ea-1fbb31537074, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own-run passes and other-run reverts 0x30cd7471; every setter but addSweepToken refuses a third party; ETH 0.0000205 sits under the 0.0002 reserve, so funds-locked holds"
  claims: "b5e4a95b13d011f1c2c9c410f07d63451270eff3e0b05461373e16d4dd2937bb"
related: []
---

## What happens

This account runs unverified sweep-guard logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign, send nor renew the sweep, and its ETH, under the 0.0002 ETH the sweep leaves, would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0xd2a3dc716b33ca0bb6f2a1d8ad62a37f0224a16f#code) changes its settings only for the account itself or on a signature that recovers it.
- [The account](https://etherscan.io/address/0x0d7132267b8e7a7c05127bcc47cd488a663d01d0) delegates to this logic, has nonce 57 and holds under 0.0001 ETH and 0.0292 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xd2a3dc716b33ca0bb6f2a1d8ad62a37f0224a16f. The logic sweeps the account to an address its holder named. activate, renew and deactivate set that address and an expiry, up to a year ahead. The account calls them itself, or a third party sends its signature (0x5c066279, 0xe75fca80, 0xb5893d42); the recovered signer must equal ADDRESS, else 0x30cd7471. Until the expiry, performUpkeep (0x4585e33b), which needs no signature, sends the ETH above 0.0002 and the listed tokens to that address, at most once an hour. addSweepToken needs no signature but only adds a token for the sweep to pay out. No function runs other calls. At the block the guard is on, for 0xc770f2ee, until 16 June 2027.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Impact: performUpkeep still sends the ETH above the reserve and the listed tokens to 0xc770f2ee (run on a copy of the account given 1 ETH), and reverts after the expiry (run too), which only the account can renew. The account holds less ETH than the reserve, so that ETH has no way out without its key: funds-locked.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 1 account delegates to 0xd2a3dc716b33ca0bb6f2a1d8ad62a37f0224a16f at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: prepared as a candidate from the delegates in use that #3423's reading had skipped.
- 2026-12-24: #5172: second reader tried every setter from a third party (all but addSweepToken revert 0x30cd7471), re-ran the signature runs at 30M gas, and read the reserve: impact liveness -> funds-locked; confirmed.
