---
id: contract-48e479a7-7702-own-key-only
format: 2
title: 'Signed-batch logic accepts only the account''s own key'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x48e479a7de30b9c4b30a37a0797edee4d1e34b48"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x48e479a7de30b9c4b30a37a0797edee4d1e34b48#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: executed
checks:
- id: deleg
  code: '0x48e479a7de30b9c4b30a37a0797edee4d1e34b48'
  is: delegation
  target: '0xbc91e3baf5822e9a166c53728603ca218a490be2'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0xbc91e3ba'
  for: [evidence-2, justification, what]
- id: nonce
  nonce: '0x48e479a7de30b9c4b30a37a0797edee4d1e34b48'
  is: 1
  says: 'the account''s transaction nonce is 1: a key holder has signed for it'
  for: [evidence-2]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x48e479a7de30b9c4b30a37a0797edee4d1e34b48']
  is: 0
  says: 'the account holds no ETH'
  for: [evidence-2]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xd570ea2f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041165219defe412fe2e84ced538e2783e94c7ca6b9f92b7f993a7cb306a0113c8417466b79716dc8a845ec2c5c37dcbcc912766713f1441efef2ebb6cbed8bb5291b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100bc91e3baf5822e9a166c53728603ca218a490be2'
  is: '0x'
  says: 'with this logic delegated at a stand-in account, a third party''s batch signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xd570ea2f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041971630f3e95b55a65a979104202d85ad369c2af19e142860bd550b5509668be67c687aaf2ba5d28a3a90249697658b2e49f9459dad2f986f73f4d56a2cd7d82f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100bc91e3baf5822e9a166c53728603ca218a490be2'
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
  note: "tools/verify_card.py, another model, from --prepare: own-run passes, other-run reverts 0x8baa579f; execute and executeBatch need caller == ADDRESS; no ERC-1271, owner or stored key in the bytecode"
  claims: "cb38c5c90a2d66823b50d361d5e87caa8063e6185be88580299e2738771cf181"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, so the account could no longer act.

## Evidence

- [The logic](https://etherscan.io/address/0xbc91e3baf5822e9a166c53728603ca218a490be2#code) runs a batch a third party sends only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0x48e479a7de30b9c4b30a37a0797edee4d1e34b48) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xbc91e3baf5822e9a166c53728603ca218a490be2. The signed entry 0xd570ea2f takes calls, a nonce and a signature over digestFor(calls, nonce): it recovers the signer at pc 0x6ae and requires it to equal ADDRESS, else 0x8baa579f. execute and executeBatch (0xb61d27f6, 0x34fcd5be) need the account as their caller. No ERC-1271 path, owner or stored key.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: another authority: the logic's only storage is a nonce per account.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 1 account delegates to 0xbc91e3baf5822e9a166c53728603ca218a490be2 at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most. No account did at block 26,650,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: filed as a candidate from the delegates that are new since block 26,650,000.
- 2026-12-24: #5147: second reader re-read the delegate's bytecode, the accounts on the delegate at the block (Xatu code diffs, each confirmed on chain) and their holdings; confirmed.
