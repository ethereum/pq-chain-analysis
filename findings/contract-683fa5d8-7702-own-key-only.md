---
id: contract-683fa5d8-7702-own-key-only
format: 2
title: 'Arbitrage logic''s ERC-1271 answers only for the account''s own key'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x683fa5d85bc2a4bf0a2cd459ed1de5b587fb998b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x683fa5d85bc2a4bf0a2cd459ed1de5b587fb998b#code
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
  code: '0x683fa5d85bc2a4bf0a2cd459ed1de5b587fb998b'
  is: delegation
  target: '0xa120900ee956058ec31fcb17a18cf318acc43ea7'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0xa120900e'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0x683fa5d85bc2a4bf0a2cd459ed1de5b587fb998b'
  is: 31
  says: 'the account''s transaction nonce is 31: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x683fa5d85bc2a4bf0a2cd459ed1de5b587fb998b']
  is: 43359241243604
  says: 'the account holds under 0.0001 ETH and 0.0533 USDT'
  for: [evidence-2, what]
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x683fa5d85bc2a4bf0a2cd459ed1de5b587fb998b']
  is: 53345
  says: 'the account holds 0.0533 USDT'
  for: [evidence-2, what]
- id: own-key
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x1626ba7e33c5d2c14a22657bd5ef6b97f9b12cf8760368cd1fa0b1f582c9a257aacc8c7a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c6b0a07006f4723fd29562253ea7120654725f9e5f45b1372cf5be0158f10b8801238eb778f83778ba4bf9e5ae44c52191ff5f17806ccf6fbb43a43b60811b241b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100a120900ee956058ec31fcb17a18cf318acc43ea7'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: 'with this logic delegated at a stand-in account, a signature by that account''s own key is accepted'
  for: [evidence-1, what, action, justification]
- id: other-key
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x1626ba7e33c5d2c14a22657bd5ef6b97f9b12cf8760368cd1fa0b1f582c9a257aacc8c7a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415f9f9bcdb74c0157971f1b07402000766d233e2b332f8e3c87c909c80dab73e75d20aeff0dae148a707a345c54b0d4b87a4b0e4285040132353ab0522d8e0cd61c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100a120900ee956058ec31fcb17a18cf318acc43ea7'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: 'a signature by any other key is refused'
  for: [evidence-1, what, action, justification]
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
- who: "skylenet:T-01a2a856-5ff6-7172-85ad-97a71a883740, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 runs settle it; value-moving entries revert unless caller == ADDRESS, and the callback needs the Morpho caller and a transient flag"
  claims: "b10c09635436dd0408b2c1e6d9b22799817d03679d6a0227891701b413b6b54c"
related: []
---

## What happens

This account runs unverified arbitrage logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, and what it holds would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0xa120900ee956058ec31fcb17a18cf318acc43ea7#code) answers ERC-1271 yes only for a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0x683fa5d85bc2a4bf0a2cd459ed1de5b587fb998b) delegates to this logic, has nonce 31 and holds under 0.0001 ETH and 0.0533 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xa120900ee956058ec31fcb17a18cf318acc43ea7. isValidSignature recovers the signer and compares it with ADDRESS (pc 0xda6 to 0xdf8). Everything else that moves value (0x43ba5297, 0x62c06767, 0x5b116ab8) needs the account as its caller, and the flash-loan callback 0x31f57072 answers only Morpho. No owner, stored key or call to another ERC-1271 signer.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: another authority: the three value-moving functions revert unless the caller is the account itself; the callback serves only a loan the account started.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 1 account delegates to 0xa120900ee956058ec31fcb17a18cf318acc43ea7 at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most. No account did at block 26,650,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: filed as a candidate from the delegates that are new since block 26,650,000.
- 2026-12-24: #5147: second reader re-read the delegate's bytecode, the accounts on the delegate at the block (Xatu code diffs, each confirmed on chain) and their holdings; confirmed.
