---
id: contract-11aea9e9-7702-own-key-only
format: 2
title: 'Sweep logic stops working for the account once it has real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x11aea9e9cfa20767dec4608666fc511c55128bbf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x11aea9e9cfa20767dec4608666fc511c55128bbf#code
  proxy_of:
  copies: 6
  family: '0xfd87106b6a67fa7747aec6332f4189ebf8c4bb10ce450ca0e0d8784cab7b496b'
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
  code: '0x11aea9e9cfa20767dec4608666fc511c55128bbf'
  is: delegation
  target: '0x16f3c9fea0c920ecdb66bd004c81c985edea0807'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0x16f3c9fe'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0x11aea9e9cfa20767dec4608666fc511c55128bbf'
  is: 6
  says: 'the account''s transaction nonce is 6: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x11aea9e9cfa20767dec4608666fc511c55128bbf']
  is: 2484611115000
  says: 'the account holds under 0.0001 ETH'
  for: [evidence-2, what]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x3055e2210199ee05225142b58e82d4516887bafb8000000000000100135c11c26f3a18e95c3f4fbcbbbffed4eb34e4e897740f7f2282a98a75ac75ffa93a509958cb5805d3fbc2e157626a67e4e8442e7b17ff38d84acbfce3291c29'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef010016f3c9fea0c920ecdb66bd004c81c985edea0807'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'with this logic delegated at a stand-in account, a third party''s sweep signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x3055e2210199ee05225142b58e82d4516887bafb80000000000001008030b1f4037d114b7cfcfa2db0c24efd8385c7d4fffe3549869014a878735e976617bceb137ba7e006655d2c93c2a4e28a9fb14e6695cc0a939fbebb9cc44fb6'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef010016f3c9fea0c920ecdb66bd004c81c985edea0807'
  reverts: true
  says: 'the same signed by another key reverts'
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
  note: "tools/verify_card.py, another model, from --prepare: own-run passes and other-run reverts at the signature; bytecode reads no storage and uses the caller only in the digest; 6 accounts on the delegate at the block"
  claims: "1f984694903c8dd9af85da74862ff90474b17fa3ac2ddb91cff8a8467b51ffb6"
related: []
---

## What happens

This account runs unverified sweep logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, and what it holds would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0x16f3c9fea0c920ecdb66bd004c81c985edea0807#code) sweeps the account's tokens and ETH to a named recipient only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0x11aea9e9cfa20767dec4608666fc511c55128bbf) delegates to this logic, has nonce 6 and holds under 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x16f3c9fea0c920ecdb66bd004c81c985edea0807. The logic has one entry, raw calldata: recipient, expiry, a flag for the ETH, a list of tokens and a compact signature. The signed digest covers the account, the chain, the calling relayer and the instruction; the recovered signer must equal ADDRESS (pc 0xd0 to 0xe2). It then sends each token balance and, if flagged, the ETH to the recipient. It has no storage, owner or ERC-1271 path. A plain ETH transfer is accepted only while the account's code is 23 bytes long, a delegation (pc 0x201).

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: another authority: the code reads no storage and compares the caller with nothing; the caller is only part of the signed digest.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 6 accounts delegate to 0x16f3c9fea0c920ecdb66bd004c81c985edea0807 at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most. No account did at block 26,650,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: filed as a candidate from the delegates that are new since block 26,650,000.
- 2026-12-24: #5147: second reader re-read the delegate's bytecode, the accounts on the delegate at the block (Xatu code diffs, each confirmed on chain) and their holdings; confirmed.
