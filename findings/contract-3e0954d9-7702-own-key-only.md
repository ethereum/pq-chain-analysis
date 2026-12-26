---
id: contract-3e0954d9-7702-own-key-only
format: 2
title: 'Batch logic runs only for the account itself or its own signature'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3e0954d9b32f823aff2f66173ffed5f453dedd93"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3e0954d9b32f823aff2f66173ffed5f453dedd93#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 15105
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
  code: '0x3e0954d9b32f823aff2f66173ffed5f453dedd93'
  is: delegation
  target: '0x3b93b0ab85590f1d1046bd64a5806709ac6725d3'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0x3b93b0ab'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0x3e0954d9b32f823aff2f66173ffed5f453dedd93'
  is: 132883
  says: 'the account''s transaction nonce is 132883: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x3e0954d9b32f823aff2f66173ffed5f453dedd93']
  is: 400158361880982841
  says: 'the account holds 0.4002 ETH, 14497.9051 USDT and 0.1725 UNI'
  for: [evidence-2, what]
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x3e0954d9b32f823aff2f66173ffed5f453dedd93']
  is: 14497905109
  says: 'the account holds 14497.9051 USDT'
  for: [evidence-2, what]
- id: bal-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args: ['0x3e0954d9b32f823aff2f66173ffed5f453dedd93']
  is: 172513205908278938
  says: 'the account holds 0.1725 UNI'
  for: [evidence-2, what]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xc8e0c1d80000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c9f11130fee05ac51e7f58334f70fae599bae0f05a9938b0e34abeacbaf918ca3371ba32e78a63cc324f12b80093e4be770120fab87f3183e03d8dff7e4bba571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef01003b93b0ab85590f1d1046bd64a5806709ac6725d3'
  is: '0x'
  says: 'with this logic delegated at a stand-in account, a third party''s batch signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xc8e0c1d80000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041943a27b4c64cd0f3476bd3bc4bcac85bf09b7601c2dcee604f5b044dc5dff12223c1e42f941e13870d8c6d9b9121cbab4254b7109e511040daaa2b08fa22451b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef01003b93b0ab85590f1d1046bd64a5806709ac6725d3'
  reverts: true
  says: 'the same signed by another key reverts'
  for: [evidence-1, what, action, justification]
- id: direct-only
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef01003b93b0ab85590f1d1046bd64a5806709ac6725d3'
  reverts_with: '0x14d4a4e8'
  says: 'the unsigned batch entry, sent by a third party to a stand-in account with this delegation, reverts NotOwner'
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
  note: "tools/verify_card.py, another model, from --prepare: executeSigned accepts only a signer equal to ADDRESS (own-run ok, other-run 0x5cd5d233); the unsigned execute reverts NotOwner for a third party; only storage is the nonce map"
  claims: "a6416d49bdac7998033dc6b8b8058203a0b453e84ddbf2a518012f7df4c826b4"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, and what it holds would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0x3b93b0ab85590f1d1046bd64a5806709ac6725d3#code) runs a batch a third party sends only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0x3e0954d9b32f823aff2f66173ffed5f453dedd93) delegates to this logic, has nonce 132883 and holds 0.4002 ETH, 14497.9051 USDT and 0.1725 UNI.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x3b93b0ab85590f1d1046bd64a5806709ac6725d3. The signed entry 0xc8e0c1d8 takes calls, a nonce, a deadline and a signature. It recovers the EIP-712 signer and requires it to equal ADDRESS, else 0x5cd5d233, and marks the nonce used. The other batch entry, 0x3f707e6b, needs the account as its caller. No ERC-1271 entry, owner or stored key.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: another authority: the logic's only storage is the map of used nonces, and the unsigned batch entry reverts NotOwner unless the account itself sends it (run). Its other entries are views and token-receipt hooks.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 1 account delegates to 0x3b93b0ab85590f1d1046bd64a5806709ac6725d3 at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: prepared as a candidate from the delegates in use that #3423's reading had skipped.
- 2026-12-24: #5172: second reader re-read the bytecode's entries, re-ran the signature runs at 30M gas, ran the unsigned batch from a third party, and read the one account on the delegate at the block; confirmed.
