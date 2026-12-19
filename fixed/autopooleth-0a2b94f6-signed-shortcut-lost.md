---
id: autopooleth-0a2b94f6-signed-shortcut-lost
format: 2
title: autoETH holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  name: AutopoolETH
  code: verified
  code_url: https://etherscan.io/address/0xf90bb2baa90b457a35c37c5a96de2720ce367281#code
  proxy_of: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  copies: 1
value:
  usd: 5158
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell autoETH holders whose accounts will take real code to approve spenders by a direct call instead of
  a signed permit.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  has: 363d3d373d3d3d363d73f90bb2baa90b457a35c37c5a96de2720ce3672815af43d82803e903d91602b57fd5bf3
  says: this address is a minimal clone of AutopoolETH 0xf90bb2ba...7281
  for:
  - notes
- id: name
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: name()(string)
  args: []
  is: Tokemak autoETH
  says: the pool's name is Tokemak autoETH
  for:
  - what
- id: symbol
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: symbol()(string)
  args: []
  is: autoETH
  says: the share symbol is autoETH
  for:
  - notes
- id: asset
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: asset()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's asset is WETH
  for:
  - what
- id: supply
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: totalSupply()(uint256)
  args: []
  is: '7169553005858852796782'
  says: the pool has 7,169.55 shares
  for:
  - what
  - whose
- id: dead
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '100000'
  says: only 100,000 share units sit at the dead address
  for:
  - whose
- id: assets
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: totalAssets()(uint256)
  args: []
  is: '7513995559195935750550'
  says: the pool reports 7,513.99 WETH of total assets
  for:
  - notes
- id: paused
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: paused()(bool)
  args: []
  is: false
  says: the pool is not paused
  for:
  - notes
- id: shutdown
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  fn: isShutdown()(bool)
  args: []
  is: false
  says: the pool is not shut down
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  is: '2858241866299732968'
  says: the pool itself holds 2.858 WETH
  for:
  - notes
- id: lib
  bytecode: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  has: 7342699e483c5baa8e9aad5f7d804127c034a0328f
  says: AutopoolETH pushes the token library's address as a constant
  for:
  - notes
- id: lib-ecdsa
  bytecode: '0x42699e483c5baa8e9aad5f7d804127c034a0328f'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the token library holds OpenZeppelin''s ''ECDSA: invalid signature'''
  for:
  - notes
- id: permit-body
  source: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  file: src/vault/AutopoolETH.sol
  lines:
  - 649
  - 659
  has: _tokenData.permit(owner, spender, value, deadline, v, r, s);
  says: the pool's permit hands off to the token library
  for:
  - what
- id: recover
  source: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  file: src/vault/libs/AutopoolToken.sol
  line: 146
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the library's permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  file: src/vault/libs/AutopoolToken.sol
  lines:
  - 147
  - 148
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  file: src/vault/AutopoolETH.sol
  lines:
  - 612
  - 614
  has: return _tokenData.approve(spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: permit-wrong
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e460000000000000000000000008db9e82b592c657fa626e6f516e3efa930f43a6e0000000000000000000000001111111111111111111111111111111111111111'
  says: a permit signed by another key reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a signature that recovers nothing reverts with ECDSA: invalid signature'
  for:
  - what
- id: approve
  call: '0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  has: 1626ba7e
  absent: true
  says: the pool's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf90bb2baa90b457a35c37c5a96de2720ce367281'
  has: 20c13b0b
  absent: true
  says: the pool's code holds no legacy isValidSignature selector
  for:
  - what
- id: lib-no-1271
  bytecode: '0x42699e483c5baa8e9aad5f7d804127c034a0328f'
  has: 1626ba7e
  absent: true
  says: the token library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a2b94f6, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Tokemak autoETH, richest copy in use of the removed AutopoolETH template).
    permit via the AutopoolToken library recovers with OpenZeppelin ECDSA and must equal the owner (no ERC-1271);
    approve is direct and not paused; the router''s selfPermit uses the caller as owner. 7,169.55 shares, 7,513.99
    WETH reported (users). INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

Tokemak autoETH, a WETH vault with 7,169.55 shares, accepts a permit on its shares only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0xf90bb2baa90b457a35c37c5a96de2720ce367281#code) recovers the signer with OpenZeppelin ECDSA and reverts unless it equals the owner; nothing asks the owner's account.
- [approve](https://etherscan.io/address/0xf90bb2baa90b457a35c37c5a96de2720ce367281#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

0x0a2b94f6871c1d7a32fe58e1ab5e6dea2f114e56 is an EIP-1167 clone of the verified AutopoolETH 0xf90bb2baa90b457a35c37c5a96de2720ce367281 (name Tokemak autoETH, symbol autoETH, asset WETH, not paused, not shut down). AutopoolETH.permit (src/vault/AutopoolETH.sol, lines 649-659) calls the linked library AutopoolToken (0x42699e483c5baa8e9aad5f7d804127c034a0328f, pushed as a constant), whose permit (src/vault/libs/AutopoolToken.sol, lines 120-152) checks the deadline, takes nonces[owner]++, builds the EIP-712 hash with the pool's DOMAIN_SEPARATOR, recovers with ECDSA.recover (line 146) and reverts with ERC2612InvalidSigner unless the signer equals the owner named in the call (lines 147-148). AutopoolETH.approve (line 612) sets the caller's own allowance through the library, with no pause check. Neither isValidSignature selector is in the pool's or the library's code. Under EIP-8151 the precompile returns nothing for an account with real code, so ECDSA.recover reverts ('ECDSA: invalid signature') and that owner's permits fail; a delegated account still recovers. Supply 7,169,553,005,858,852,796,782 share units; 100,000 sit at 0x000000000000000000000000000000000000dEaD from initialization; totalAssets reports 7,513,995,559,195,935,750,550 wei of WETH; the pool holds 2.858 WETH itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An unused address or an implementation used only by clones: this clone has its own initialized state, 7,169.55 shares held by others than the dead address and 7,513.99 WETH of reported assets.
- Ruled out: An ERC-1271 or code-first route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the pool's code or in the token library's, and permit calls ECDSA.recover directly.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount.
- Ruled out: The filed card autopooltoken-c7d7f434-signed-shortcut-lost (Tokemak autoUSD's AutopoolToken, another family) reads the same permit the same way; no conflict. The Rewards cards rewards-30ddef8c and rewards-ba7c0fbc concern a stored rewards signer, another issue.
- Ruled out: The family's row: the AutopoolETH template 0xb6628eb21cf42c1d5761a10c481c9f278a4f79de was removed in this review as never used; this clone of a sibling template, whose token library differs only in its own address and metadata hash, carries the card.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
