---
id: contract-8e159851-7702-own-key-only
format: 2
title: 'Batch logic with open sweeps signs only with the account''s own key'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8e159851e99c1ea030295c5836a4e2a4ac2ca1c2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8e159851e99c1ea030295c5836a4e2a4ac2ca1c2#code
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
impact: liveness
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: executed
checks:
- id: deleg
  code: '0x8e159851e99c1ea030295c5836a4e2a4ac2ca1c2'
  is: delegation
  target: '0xe4522505f6c04da1669aa2dd10d7ac63f3c83219'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0xe4522505'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0x8e159851e99c1ea030295c5836a4e2a4ac2ca1c2'
  is: 3
  says: 'the account''s transaction nonce is 3: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x8e159851e99c1ea030295c5836a4e2a4ac2ca1c2']
  is: 1839777513000
  says: 'the account holds under 0.0001 ETH'
  for: [evidence-2]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e98a04aab3208a5bf96a5435d8321738479f973b896c5ce4b412e270f123e21c0085633646cfdf9992ceebe19287c36a583030e1388c1044becf1cc87640282b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100e4522505f6c04da1669aa2dd10d7ac63f3c83219'
  is: '0x'
  says: 'with this logic delegated at a stand-in account, a third party''s batch signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414789f0024c0f4b2bcec255b60f1719df67b3f6a363b612e43ca7dcd774f980ef6fdb5acac6fd425bdd803b4890913b41bec0cf1c54ea3107c5ebbc70ea9d22901b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100e4522505f6c04da1669aa2dd10d7ac63f3c83219'
  reverts: true
  says: 'the same signed by another key reverts'
  for: [evidence-1, what, action, justification]
- id: standin
  code: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  is: empty
  says: 'the stand-in account of these runs has no code at the block; its key is a throwaway'
  for: [notes]
- id: sweep-to
  code: '0xb6f3c73bcf593913a674a08a30c265698327d593'
  is: empty
  says: 'the fixed address the sweeps pay has no code at the block, so a plain ETH transfer reaches it'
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
  note: "tools/verify_card.py, another model, from --prepare: signed batch accepts only signer == ADDRESS (runs); sweeps need no signature and pay the fixed code-less address 0xb6f3c73b, so impact is liveness"
  claims: "12100c8aaf0e77cf59b58a2436b8e8e49722984fdb33649214d00d0bbbe8c88c"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. It acts for others only on a signature that recovers the account itself. As real code it could neither sign nor send; only the open sweeps to one fixed address would still work.

## Evidence

- [The logic](https://etherscan.io/address/0xe4522505f6c04da1669aa2dd10d7ac63f3c83219#code) runs a batch a third party sends only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0x8e159851e99c1ea030295c5836a4e2a4ac2ca1c2) delegates to this logic, has nonce 3 and holds under 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xe4522505f6c04da1669aa2dd10d7ac63f3c83219. execute(calls, signature) (0x6171d1c9) recovers the signer of the batch and the nonce and requires it to equal ADDRESS (pc 0x7ee), else 0x8baa579f; execute(calls), delegate and revokeDelegation need the account as their caller. sweep() and three token functions are open to anyone and send the account's ETH and tokens to one address fixed in the code, 0xb6f3c73b. They need no signature, so they keep working if the account takes this logic as real code; only the account's own choice of what to do is lost. No ERC-1271 path, owner or stored key.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: funds-locked: sweep() and the token functions need no signature and still send the account's ETH and tokens to 0xb6f3c73b, an account without code at the block.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 1 account delegates to 0xe4522505f6c04da1669aa2dd10d7ac63f3c83219 at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most. No account did at block 26,650,000: two accounts used it earlier, at blocks 26,061,230 and 26,330,914, and left it within ten blocks.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: filed as a candidate from the delegates that are new since block 26,650,000.
- 2026-12-24: #5147: second reader re-read the delegate's bytecode, the accounts on the delegate at the block (Xatu code diffs, each confirmed on chain) and their holdings; confirmed.
