---
id: contract-c56a2a88-7702-own-key-only
format: 2
title: 'Token-sweep logic answers only to the account''s own key'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc56a2a888889ce2b1b1ab1bf5fceba720195beb4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc56a2a888889ce2b1b1ab1bf5fceba720195beb4#code
  proxy_of:
  copies: 19
  family: '0x5ac4446d6d042a53e5f09ee99f1e8f46608f25ed2c6152ea358bbac150f327c7'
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
  code: '0xc56a2a888889ce2b1b1ab1bf5fceba720195beb4'
  is: delegation
  target: '0x8b3d226051fdd9315ab7eaecedf848f3c3b72f05'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0x8b3d2260'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0xc56a2a888889ce2b1b1ab1bf5fceba720195beb4'
  is: 47
  says: 'the account''s transaction nonce is 47: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc56a2a888889ce2b1b1ab1bf5fceba720195beb4']
  is: 34535241930000
  says: 'the account holds under 0.0001 ETH'
  for: [evidence-2, what]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x69dbc28100000000000000000000000000000000000000000000000000000000000000600000000000000000000000003055e2210199ee05225142b58e82d4516887bafb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000004133c337a5a8d13a5729b5de2a061faae5eb0175773319a75b9a4838151ba9cd6252fe77cd107d615df50424d45ded7e2509f0299c4ce4fb712fbc85931625d25f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef01008b3d226051fdd9315ab7eaecedf848f3c3b72f05'
  is: '0x'
  says: 'with this logic delegated at a stand-in account, a third party''s token sweep signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x69dbc28100000000000000000000000000000000000000000000000000000000000000600000000000000000000000003055e2210199ee05225142b58e82d4516887bafb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000041193ba06cc58bd56d2905a327b8c2d5590f4901fcde9c2b520172945ff0f96b435fc538f16c9c328facced6b3a83bd531c469a0ddcf4d3b04b04768cc7f12a9ab1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef01008b3d226051fdd9315ab7eaecedf848f3c3b72f05'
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
  note: "tools/verify_card.py, another model, from --prepare: own-run passes, other-run reverts Unauthorized safe; both entries require signer == ADDRESS; 19 accounts on the delegate at the block, this one holds most"
  claims: "9cb19d588df6bd7f13367144b15ebf5a5c5a3f39923930998063449ff8e67f6f"
related: []
---

## What happens

This account runs unverified sweep logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, and what it holds would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0x8b3d226051fdd9315ab7eaecedf848f3c3b72f05#code) sends the account's tokens or ETH to a recipient only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0xc56a2a888889ce2b1b1ab1bf5fceba720195beb4) delegates to this logic, has nonce 47 and holds under 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x8b3d226051fdd9315ab7eaecedf848f3c3b72f05. Two entries, 0x69dbc281 (a token list, a recipient, a signature) and 0xc9695854 (a recipient, a signature), pass through one check at pc 0x391: the signed message is the chain, the account and the recipient, and the recovered signer must equal ADDRESS (pc 0x486 to 0x498), else "Unauthorized safe". Anyone may send the call; the recipient is what the account signed.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: another authority: the code reads no storage and never reads its caller.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 19 accounts delegate to 0x8b3d226051fdd9315ab7eaecedf848f3c3b72f05 at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most. No account did at block 26,650,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: filed as a candidate from the delegates that are new since block 26,650,000.
- 2026-12-24: #5147: second reader re-read the delegate's bytecode, the accounts on the delegate at the block (Xatu code diffs, each confirmed on chain) and their holdings; confirmed.
