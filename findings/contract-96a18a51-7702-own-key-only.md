---
id: contract-96a18a51-7702-own-key-only
format: 2
title: Account's funds lock if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  code: bytecode
  code_url: https://etherscan.io/address/0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f#code
  copies: 155
  family: '0x2111fb2808356e372920742e42cafa538a9b8b83056545a8a5a9af8906078978'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  is: delegation
  target: '0x7515a27fcdc852039a1a1d7a512ae2e0e406b698'
  says: the account's code is an EIP-7702 delegation to 0x7515a27f
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: logiccode
  code: '0x7515a27fcdc852039a1a1d7a512ae2e0e406b698'
  is: contract
  says: the delegate holds 7,239 bytes of unverified contract code
  for:
  - evidence-1
  - what
- id: nonce
  nonce: '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  is: 204
  says: the account has sent 204 transactions, so it is an EOA in use
  for:
  - evidence-2
  - whose
- id: sweepnonce
  call: '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  fn: sweepNonce()(uint256)
  is: 1
  says: the account's signed-batch nonce is 1
  for:
  - notes
- id: domain
  call: '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  fn: domainSeparator()(bytes32)
  is: '0xcc2e007155839d17dbb23c20d7455fd0a7009c19795c25d91bc989a06ef7ef5f'
  says: the account's EIP-712 domain separator
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  is: '222997766493135'
  says: the account holds 0.000223 ETH
  for:
  - evidence-2
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  is: '231528'
  says: the account holds 0.231528 USDC
  for:
  - evidence-2
  - what
  - whose
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f'
  is: '1'
  says: the account holds 1 wei of stETH
  for:
  - notes
- id: no1271
  bytecode: '0x7515a27fcdc852039a1a1d7a512ae2e0e406b698'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic selector is absent from the delegate's code
  for:
  - evidence-1
  - what
- id: own
  call: '0xd5378c23ed6508abf3459807ba5786fdcd3fe0c8'
  data: '0xa89e07ad0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007fffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416c718a3dc75f9677dccfc536e5d8b8e7d2c189322db7284f56b9f3c36950898d4b526173ea00d124a51b1bd586a4eae23995d342b9ca83e492afc53a9604d5091c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd5378c23ed6508abf3459807ba5786fdcd3fe0c8':
      code: '0xef01007515a27fcdc852039a1a1d7a512ae2e0e406b698'
  is: 0x
  says: an account given this delegation accepts a batch signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xd5378c23ed6508abf3459807ba5786fdcd3fe0c8'
  data: '0xa89e07ad0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007fffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419ab1718562f108bcf1a95423e5a4ad301a32253cc167434f308bab810bb4afc3792e6db7d12d3a0c305e56d9865864f82497564feff8f38855219f4a8f5eda451c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd5378c23ed6508abf3459807ba5786fdcd3fe0c8':
      code: '0xef01007515a27fcdc852039a1a1d7a512ae2e0e406b698'
  reverts_with: bad sig
  says: the same batch signed by another key reverts with 'bad sig'
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xd5378c23ed6508abf3459807ba5786fdcd3fe0c8'
  data: '0xa89e07ad0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007fffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419ab1718562f108bcf1a95423e5a4ad301a32253cc167434f308bab810bb4afc3792e6db7d12d3a0c305e56d9865864f82497564feff8f38855219f4a8f5eda451c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd5378c23ed6508abf3459807ba5786fdcd3fe0c8':
      code: '0xef01007515a27fcdc852039a1a1d7a512ae2e0e406b698'
    '0xf342b6d9ee2ed6cea5ccc17611a05908f11786d7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: bad sig
  says: the other key's signature still reverts when that key answers ERC-1271
  for:
  - evidence-1
  - what
- id: own2
  call: '0xf342b6d9ee2ed6cea5ccc17611a05908f11786d7'
  data: '0xa89e07ad0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007fffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004101aef603dfdad032d307bb6f4a7ecca7fa47122534c453919611c192dcb01b3e647629458fba1374c3e7f9438786a5faf8431bb47940adeadb0bc0e53e2b67cb1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf342b6d9ee2ed6cea5ccc17611a05908f11786d7':
      code: '0xef01007515a27fcdc852039a1a1d7a512ae2e0e406b698'
  is: 0x
  says: a second account given this delegation accepts a batch signed by its own key
  for:
  - evidence-1
  - what
- id: noproxy
  storage: '0x7515a27fcdc852039a1a1d7a512ae2e0e406b698'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the delegate's EIP-1967 implementation slot is empty, so it is not a proxy
  for:
  - notes
- id: eip8151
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
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96a18a51, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified EIP-7702 delegate 0x7515a27f (7,239 bytes): its signed entry accepts only a signature
    recovering to the account itself (call checks with the delegation overridden on a test account: own key accepted,
    another key and an ERC-1271 stub rejected), no ERC-1271 selector, ecrecover forwards all gas, no TSTORE. PQ-20
    migration notice, INFORMATIONAL, funds-locked: the account holds 0.000223 ETH and 0.231528 USDC. Keep the delegation
    or move to logic with another key. Refuter agreed; candidate (bytecode).'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the 7702 delegation, own-key-only batch (other key and ERC-1271 stub revert 'bad sig', second account accepts its own key), no ERC-1271 selector, and held ETH and USDC; no duplicate."
  claims: "0ae86566a8bd3740810f4fa471535b904e27465c84ba18728dc90add932de16b"
related: []
---

## What happens

This account delegates to unverified logic at 0x7515a27f via EIP-7702, which keeps working. Its signed entry accepts a batch only when ECDSA recovers the account itself, with no ERC-1271 fallback. As real code its own key would recover nothing and it could not send transactions, so its funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0x7515a27fcdc852039a1a1d7a512ae2e0e406b698#code) accepts a batch signed by the account's own key and rejects another key, even with ERC-1271 at that key.
- The [account](https://etherscan.io/address/0x96a18a51d8e8320cba1e4ae45c69fbec0146a14f) delegates to this logic, has nonce 204 and holds 0.231528 USDC and 0.000223 ETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 delegation to 0x7515a27fcdc852039a1a1d7a512ae2e0e406b698, 7,239 bytes of unverified code. Its dispatcher serves 0xa89e07ad (signed batch), 0xa2c25b8e (relays 0xa89e07ad to given accounts), 0xdded64a9 (digest view), 0xa0f2e784 sweepNonce, 0xf698da25 domainSeparator, ERC-721/1155 receiver callbacks and ERC-165. 0xa89e07ad checks the deadline and a nonzero recipient, reads the nonce from storage slot 0x669c4abcdbd88d6a98f946f7742034cea9bcfabc141e21e53c79d068d342c900, computes an EIP-712 digest over the call, token and NFT arrays, recipient, two flags, nonce and deadline, recovers the signer with ecrecover (STATICCALL to 0x01 with all gas), and reverts 'bad sig' unless the recovered address is address(this); it then increments the slot and runs the batch. No stored key, owner or ERC-1271 path exists. An account given the delegation accepts its own key's signature and rejects another key's, even with an ERC-1271 stub at that key; a second account accepts its own key. Under EIP-8151 the account's own key recovers nothing as real code, and EIP-3607 stops it sending transactions, so its funds lock.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the 0x1626ba7e selector is absent from the delegate's runtime code, and a key whose address answers the magic value still reverts 'bad sig' (stub).
- Ruled out: a fixed or stored key: two throwaway accounts given the delegation each accept their own key's signature (own, own2); the code compares the recovered address with address(this).
- Ruled out: an unsigned path: every other entry is a view or a token-receiver callback; 0xa2c25b8e only builds calls to 0xa89e07ad on the accounts it is given, and the call, token, NFT and ETH sweeps run inside 0xa89e07ad after the signature check.
- Ruled out: a fault usable today: no entry moves this account's funds without a signature that recovers the account itself.
- Ruled out: a proxy or implementation: this address's own code is the delegation; the delegate's EIP-1967 implementation slot is empty (noproxy).
- Ruled out: a sender gas limit or fixed-gas issue: the recovery forwards all gas (GAS opcode), so this is a migration notice, not a gas finding.
- Ruled out: dormant or closed: the account has nonce 204 and a sweep nonce of 1, so it is in use; its holder can keep the delegation.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 155, every account on the delegate at block 26,438,999 (#3670); 1 left out, in another delegate's list.
