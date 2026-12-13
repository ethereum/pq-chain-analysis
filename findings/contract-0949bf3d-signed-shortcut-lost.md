---
id: contract-0949bf3d-signed-shortcut-lost
format: 2
title: Signed withdrawals stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed withdrawal is lost if the key's account takes real code; the owner's direct withdraw
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0949bf3d87f4204e5b8fe253d2592aceea952f5e#code
  proxy_of: '0x02ace711959537064661811a668f4c46400c8549'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1637cac8ac6777ce54a4095e6e4b546a17b17b38'
value:
  usd: 5
  basis: held
activity: {}
impact: liveness
action: Release withdrawals with the owner's direct withdraw call, or set a new signer, once the signer key's account
  moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 5b60d8549091506001600160a01b038083169116148061156f57506033546001600160a01b038281169116145b
  says: the recovered address is compared with storage slot 0xd8 (withdrawSigner) or slot 0x33 (owner)
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  data: '0x8376742f00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000003b9ac9ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signer
  says: a withdrawal signed by another key is refused with 'invalid signer'
  for:
  - evidence-1
  - what
- id: withdrawn
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 5b5f84815260d6602052604090205460ff16156121755760405162461bcd60e51b815260206004820152600d60248201526c1a59081dda5d1a191c985dd959609a1b
  says: the signed path marks each withdrawal id as used and refuses a reused one
  for:
  - what
- id: no-1271
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  fn: withdrawSigner()(address)
  is: '0x1637cac8ac6777ce54a4095e6e4b546a17b17b38'
  says: the withdraw signer is 0x1637cac8...7b38 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  fn: owner()(address)
  is: '0x1637cac8ac6777ce54a4095e6e4b546a17b17b38'
  says: the owner is the same account at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1637cac8ac6777ce54a4095e6e4b546a17b17b38'
  is: delegation
  target: '0x691a34caa1bcd13392a21e4d309a19eab37c752d'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - evidence-3
  - what
- id: setter
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 5b60d880546001600160a01b0319166001600160a01b039290921691909117905556
  says: setWithdrawSigner writes the new signer into slot 0xd8
  for:
  - action
- id: setter-owner
  call: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  data: '0x7ccbfe7c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1637cac8ac6777ce54a4095e6e4b546a17b17b38'
  is: 0x
  says: the owner can call setWithdrawSigner at the block
  for:
  - action
- id: setter-other
  call: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  data: '0x7ccbfe7c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - notes
- id: direct-gate
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 5b611b7d611c69565b
  says: withdraw (0xf8473db0) starts with the owner check at 0x1c69
  for:
  - evidence-2
- id: direct-shared
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 5b6020026020010151612127565b50600101611bdc56
  says: withdraw's loop calls the payout routine 0x2127 for each entry
  for:
  - evidence-2
  - justification
  - what
- id: signed-shared
  bytecode: '0x02ace711959537064661811a668f4c46400c8549'
  has: 5b6115db82356115c16060850160408601612625565b60208501356115d66080870160608801612625565b612127565b50505056
  says: the signed withdrawal calls the same payout routine 0x2127 after its signer check
  for:
  - evidence-2
  - what
- id: direct-owner
  call: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  data: '0xf8473db0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9ac9ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1637cac8ac6777ce54a4095e6e4b546a17b17b38'
  is: 0x
  says: the owner can release a withdrawal of 1 USDT unit with no signature at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x0949bf3d87f4204e5b8fe253d2592aceea952f5e'
  data: '0xf8473db0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9ac9ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller of withdraw is refused
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0949bf3d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: withdrawals are not released only by signature; the owner (same account as the signer)
    releases them directly with withdraw(uint256[],address[],address[],uint256[]), sharing withdrawnIds; pattern:
    the same act stays open to the key holder by a direct call, so this is PQ-19 (signed shortcut lost), not PQ-17
    (the card was edited after this answer)'
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy to unverified 0x02ace711: signed withdrawals accept only the withdraw signer or the owner,
    the same account, which can also release withdrawals directly with withdraw(...) and no signature. Moved to
    signed-shortcut-lost, PQ-19 INFORMATIONAL, after the refuter''s objection, with call checks from the owner and
    another account. Whose tokens are paid out stays an open question.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation bytecode compares the ecrecover result with slot 0xd8 or 0x33 before payout 0x2127; owner-only withdraw reaches 0x2127 unsigned (call succeeds); signer = owner, a 7702 delegation"
  claims: "b775b8fa1e1a456409d9f220a10a71c6c8a62784b630a162a6e27ec875a9e229"
related: []
---

## What happens

This proxy releases a withdrawal on an ECDSA signature from its withdraw signer or owner, one key at the block; that owner can also release it by a direct call. If that account takes real code, only the signed path is refused; an EIP-7702 delegation keeps working.

## Evidence

- The [signed withdrawal](https://etherscan.io/address/0x02ace711959537064661811a668f4c46400c8549#code) recovers the signature with ECDSA and reverts unless it is the withdraw signer or the owner.
- The owner's [withdraw](https://etherscan.io/address/0x02ace711959537064661811a668f4c46400c8549#code) releases the same withdrawals without a signature; any other caller is refused.
- Signer and owner at the block are [0x1637…7b38](https://etherscan.io/address/0x1637cac8ac6777ce54a4095e6e4b546a17b17b38), an account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The proxy runs the unverified implementation 0x02ace711 (EIP-1967 slot). Function 0x8376742f (bytes, uint256, uint256, address, address) recovers the signer through the ecrecover precompile with all remaining gas (offset 0x2567) and requires it to equal slot 0xd8 (withdrawSigner) or slot 0x33 (owner), else reverts 'invalid signer' (0x1543-0x15ab); it then calls the internal payout at 0x2127, which marks the id in withdrawnIds (slot 0xd6, 'id withdrawed' on reuse), transfers the token and emits an event. withdraw(uint256[],address[],address[],uint256[]) (0xf8473db0, body at 0x1b75) first runs the Ownable check on slot 0x33 (0x1c69), then loops over the arrays and calls the same 0x2127 for each entry, with no signature. The owner and the withdraw signer are the same account (0x1637cac8...7b38, an EIP-7702 delegation) at the block, so the key holder keeps the direct path after moving to real code; setWithdrawSigner (0x7ccbfe7c, owner only) also replaces the signer. If a different key is set as signer later, only the owner keeps the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's code.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS, all remaining gas, so nothing fails at activation.
- Ruled out: a stored-signer notice (rotate-signer-before-migrating): the same withdrawals stay open to the key holder, who is the owner, by the direct withdraw call, so only a signed shortcut is lost.
- Ruled out: a renounced owner: owner() is 0x1637cac8...7b38 at the block; eth_calls of withdraw and setWithdrawSigner from it succeed, from another address they revert 'Ownable: caller is not the owner'.
- Ruled out: the implementation 0x02ace711 itself: its row was removed (initializers disabled, owner and signer zero); this proxy is the address in use (depositSequence 6608, userId 2941 at the block).
- Ruled out: a rated issue (voided-by-migration): the owner can release any withdrawal directly, so whoever holds a signed withdrawal relies on the same key holder either way.

### Questions

- Whose tokens the signed withdrawals pay out (users' deposits or the operator's rewards) is not read: the proxy holds 5.32 USDT at the block, and its deposits' destination was not followed in the unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
