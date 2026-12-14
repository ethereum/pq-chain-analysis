---
id: tshieldtoken-dd3d6487-signed-shortcut-lost
format: 2
title: TShield (TSHLD) holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Holders moving to real code lose only permit; approve still works. The token is dormant until its
  owner acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  name: TShieldToken
  code: verified
  code_url: https://etherscan.io/address/0xdd3d648733fa986a041241c18bbe08a53297ffab#code
  copies: 22
  family: e44bc13e6b94133ae78fc62015c3724d
  upgradeable: 'no'
  admin: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, from any TSHLD holder account that moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  file: TShieldToken.sol
  lines:
  - 4005
  - 4028
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the named holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  file: TShieldToken.sol
  lines:
  - 904
  - 907
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is mapped to InvalidSignature, which recover turns into a revert
  for:
  - justification
  - what
- id: approve-src
  source: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  file: TShieldToken.sol
  lines:
  - 434
  - 438
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: recover-gas
  bytecode: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  has: 6020604051602081039080840390855afa
  says: the recovery calls the precompile with all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: no1271-sel
  bytecode: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: mint
  source: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  file: TShieldToken.sol
  lines:
  - 4278
  - 4284
  has: _mint(msg.sender, TOTAL_SUPPLY);
  says: the constructor mints the whole supply to the deployer
  for:
  - notes
- id: name
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: name()(string)
  is: TShield
  says: the token's name is TShield
  for:
  - what
- id: symbol
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: symbol()(string)
  is: TSHLD
  says: the token's symbol is TSHLD
  for:
  - what
- id: supply
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 TSHLD exist
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: owner()(address)
  is: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  says: the token's owner
  for:
  - notes
- id: owner-eoa
  code: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: bal-owner
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  is: '45000000000000000000000000'
  says: the owner holds 45,000,000 TSHLD
  for:
  - evidence-2
  - justification
  - what
- id: bal-presale
  call: '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  is: '55000000000000000000000000'
  says: the presale contract holds 55,000,000 TSHLD
  for:
  - evidence-2
  - justification
  - what
- id: presale-owner
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  fn: owner()(address)
  is: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  says: the presale contract's owner is the token's owner
  for:
  - what
- id: presale-token
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0x450c8f59'
  is: '0x000000000000000000000000dd3d648733fa986a041241c18bbe08a53297ffab'
  says: the presale contract sells this token
  for:
  - what
- id: sold
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0x63b20117'
  is: '0x000000000000000000000000000000000000000000000000714fe83d6f108000'
  says: 8.165 TSHLD have been sold in the presale
  for:
  - notes
- id: end-presale
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0xa43be57b'
  from: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  is: 0x
  says: the owner can end the presale
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd3d648733fa986a041241c18bbe08a53297ffab'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: owner-nonce
  nonce: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  is: 304
  says: the owner has sent 304 transactions
  for:
  - what
- id: not-active
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0x60d938dc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the presale is not active (isPresaleActive is false)
  for:
  - evidence-3
- id: not-ended
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0xe580b2b0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the presale has not been ended (presaleEnded is false)
  for:
  - evidence-3
- id: buy-closed
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0xd0febe4c'
  from: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  reverts_with: Presale is not active
  says: 'buying with ETH (buyTokens) reverts: the presale is not active'
  for:
  - evidence-3
  - justification
  - what
- id: buy-stable
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0x8efc45d5000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Presale is not active
  says: 'buying with a stablecoin (buyTokensWithStablecoin) reverts: the presale is not active'
  for:
  - evidence-3
  - what
- id: start-closed
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0xa132aad1000000000000000000000000000000000000000000000000000000000000001e'
  from: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  reverts_with: Presale already started
  says: the owner cannot start the presale again (startPresale reverts)
  for:
  - evidence-3
  - justification
  - what
- id: withdraw-closed
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0x8d8f2adb'
  from: '0xad1d370fbf42562d7a12224706abf5dc44c6dc29'
  reverts_with: Presale not ended
  says: withdrawing bought tokens (withdrawTokens) reverts until the presale is ended
  for:
  - notes
- id: end-other
  call: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  data: '0xa43be57b'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: an account other than the owner cannot end the presale (OwnableUnauthorizedAccount)
  for:
  - notes
- id: owner-buy
  logs: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  topic: '0xd5249cada4fc3ed9e82bbb9f9418330de80562be437eb6666d415c9216fe7d9d'
  topics:
  - '0x000000000000000000000000ad1d370fbf42562d7a12224706abf5dc44c6dc29'
  from: 22274483
  to: 22274483
  count: 1
  has: 714fe83d6f108000
  says: at block 22,274,483 the presale logged TokensPurchased of 8.165 TSHLD with the owner as buyer
  for:
  - notes
- id: buy-tx
  tx: '0xaf7b1d5353a37943c3eb1f1f6bc31614313300741ef82d0b294d81766bac4583'
  to: '0xe268289853858782edeb680f28eb0f6dbe8d319b'
  ok: true
  says: that purchase transaction to the presale succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-dd3d6487, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TShieldToken 0xdd3d6487, standalone OZ 5.x ERC-20 (ERC20Permit, Ownable, Pausable), no proxy.
    permit recovers the signer with ECDSA.recover and reverts unless it equals the named holder; no ERC-1271 branch.
    Under EIP-8151 a zero recovery maps to InvalidSignature and reverts, so holders whose accounts take real code
    lose permit; approve by direct call still works. Not paused at block 26438999. Dormant: of 100,000,000 TSHLD
    the owner EOA 0xad1d37 holds 45,000,000 and its presale 0xe26828 holds 55,000,000; the presale is stalled (buy
    reverts ''Presale is not active'', start reverts ''Presale already started''); the owner can end it. Holds 0
    ETH and no priced token, so whose is null. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost, confirmed. A refuter
    objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned checks substantiate balances, dormant use and presale guards, and no duplicate is filed."
  claims: "f67cf8ae3b2d6f20180d42c1646a059054c3fa5d0cadf82c6f5bd40f62644518"
related: []
---

## What happens

TShield (TSHLD) holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Dormant: only the owner and its stalled presale hold TSHLD; the owner can start use itself.

## Evidence

- [permit](https://etherscan.io/address/0xdd3d648733fa986a041241c18bbe08a53297ffab#code) recovers the signer with ECDSA and reverts unless it is the named holder; approve sets the caller's allowance with no signature.
- [The token](https://etherscan.io/address/0xdd3d648733fa986a041241c18bbe08a53297ffab#readContract): its owner holds 45,000,000 TSHLD and its presale contract 55,000,000 of the 100,000,000.
- [The presale](https://etherscan.io/address/0xe268289853858782edeb680f28eb0f6dbe8d319b#code) is stalled: buying reverts 'Presale is not active' and starting reverts 'Presale already started'.

## Reviewer notes

### Mechanism

TShieldToken is a standalone OpenZeppelin 5.x ERC-20 with ERC20Permit, Burnable, Ownable and Pausable, no proxy; the constructor mints the whole 100,000,000 TSHLD to the deployer. permit (lines 4005-4028) checks the deadline, hashes the request with the holder's nonce, recovers the signer with ECDSA.recover and reverts ERC2612InvalidSigner unless it equals the named holder, then sets the allowance. Under EIP-8151 ecrecover returns zero for a holder whose account has real code; tryRecover maps zero to InvalidSignature and recover reverts (lines 904-907), so that holder's permits fail. There is no ERC-1271 branch. approve (lines 434-438) sets the same allowance for the caller with no signature. The recovery calls the precompile with all remaining gas. At the block the owner, an account without code that has sent 304 transactions, holds 45,000,000 TSHLD and the presale contract 0xe268…319b, owned by the same account and selling this token, holds 55,000,000: the whole supply. The token is dormant. The presale is neither active nor ended: buyTokens and buyTokensWithStablecoin revert 'Presale is not active', startPresale reverts 'Presale already started', withdrawTokens reverts 'Presale not ended'. The 8.165 TSHLD sold there went to the owner itself at block 22,274,483. Only the owner can call endPresale, which succeeds from it.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4022-4025) and the runtime code holds no isValidSignature selector.
- Ruled out: a rated issue: the recovery calls the precompile with all remaining gas and no party holds a signature the token checks later.
- Ruled out: a closed path: permit carries no pause or owner guard (lines 4005-4013) and the token is not paused at the block.
- Ruled out: an implementation behind a proxy: the constructor sets everything and the supply sits with this token's holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
