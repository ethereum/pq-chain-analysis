---
id: contract-4373ad71-7702-own-key-only
format: 2
title: 'Signed USDT-payment logic accepts only the account''s own key'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4373ad7139b30b937b95b2f6d140be73e8e710ec"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4373ad7139b30b937b95b2f6d140be73e8e710ec#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1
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
  code: '0x4373ad7139b30b937b95b2f6d140be73e8e710ec'
  is: delegation
  target: '0xb19947e20c5e87114b09042227c24c92d174f3ad'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0xb19947e2'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0x4373ad7139b30b937b95b2f6d140be73e8e710ec'
  is: 34
  says: 'the account''s transaction nonce is 34: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4373ad7139b30b937b95b2f6d140be73e8e710ec']
  is: 3205880175
  says: 'the account holds under 0.0001 ETH and 0.9918 USDT'
  for: [evidence-2, what]
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x4373ad7139b30b937b95b2f6d140be73e8e710ec']
  is: 991777
  says: 'the account holds 0.9918 USDT'
  for: [evidence-2, what]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xbeda17c3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000414c6f49239b4b9fb4b687bb26ffc448498d4dd6f1e00ae96a37a3db2b28f013980cc38f480347c35adf087f1d434aeb95dc3d95491681d01b8d930c3ae30021621c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100b19947e20c5e87114b09042227c24c92d174f3ad'
  is: '0x'
  says: 'with this logic delegated at a stand-in account, a third party''s call to skip nonces signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xbeda17c3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000413eed3e6092f1eb4048a8abbcd05022483954b5f0297975f5b6b2c3b1e52655c63ad30645d69bbb851a98aec7e553793011a2c9e1e3f2580d5ba63b4e68d60b261b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100b19947e20c5e87114b09042227c24c92d174f3ad'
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
  note: "tools/verify_card.py, another model, from --prepare: own-run passes, other-run reverts Invalid signature; both signed entries require signer == ADDRESS; storage holds a nonce and a reentrancy flag"
  claims: "625b1adf9ccb442cb3175905809c2da18291456e7e457f5e50aaacce1969ed89"
related: []
---

## What happens

This account runs unverified payment logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, and what it holds would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0xb19947e20c5e87114b09042227c24c92d174f3ad#code) runs its signed entries only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0x4373ad7139b30b937b95b2f6d140be73e8e710ec) delegates to this logic, has nonce 34 and holds under 0.0001 ETH and 0.9918 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xb19947e20c5e87114b09042227c24c92d174f3ad. Two entries take a signature: 0x07f9f873, whose token must be USDT and whose sender must be the relayer the call names, and 0xbeda17c3, which skips the nonce forward. Both build an EIP-712 digest with the account as verifying contract and require the recovered signer to equal ADDRESS (pc 0x6a2 and 0xb6b), else "Invalid signature". The checks ran the second; the first was read. No ERC-1271 path, owner or stored key.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: another authority: the relayer is only named inside what the account signs, and the logic's storage is a nonce and a reentrancy flag.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 1 account delegates to 0xb19947e20c5e87114b09042227c24c92d174f3ad at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most. No account did at block 26,650,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: filed as a candidate from the delegates that are new since block 26,650,000.
- 2026-12-24: #5147: second reader re-read the delegate's bytecode, the accounts on the delegate at the block (Xatu code diffs, each confirmed on chain) and their holdings; confirmed.
