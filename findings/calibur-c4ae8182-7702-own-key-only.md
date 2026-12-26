---
id: calibur-c4ae8182-7702-own-key-only
format: 2
title: Account's funds lock if its Calibur logic becomes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  name: Calibur
  code: verified
  code_url: https://etherscan.io/address/0x458f5a9f47a01bea5d7a32662660559d9ed3312c#code
  copies: 10
  family: '0x1ea3acb58a0fd5a5484c61883951b6f7d2cca0c3fef5f94181ce9653d2968920'
value:
  usd: 123
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: delegation
  target: '0x458f5a9f47a01bea5d7a32662660559d9ed3312c'
  says: the account's code is an EIP-7702 delegation to 0x458f5a9f47a01bea5d7a32662660559d9ed3312c
  for:
  - action
  - evidence-3
  - what
  - whose
- id: keys
  call: '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has no registered key beside its root key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rootkey
  call: '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  fn: getKey(bytes32)((uint8,bytes))
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 2
  - '0x000000000000000000000000c4ae81821a275e085e49de426e62b1b1f729389f'
  says: the root key (key hash 0) is a secp256k1 key whose address is the account itself
  for:
  - evidence-1
  - what
  - whose
- id: erc1271
  source: '0x458f5a9f47a01bea5d7a32662660559d9ed3312c'
  file: src/Calibur.sol
  lines:
  - 146
  - 149
  has: else if (wrappedSignature.isRawSignature()) { if (KeyLib.toRootKey().verify(digest, wrappedSignature)) {
  says: a raw 64 or 65-byte signature is verified against the root key
  for:
  - evidence-1
  - justification
  - what
- id: rootlib
  source: '0x458f5a9f47a01bea5d7a32662660559d9ed3312c'
  file: src/libraries/KeyLib.sol
  lines:
  - 47
  - 48
  has: 'return Key({keyType: KeyType.Secp256k1, publicKey: abi.encode(address(this))});'
  says: the root key is a secp256k1 key whose address is the address the code runs at
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x458f5a9f47a01bea5d7a32662660559d9ed3312c'
  file: src/libraries/KeyLib.sol
  line: 62
  has: isValid = ECDSA.tryRecover(_hash, signature) == abi.decode(key.publicKey, (address));
  says: a secp256k1 key is valid only when ECDSA recovery returns the key's address
  for:
  - evidence-1
  - justification
  - what
- id: ownsig
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0x1626ba7e'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100458f5a9f47a01bea5d7a32662660559d9ed3312c'
  says: given this delegation, a test account accepts its own key's signature over a digest
  for:
  - evidence-2
  - what
- id: othersig
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c'
  is: '0xffffffff'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100458f5a9f47a01bea5d7a32662660559d9ed3312c'
  says: the same test account refuses another key's signature over the same digest
  for:
  - evidence-2
  - what
- id: direct
  call: '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  fn: execute(((address,uint256,bytes)[],bool))
  args:
  - - []
    - false
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: a caller other than the account cannot run a batch through its logic
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: '14934215209973668'
  says: the account holds 0.014934 ETH at the block
  for:
  - evidence-3
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: '3499729'
  says: the account holds USDT at the block
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: '6753609'
  says: the account holds USDC at the block
  for:
  - evidence-3
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: '23531829946224051'
  says: the account holds WETH at the block
  for:
  - evidence-3
  - whose
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: '4315'
  says: the account holds WBTC at the block
  for:
  - evidence-3
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: '40965577967756155331'
  says: the account holds DAI at the block
  for:
  - evidence-3
  - whose
- id: nonce
  nonce: '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  is: 150
  says: the account has sent 150 transactions
  for:
  - notes
- id: nalw
  call: '0xc4ae81821a275e085e49de426e62b1b1f729389f'
  fn: nativeAllowance(address)(uint256)
  args:
  - '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  is: '0'
  says: the account gives ERC20ETH no native allowance at the block
  for:
  - notes
- id: name
  source: '0x458f5a9f47a01bea5d7a32662660559d9ed3312c'
  file: src/Calibur.sol
  line: 39
  has: contract Calibur is
  says: the verified logic names the contract Calibur
  for:
  - name
  - what
- id: novouch
  bytecode: '0x458f5a9f47a01bea5d7a32662660559d9ed3312c'
  has: 0a49df071b52ad385cf3b868cfb9a22dcb15cf05316eb181a1c94a3b7ef68e19
  absent: true
  says: the EIP-8151 vouch prefix constant is absent from the delegate's runtime code
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its code vouches in that transaction; an
    EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: allgas
  source: '0x458f5a9f47a01bea5d7a32662660559d9ed3312c'
  file: lib/solady/src/utils/ECDSA.sol
  line: 191
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: the ECDSA recovery forwards all remaining gas to the 0x01 precompile
  for:
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4ae8182, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account 0xc4ae8182 delegates to verified Calibur; keyCount is 0 and the root key is address(this);
    as real code its key recovers nothing and it cannot send, locking 0.0149 ETH and priced tokens. PQ-20 INFORMATIONAL
    funds-locked; Calibur never writes the vouch. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the account's Calibur delegation accepts only its own root key with no registered keys or vouch; as real code its funds lock, PQ-20 fits."
  claims: "c8712bf05eb5df14518f976c1804ad36d99161b0884d0f16341add275e5072e0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 10) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "398a6b1a73106e662615dab85b7ab9dacd51811ec8ef3ebad1f5e94a6e35e036"
related: []
---

## What happens

This account runs Calibur logic through an EIP-7702 delegation, which keeps working. It has no registered key, so its signatures count only when they recover to the account itself. If it takes this logic as real code, its key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [verified source](https://etherscan.io/address/0x458f5a9f47a01bea5d7a32662660559d9ed3312c#code) checks a 64 or 65-byte signature against the root key, the account's own address.
- Placed at a test account, the [delegate](https://etherscan.io/address/0x458f5a9f47a01bea5d7a32662660559d9ed3312c#code) accepts a signature from that account's key and refuses one from another key.
- This [account](https://etherscan.io/address/0xc4ae81821a275e085e49de426e62b1b1f729389f) delegates to that logic, has no registered key, and holds 0.0149 ETH and priced tokens.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation indicator 0xef0100 to 0x458f5a9f47a01bea5d7a32662660559d9ed3312c, verified Calibur. Calibur's root key (key hash 0) is a secp256k1 key whose address is address(this), the account itself: KeyLib.toRootKey builds it and KeyLib.verify compares ECDSA.tryRecover of the digest with that address. isValidSignature with a raw 64 or 65-byte signature verifies it against the root key; a wrapped signature resolves key hash 0 to the same root key, and any other key hash reverts because keyCount() is 0. validateUserOp and execute(SignedBatchedCall) verify against getKey(keyHash), so only the root key works. execute(BatchedCall) accepts msg.sender only when it is address(this) or a registered unexpired key, and keyCount() is 0. Under EIP-8151 an EIP-7702 delegation still recovers, but with Calibur as real code the account's own key recovers nothing (Calibur never writes the vouch slot) and EIP-3607 stops it sending transactions; no other key is registered, so the funds it holds lock.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored key or a second signature path: Calibur supports registered keys, but keyCount() is 0 at the block and getKey(0) returns the account's own address as a secp256k1 key; the root key has no expiry or hook.
- Ruled out: a direct path: execute(BatchedCall) reverts Unauthorized (0x82b42900) for a plain caller and runs only for the account itself or a registered key; the account itself needs its own key to send it.
- Ruled out: ERC-7914: transferFromNative pays a spender the account approved (approveNative is onlyThis), not the holder; nativeAllowance(ERC20ETH) is 0 at the block.
- Ruled out: a signer with code asked through ERC-1271: the account's ERC-1271 replies are the own-key check itself; with keyCount 0 a wrapped signature resolves only key hash 0, the root key.
- Ruled out: breaks-by-itself: the account is an EIP-7702 delegation, which EIP-8151 exempts, and the ECDSA recovery forwards all gas, so nothing fails at activation; no replay under EIP-8151 alone is in the dossier. The amended vouch does not help: the delegate's runtime code has no vouch prefix and its verified source never writes a vouch slot.
- Ruled out: unused implementation: this address is a live account (nonce 150, holds ETH and priced tokens), not the delegate contract; the delegate 0x458f5a9f47a01bea5d7a32662660559d9ed3312c is its logic and is not this row's subject.
- Ruled out: the logic's own address: other accounts delegating to Calibur are their own rows; this card's state (keyCount 0, holdings) is this account's at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 10, every account on the delegate at block 26,438,999 (#3670).
