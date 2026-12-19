---
id: contract-861099bc-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0x861099bc8e64dd1b82b320b0420ef39f341dfa6c'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x861099bc8e64dd1b82b320b0420ef39f341dfa6c#code
  proxy_of: null
  copies: 6
  family: '0x6d25938d9144a6d494c4d4a23d38a20dfc589c5483f54c9628b4f513b803b7e7'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4, DeepSeek
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks re-ran at the block: the account delegates to the unverified logic; own/other show a batch signed by the account''s key runs and another key reverts; the logic has no ERC-1271 selector; as real code its key recovers nothing, so its signed batches stop. Candidate; the open question on unpriced tokens keeps impact liveness.'
  claims: 49229adcb638778aad5ea9cb5d66a0dedb6b4986efcd56860c97df99a04d63d2
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: the own and other calls show execute(bytes32,bytes) runs a batch for the account''s own key and reverts 0x8baa579f for another; no1271 absent; deleg and bal read'
  claims: 3574eeb20f3841dabb185f92477d06be9533d709613fe4679072774b2cad330d
related: []
checks:
- id: logiccode
  code: '0x02ee251b0cf63d5f9a17134ad9cf3ecb881fa99e'
  is: contract
  says: the address holds runtime code
  for:
  - notes
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0xe9ae5c530100000000000000000000000000000078210001000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415a66e05235a610de5d81225f1e16623e19ee70262c5f537847f2beed9e61c64b3ec7c0f2a0b0324f5417183def819faebd4a5a3d1ffc5fdeb6289279300b90a61b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef010002ee251b0cf63d5f9a17134ad9cf3ecb881fa99e'
  says: an account given the delegation runs a batch signed by its own key and returns nothing
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0xe9ae5c530100000000000000000000000000000078210001000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000419104fd96210e4c00b1da4623c867372d7375c97535227002fa89b7adee64191e7aa8eaaffdcede8089b4fbf9fd44bfda4f58d4abac174b090c99d527835060501b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef010002ee251b0cf63d5f9a17134ad9cf3ecb881fa99e'
  says: the same call signed by another key reverts
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x02ee251b0cf63d5f9a17134ad9cf3ecb881fa99e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - what
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: deleg
  code: '0x861099bc8e64dd1b82b320b0420ef39f341dfa6c'
  is: delegation
  target: '0x02ee251b0cf63d5f9a17134ad9cf3ecb881fa99e'
  says: the account's code is an EIP-7702 delegation to the logic at 0x02ee…a99e
  for:
  - what
  - justification
  - action
  - evidence-2
  - name
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x861099bc8e64dd1b82b320b0420ef39f341dfa6c'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: nonce
  nonce: '0x861099bc8e64dd1b82b320b0420ef39f341dfa6c'
  is: 19
  says: the account has a nonce of 19
  for:
  - notes
- id: cat
  call: '0x53fdca91fd33b9131b5ceade42a3edbd9b38edff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x861099bc8e64dd1b82b320b0420ef39f341dfa6c'
  is: '1000000000000000000'
  says: the account holds 1 Royal Cat (CAT), an unpriced token
  for:
  - notes
- id: dog
  call: '0x00e2b6d170740c15bf9fb01d0b6e77c0d4510e32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x861099bc8e64dd1b82b320b0420ef39f341dfa6c'
  is: '1000000000000000000'
  says: the account holds 1 Royal Dog (DOG), an unpriced token
  for:
  - notes
---
## What happens

This account delegates to unverified batch logic at 0x02ee251b through EIP-7702, which keeps working. The logic runs a batch only when its signature recovers to the account itself, with no ERC-1271 path. As real code its own key recovers nothing, so its signed batches stop.

## Evidence

- The [logic](https://etherscan.io/address/0x02ee251b0cf63d5f9a17134ad9cf3ecb881fa99e#code) runs a batch signed by the account's own key and reverts for another key's signature.
- The [account](https://etherscan.io/address/0x861099bc8e64dd1b82b320b0420ef39f341dfa6c) delegates to this logic and holds 0 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation to 0x02ee251b0cf63d5f9a17134ad9cf3ecb881fa99e, unverified batch logic. Its execute(bytes32,bytes) entry runs a batch only when the recovered signer equals address(this): the call checks own and other differ only in the signing key, and another key reverts 0x8baa579f. The logic has no ERC-1271 selector. As a delegation address(this) is the account and ecrecover still returns it under EIP-8151; as real code the account's own key would recover nothing, and EIP-3607 stops it sending, so its signed batches stop.

### Checks

Header facts read at block 26,650,000 by tools/new_finding.py: the account's code is a 23-byte delegation to this logic; value $0 (0 ETH and no priced tokens); nonce 19. The logic's call checks were re-run at the block. The study's delegate scan lists 6 accounts delegated to this logic at the block; this card is the one with the most activity and the other 5 are its copies. Ruled out: an ERC-1271 path (no isValidSignature selector); a direct unsigned path (the entry runs a batch only when the signature recovers the account; another key reverts).
- Reviewer (#3522): of the tokens the account ever received (XATU ERC-20 transfers up to the block), it still holds 1 CAT and 1 DOG, unpriced tokens of no established value; impact stays liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: re-filed on this delegating account from the delegate-logic card (task #3490); scaffolded at block 26,650,000.
