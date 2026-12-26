---
id: contract-ffc5827a-7702-own-key-only
format: 2
title: 'NFT-transfer logic accepts only the account''s own key'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xffc5827a4dcb8fd5dfa497454c9378636eb8c056"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xffc5827a4dcb8fd5dfa497454c9378636eb8c056#code
  proxy_of:
  copies: 100
  family: '0x893a9dd745297c706f5768245b85bd77fa041df9860f98e9ab3af765305072ad'
  upgradeable:
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: executed
checks:
- id: deleg
  code: '0xffc5827a4dcb8fd5dfa497454c9378636eb8c056'
  is: delegation
  target: '0xac5779847ef458118f14c85f3711e0fba5eb900c'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0xac577984'
  for: [evidence-2, justification, what]
- id: nonce
  nonce: '0xffc5827a4dcb8fd5dfa497454c9378636eb8c056'
  is: 1
  says: 'the account''s transaction nonce is 1: a key holder has signed for it'
  for: [evidence-2]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xffc5827a4dcb8fd5dfa497454c9378636eb8c056']
  is: 0
  says: 'the account holds no ETH'
  for: [evidence-2]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x958105c900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b90d1ec8959ab9684d59a862a19e0a7f981ffa990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f4d512da79d3d09163f694a89efa1ad7dc7255aa75c671a22940d88d0516f660aa4bd85cef55e017f6d20d07e2f07e8361809abb49254fa8da51b0787368db31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xac5779847ef458118f14c85f3711e0fba5eb900c'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100ac5779847ef458118f14c85f3711e0fba5eb900c'
    '0xb90d1ec8959ab9684d59a862a19e0a7f981ffa99':
      code: '0x00'
  is: '0x'
  says: 'with this logic delegated at a stand-in account, an NFT transfer signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x958105c900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b90d1ec8959ab9684d59a862a19e0a7f981ffa99000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cb96d85e3c08dba71a6206207aba9d9749e802baa7814032aa2e811d47909b150f4c61b1c7dc2291bab196f7af5b45fd5623150c9527130a966460212a3550fb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xac5779847ef458118f14c85f3711e0fba5eb900c'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100ac5779847ef458118f14c85f3711e0fba5eb900c'
    '0xb90d1ec8959ab9684d59a862a19e0a7f981ffa99':
      code: '0x00'
  reverts_with: '0x5cd5d233'
  says: 'the same signed by another key reverts'
  for: [evidence-1, what, action, justification]
- id: relay-only
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x958105c900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000003055e2210199ee05225142b58e82d4516887bafb0000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b90d1ec8959ab9684d59a862a19e0a7f981ffa990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f4d512da79d3d09163f694a89efa1ad7dc7255aa75c671a22940d88d0516f660aa4bd85cef55e017f6d20d07e2f07e8361809abb49254fa8da51b0787368db31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100ac5779847ef458118f14c85f3711e0fba5eb900c'
    '0xb90d1ec8959ab9684d59a862a19e0a7f981ffa99':
      code: '0x00'
  reverts_with: '0x957fb99f'
  says: 'the signed call is taken only from the logic contract itself, which relays it'
  for: [notes]
- id: second-entry
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x16f35f1b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x644e5cbda152b8623a6603f7d11469dd27f85750'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100ac5779847ef458118f14c85f3711e0fba5eb900c'
  reverts_with: '0x957fb99f'
  says: 'the second entry at the account refuses the fixed relayer too: it is taken only from the logic contract'
  for: [notes]
- id: relayer-at-account
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0x1c3a5b86000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x644e5cbda152b8623a6603f7d11469dd27f85750'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef0100ac5779847ef458118f14c85f3711e0fba5eb900c'
  reverts_with: '0x593353a9'
  says: 'a relayer batch entry sent by the fixed relayer to an account reverts OnlyDirect: it runs only at the logic contract'
  for: [notes]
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
- id: nft
  call: '0x3e0f51d5c9d20f51d8224b18a5bc897a4440674b'
  fn: ownerOf(uint256)(address)
  args: [823]
  is: '0xffc5827a4dcb8fd5dfa497454c9378636eb8c056'
  says: 'the account holds token 823 of the Frotown collection'
  for: [evidence-2, what]
- id: fleet
  tx: '0x5134c7df788d4a2b46c2e7285252995c14f8146be5e16416f1f970534a9c424b'
  to: '0xac5779847ef458118f14c85f3711e0fba5eb900c'
  ok: true
  says: 'the relayer 0x644e5cbd sent this one transaction, whose authorizations delegated all 100 accounts'
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: both account entries take only the logic contract as caller and need a signature recovering ADDRESS; relayer entries run only at the logic; ownerOf(823) is the account"
  claims: "f165fe58db4e59b8f1b768e25378cd23bb2285d7574a152635b27c81d5bf42b7"
related: []
---

## What happens

This account runs unverified NFT-transfer logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, and its NFT would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0xac5779847ef458118f14c85f3711e0fba5eb900c#code) sends the account's NFTs to a recipient only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0xffc5827a4dcb8fd5dfa497454c9378636eb8c056) delegates to this logic, has nonce 1 and holds no ETH and one NFT, Frotown 823.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xac5779847ef458118f14c85f3711e0fba5eb900c. The entry at the account, 0x958105c9, takes a list of NFTs, a recipient, a deadline, a nonce and a signature. It takes calls only from the logic contract, recovers the signer and requires it to equal ADDRESS, else 0x5cd5d233; it then makes ERC-721 or ERC-1155 transfers. A second entry at the account, 0x16f35f1b, has the same caller and deadline checks and requires a signed message that recovers ADDRESS (pc 0x407 to 0x53e). The logic contract's own batch entries (0x1c3a5b86, 0xb165da55) answer one fixed relayer, 0x644e5cbd, run only at the logic contract (0x593353a9 at an account), and pass the signature on. No ERC-1271 entry, owner or stored key, and nothing here moves ETH.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: the fixed relayer as another authority: it can send the call, but another key's signature reverts, and it reaches neither account entry directly (runs).
- NFTs read at the block: every ERC-721 and ERC-1155 token Etherscan shows the 100 accounts receiving, asked of its contract; XATU's ERC-721 transfers agree. Only this account holds one, Frotown 823; the 99 others hold no NFT, no priced token and under 0.0001 ETH.
- Whose: one operator's. A single transaction of 0x644e5cbd at block 26,121,004 delegated all 100 accounts, and that address is the fixed relayer of the logic. Four of the accounts tried a mint in one block (25,984,883) and then sent it the same 0.00184 ETH each.
- Etherscan has no source for the delegate at 2026-12-24.
- Copies: 100 accounts delegate to 0xac5779847ef458118f14c85f3711e0fba5eb900c at block 26,700,000 (XATU code diffs, each read on the node); this card is on the only one that holds an NFT.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: prepared as a candidate from the delegates in use that #3423's reading had skipped.
- 2026-12-24: #5172: second reader re-ran the signature runs at 30M gas, found 0x16f35f1b to be a second account entry with its own signature check (not a relayer entry), ran the relayer against both account entries, and listed the accounts on the delegate at the block; confirmed.
