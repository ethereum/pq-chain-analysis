---
id: contract-a4871fee-rotate-signer-before-migrating
format: 2
title: Golf Club relayer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the relayer moves to real code; the owner can then set a new relayer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4871fee6118387959d4c935a91095c99081b7e5#code
  proxy_of: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  copies: 1
  upgradeable: 'yes'
  admin: '0x29625dda34770806ef7801a946bc7ef775af019b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the relayer key with updateRelayerAddress before the relayer's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  fn: name()(string)
  args: []
  is: Bored Ape Golf Club
  says: the token behind the proxy is named Bored Ape Golf Club
  for:
  - what
- id: supply
  call: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  fn: totalSupply()(uint256)
  args: []
  is: '5259'
  says: 5,259 tokens exist, held by their owners
  for:
  - whose
- id: selfbal
  call: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4871fee6118387959d4c935a91095c99081b7e5'
  is: '0'
  says: 'the contract holds none of its own tokens: staked tokens stay with their holders'
  for:
  - whose
- id: rec
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: cmp
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 610130549091506001600160a01b03808316911614611d4157
  says: the recovered address is compared with the address in storage slot 0x130
  for:
  - evidence-1
  - justification
  - what
- id: str
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 424147433a20496e76616c69642072656c61796572207369676e6572
  says: 'the failed comparison reverts with ''BAGC: Invalid relayer signer'''
  for:
  - evidence-1
- id: relayer
  storage: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  slot: '0x130'
  is: '0x0000000000000000000000006bdcd07f459f2e41c6aada62e2940c3583119250'
  says: the stored relayer key is 0x6bdcd07f…9250
  for:
  - justification
  - what
- id: relayercode
  code: '0x6bdcd07f459f2e41c6aada62e2940c3583119250'
  is: empty
  says: the relayer account has no code today
  for:
  - justification
- id: setter
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 5b611572611b1f565b61013080546001600160a01b0319166001600160a01b039290921691909117905556
  says: updateRelayerAddress runs the onlyOwner check (0x1b1f) and then writes the new address into slot 0x130
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setdispatch
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 63a32b2c5a1461062c
  says: selector 0xa32b2c5a is dispatched to the code that leads to that setter
  for:
  - action
  - evidence-2
- id: setsel
  selector: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  fn: updateRelayerAddress(address)
  says: the code has updateRelayerAddress(address)
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 5b60fb546001600160a01b031633146114d457
  says: the onlyOwner check compares the caller with the owner in slot 0xfb
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  fn: owner()(address)
  args: []
  is: '0xa7565f66bcde90d62dbb257ac3d8fc3dda7c41e8'
  says: the owner is 0xa7565f66…41e8
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xa7565f66bcde90d62dbb257ac3d8fc3dda7c41e8'
  min: 1238
  says: the owner account has sent 1,238 transactions
  for:
  - action
  - evidence-2
- id: no1271
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271s
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 0b135d3f
  absent: true
  says: nor through the shifted ERC-1271 selector
  for:
  - what
- id: pool1
  storage: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  slot: '0xf8a04ac52df5ce9f4d92e1fe4f31ac0a58f97fe32cbcea302d069d34b75f060a'
  is: '0x0000000000000000000000000000240000000000000000000000000000240001'
  says: 'pool 1: 36 staked of a 36 maximum'
  for:
  - what
- id: pool6
  storage: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  slot: '0x0fe2052c70e7c5218ceffa7baedc6da1f77087466e6d3b2e70f065124eed5b6d'
  is: '0x00000000000000000000000000000f00000000000000000000000000000f0001'
  says: 'pool 6: 15 of 15'
  for:
  - what
- id: pool7
  storage: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  slot: '0xd48c76a1b7abc4023f938a28676f8564472dc22a3b705cc04420d44555b71b7f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: pool 7 is not set
  for:
  - what
- id: poolfull
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 6001600160781b03161115610ccd5760405162461bcd60e51b8152602060048201526013602482015272109051d0c80e88141bdbdb081a5cc8199d5b1b
  says: 'staking reverts ''BAGC: Pool is full'' when count+1 exceeds the pool''s maximum'
  for:
  - what
- id: setpool
  selector: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  fn: setPool(uint256,uint16,uint256,uint120)
  says: the code has setPool, through which pools can be set again
  for:
  - what
- id: rdispatch
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 63d1ad3b51146106be57
  says: selector 0xd1ad3b51 is dispatched to 0x06be, which jumps to 0x1654
  for:
  - what
- id: tok
  call: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  fn: tokenByIndex(uint256)(uint256)
  args:
  - '3700'
  is: '10161'
  says: a token above 10000 exists
  for:
  - what
  - whose
- id: tokowner
  call: '0xa4871fee6118387959d4c935a91095c99081b7e5'
  fn: ownerOf(uint256)(address)
  args:
  - '10161'
  is: '0x91104BE7ec15Fd8945937828Cb60452789801086'
  says: token 10161 has a holder who could redeem it
  for:
  - what
  - whose
- id: rcall
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 5b6000806116b18585856123d056
  says: redemption (at 0x16a3, after the deadline check) calls the signature check at 0x23d0
  for:
  - what
- id: rsig
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 6000611ce582886126dd56
  says: the signature check at 0x23d0 recovers the signer and returns to 0x1ce5, where it is compared with slot
    0x130
  for:
  - evidence-1
  - what
- id: rpath
  bytecode: '0x1120fef8d30bc4023efd178760fa8b779b4fac18'
  has: 5b5061271085116116f757604051628afa9760e71b815260040160405180910390fd5b3361170186611355565b6001600160a01b031614611728576040516335cc948360e11b815260040160405180910390fd5b6000611734338561246f565b90506117403382611f4a565b61174986611101565b61012f546040516340c10f1960e01b8152336004820152602481018390526001600160a01b03909116906340c10f1990
  says: redemption needs a token id above 10000 owned by the caller, mints a new token, burns the old, and mints
    merch
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a4871fee, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bored Ape Golf Club proxy (unverified logic 0x1120fef8): redemption of tokens above 10000, and staking
    when the owner reopens a pool, accept only an ECDSA signature from the relayer key in slot 0x130 (no ERC-1271);
    the owner, a live account, can replace it with updateRelayerAddress. PQ-17, INFORMATIONAL, a candidate on bytecode
    evidence. The first refuter found the card named staking, which is full, instead of the open redemption path;
    the author rewrote it and a fresh refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show redemption recovers and compares with slot 0x130, reverting otherwise; onlyOwner updateRelayerAddress writes it; owner live; staking full, as stated."
  claims: "d4cc88aba10f5c6a4271109988f588526bf3ea0a50c086d96cb44e5291984f04"
related: []
---

## What happens

Bored Ape Golf Club redeems tokens numbered above 10000 for new ones and merch with a signature from a stored relayer key; staking uses it too but is full. If the relayer's account takes real code, its signatures fail until the owner sets a new key; an EIP-7702 delegation still works.

## Evidence

- [The code](https://etherscan.io/address/0x1120fef8d30bc4023efd178760fa8b779b4fac18#code) recovers the signer with ECDSA and reverts with "BAGC: Invalid relayer signer" unless it is the stored relayer key.
- [updateRelayerAddress](https://etherscan.io/address/0xa4871fee6118387959d4c935a91095c99081b7e5#code) lets the contract's owner, an account in use, replace the relayer key.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x1120fef8. Redemption (selector 0xd1ad3b51, dispatched to 0x06be and on to 0x1654) checks a deadline, then calls 0x23d0, which builds an Ethereum Signed Message hash, recovers it through OpenZeppelin ECDSA (staticcall to precompile 1 with all remaining gas) and jumps to 0x1ce5, which loads slot 0x130 and reverts with 'BAGC: Invalid relayer signer' unless they are equal. It then requires the token id to be above 10000 and the caller to own it, mints a new token to the caller, burns the old one and calls mint on the merch contract in slot 0x12f. Staking (0x214fc63a) uses the same check, but pools 1 to 6 are full and pool 7 is unset; the owner can reopen staking with setPool. Slot 0x130 holds 0x6bdcd07f...9250, an account with no code. updateRelayerAddress (0xa32b2c5a) writes slot 0x130 after the onlyOwner check against slot 0xfb, which holds 0xa7565f66...41e8, an account with no code and 1,238 transactions. The proxy's admin is a ProxyAdmin owned by the same account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a relayer with code: neither 1626ba7e nor its shifted form 0b135d3f is in the implementation's bytecode.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards all remaining gas (GAS opcode before STATICCALL).
- Ruled out: an unset or already-coded key: slot 0x130 holds an account with no code; an unset key would make every signature fail today.
- Ruled out: a dead setter: the owner is an account with no code that has sent 1,238 transactions.
- Ruled out: staking as the open signed path: pools 1 to 6 are full and pool 7 is unset at the block; setPool can reopen it, so it is named as dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
