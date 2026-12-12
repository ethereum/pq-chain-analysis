---
id: poker404-43fdb49b-rotate-signer-before-migrating
format: 2
title: Poker404 free mints stop if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  name: Poker404
  code: bytecode
  code_url: https://etherscan.io/address/0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x93512eae62d3a29fb4347b51634b172b31b535d3'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before the signer key's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  fn: name()(string)
  is: Poker404
  says: the contract names itself Poker404
  for:
  - name
- id: cmp
  bytecode: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  has: 600e549091506001600160a01b03166112fe8288611dc0565b6001600160a01b031614
  says: the code loads slot 14, recovers the signer and compares the two addresses
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  slot: '0xe'
  is: '0x00000000000000000000000013953ce94f794b3d07d075b1189d586f85f9202d'
  says: slot 14 holds the signer 0x13953ce94f794b3d07d075b1189d586f85f9202d
  for:
  - action
  - evidence-1
  - what
- id: sig-ok
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  fn: checkSignature(bytes,address,uint256)(bool)
  args:
  - '0xa88ae1f8c1b371b1cfaf25934b74e39ca314ccd394698ec738daf32bc7743e915e8dca4940147e80226d256e9801cd44b94ce31617b6f36546cb9f65d43c23191c'
  - '0x7faeeb83c332c0ae8d75411e7a2487ceef5a6a8f'
  - 1
  is: 'true'
  says: the February 2024 free-mint signature is accepted as the stored signer's
  for:
  - evidence-2
  - what
- id: set-owner
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0x046dc16600000000000000000000000000000000000000000000000000000000000c0ffe'
  from: '0x93512eae62d3a29fb4347b51634b172b31b535d3'
  is: 0x
  says: the owner can call setSignerAddress
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0x046dc16600000000000000000000000000000000000000000000000000000000000c0ffe'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: '0x82b42900'
  says: anyone else calling setSignerAddress is refused
  for:
  - justification
  - what
- id: set-write
  bytecode: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  has: 33146109ef576040516282b42960e81b815260040160405180910390fd5b600e80546001600160a01b0319166001600160a01b039290921691909117
  says: after the owner check, setSignerAddress writes the new address into slot 14
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x93512eae62d3a29fb4347b51634b172b31b535d3'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
- id: no-1271
  bytecode: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - what
- id: live
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0xa4513e9200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041431a8a7505d932bb2b637d9645debcef07798f600bcdadc1b74f8dab7a2a97535327afb0b0199cc8445f79e455bf70e9d2ed0de3ffbd38539f21e18a129c31211b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000c0ffe'
  override:
    '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  is: 0x
  says: with a signer whose key signed the request, a fresh account's free mint succeeds at the block despite the
    pause flag
  for:
  - what
- id: start
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  fn: mintStart()(bool)
  is: 'true'
  says: minting is started
  for:
  - what
- id: count
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  fn: totalMintCount()(uint256)
  is: '32'
  says: 32 mints have been made
  for:
  - what
- id: supply
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  fn: mintSupply()(uint256)
  is: '3000'
  says: the mint cap is 3,000
  for:
  - what
- id: start-owner
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0x0715d7040000000000000000000000000000000000000000000000000000000000000000'
  from: '0x93512eae62d3a29fb4347b51634b172b31b535d3'
  is: 0x
  says: the owner can call setMintStart(false)
  for:
  - what
- id: byowner-owner
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0xb533731d00000000000000000000000000000000000000000000000000000000000c0ffe'
  from: '0x93512eae62d3a29fb4347b51634b172b31b535d3'
  is: 0x
  says: the owner can mint to any address with mintByOwner
  for:
  - what
- id: byowner-other
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0xb533731d00000000000000000000000000000000000000000000000000000000000c0ffe'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: '0x82b42900'
  says: mintByOwner refuses anyone but the owner
  for:
  - what
- id: mint-tx
  tx: '0xfdba40cd60a3335c05f5451dfc68bbe95194f5af0e69bd233b663b46b2a77682'
  to: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  ok: true
  says: a freeMint call at this address succeeded
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  is: '40000000000000000'
  says: the address holds 0.04 ETH
  for:
  - whose
- id: withdraw-owner
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0x25e1606300000000000000000000000093512eae62d3a29fb4347b51634b172b31b535d3'
  from: '0x93512eae62d3a29fb4347b51634b172b31b535d3'
  is: 0x
  says: the owner can withdraw the ETH with withdrawEth
  for:
  - whose
- id: withdraw-other
  call: '0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0'
  data: '0x25e1606300000000000000000000000000000000000000000000000000000000000c0ffe'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: '0x82b42900'
  says: withdrawEth refuses anyone but the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-43fdb49b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; free mint live despite paused(), the
    owner can setSignerAddress.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot-14 signer compare, owner-only setSignerAddress and a live freeMint (override call succeeds, mintStart true, 32/3000) are all backed by checks that passed at the block"
  claims: "7c0147ea266d018fe612a5dd34b6cb5d347065fd8391b7500e98110dc24b9d5a"
related: []
---

## What happens

Poker404's free mint needs an ECDSA signature from one stored signer key, which the owner can replace. If that key's account takes real code, free mints stop; an EIP-7702 delegation still works. Free minting is open (32 of 3,000 minted, one per account); the owner can close it or mint directly.

## Evidence

- The [runtime code](https://etherscan.io/address/0x43fdb49b2adde8ad4eb0006316b4fd3e8c7341d0#code) compares the recovered address with the signer kept in storage slot 14.
- [A free mint](https://etherscan.io/tx/0xfdba40cd60a3335c05f5451dfc68bbe95194f5af0e69bd233b663b46b2a77682) signed by the stored signer succeeded in February 2024.

## Reviewer notes

### Mechanism

Unverified ERC-404-style token, read from the runtime code and a decompilation. freeMint(bytes) (0xa4513e92) requires mintStart, hashes abi.encodePacked(address(this), msg.sender, uint256(1), chainid) with the eth-signed-message prefix, recovers it with OpenZeppelin ECDSA (staticcall to the precompile with all gas: GAS before STATICCALL at 0x24c9) and requires it to equal the address in slot 14 (code at 0x12e6), else 'Signature error'; then it requires the caller not to have free-minted ('Already freemint') and totalMintCount < mintSupply. checkSignature(bytes,address,uint256) is the same check as a view; the real February 2024 signature returns true for the stored signer. setSignerAddress(address) (0x046dc166) is owner-only (0x82b42900 Unauthorized) and writes slot 14 (code at 0x9f0). The owner 0x93512eae62d3a29fb4347b51634b172b31b535d3 has no code and nonce 2; the signer 0x13953ce94f794b3d07d075b1189d586f85f9202d has no code and nonce 0. paused() is true, but it does not gate freeMint: an eth_call of freeMint from a fresh account, with slot 14 overridden to a test key that signed the message, succeeds. withdrawEth(address) sends the whole balance to an address the owner names.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery staticcall forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: An ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code; only the recovered address is compared.
- Ruled out: Path closed: mintStart is true, 32 of 3,000 are minted, and the pause flag does not stop freeMint (the override call succeeds).
- Ruled out: A direct path for the same act: mint(uint256,address) sells mints at mintPrice 0.02 ETH without a signature (an eth_call with that value from a funded account succeeded; a zero-value call reverts 'Incorrect msg value'), and the owner's mintByOwner mints to any address; neither is a free per-account mint.
- Ruled out: Holdings: the address holds 0.04 ETH that the owner can withdraw; Etherscan lists no token transfers to it and its own token balance is 0. No claim about holdings beyond the ETH is made on the card.
- Ruled out: Renounced owner: revokeOwnership exists but the owner is set and live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
