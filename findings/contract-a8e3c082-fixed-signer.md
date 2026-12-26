---
id: contract-a8e3c082-fixed-signer
format: 2
title: 'USDC deposits here lock once two of the three signer keys take real code'
status: confirmed
severity: CRITICAL
justification: 'Only two signatures out of three fixed keys move a deposit; the depositor cannot make those keys vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa8e3c0829907748b39ac32e1736d84cc6549cf0a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa8e3c0829907748b39ac32e1736d84cc6549cf0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: 'Settle or refund every open deposit, and deploy a vault with new keys, before unpausing or a second key''s account takes real code.'
evidence_level: bytecode
checks:
- id: sample
  tx: '0xf5fd86dcba2bde410aa1a71392a998b1eec6d7fe87f74637565416f12587403b'
  to: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  ok: true
  says: a deposit was settled with two signatures
  for:
  - evidence-1
  - notes
- id: passes
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  data: '0xea9aff6d01f1898ff95cc4795574dab89aa082c635461a241b1dca630420136155640b470000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a8e3c0829907748b39ac32e1736d84cc6549cf0a00000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000e81421f761e60a75078412957cbebb634cbaf4fe00000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006ae4cb060000000000000000000000000000000000000000000000000000000000000001debc46d1362056978fedeb2ef664c1076c260962705b70f0a4bc863073f9a9039bdd7442fedb39aae65f9ec1952d711e86fcc1d356346ceda1cf3f81e56f4b03000000000000000000000000000000000000000000000000000000001f0555be000000000000000000000000000000000000000000000000000000006ae7fb0b00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418fa108bfb97036669d6eb4714e1bab30d4bd11b2450e42ae4c47079b3bd6c06f129ac273a73a50c9eabac390261c9ce2c362b62274d98edb3b07227f18459bcc1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cf091dc01c2bef4183b917b1db00100cf74cfdd862f089d6d853f39d4d2fe1e32be7328fb11943bd7f03e2562e135411a3371e1cea17db7f25f23df4609f4c0d1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26324151
  from: '0x1111111111111111111111111111111111111122'
  is: 0x
  says: one block before it was mined, that settlement passes when any other account sends it
  for:
  - what
  - evidence-1
  - notes
- id: altered
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  data: '0xea9aff6d01f1898ff95cc4795574dab89aa082c635461a241b1dca630420136155640b470000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a8e3c0829907748b39ac32e1736d84cc6549cf0a00000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000e81421f761e60a75078412957cbebb634cbaf4fe00000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006ae4cb060000000000000000000000000000000000000000000000000000000000000001debc46d1362056978fedeb2ef664c1076c260962705b70f0a4bc863073f9a9039bdd7442fedb39aae65f9ec1952d711e86fcc1d356346ceda1cf3f81e56f4b03000000000000000000000000000000000000000000000000000000001f0555be000000000000000000000000000000000000000000000000000000006ae7fb0b00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418fa108bf197036669d6eb4714e1bab30d4bd11b2450e42ae4c47079b3bd6c06f129ac273a73a50c9eabac390261c9ce2c362b62274d98edb3b07227f18459bcc1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cf091dc01c2bef4183b917b1db00100cf74cfdd862f089d6d853f39d4d2fe1e32be7328fb11943bd7f03e2562e135411a3371e1cea17db7f25f23df4609f4c0d1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26324151
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: with one digit of one key's signature changed it is refused
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: key-1
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  fn: verifier(address)(bool)
  args:
  - '0xa687090c909dbc14c49f39d93ae525773c8fda9f'
  is: true
  says: the vault accepts this key
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: key-2
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  fn: verifier(address)(bool)
  args:
  - '0xffc0003cf1c63bff0c895fad49308d850e03303a'
  is: true
  says: the vault accepts this key
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: key-3
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  fn: verifier(address)(bool)
  args:
  - '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  is: true
  says: the vault accepts this key
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: key-1-code
  code: '0xa687090c909dbc14c49f39d93ae525773c8fda9f'
  is: empty
  says: this key account has no code
  for:
  - evidence-2
- id: key-2-code
  code: '0xffc0003cf1c63bff0c895fad49308d850e03303a'
  is: empty
  says: this key account has no code
  for:
  - evidence-2
- id: key-3-code
  code: '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  is: empty
  says: this key account has no code
  for:
  - evidence-2
- id: free
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  data: '0x939f30e200000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  is: 0x
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x4368e4b041db28a66c074726a6c5459c48185a91a5bcfc86211bbf13b1a450f8': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  says: with 1 USDC put in the vault and no deposit open, the owner can take it out
  for:
  - evidence-3
  - notes
- id: reserved
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  data: '0x939f30e200000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  reverts_with: reserved funds
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x4368e4b041db28a66c074726a6c5459c48185a91a5bcfc86211bbf13b1a450f8': '0x00000000000000000000000000000000000000000000000000000000000f4240'
    '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  says: with that 1 USDC recorded as a deposit, the owner cannot
  for:
  - what
  - evidence-3
  - notes
- id: escrow
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  fn: escrowedUSDC()(uint256)
  is: 0
  says: no deposit is open at the block
  for:
  - notes
  - whose
- id: paused
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  fn: paused()(bool)
  is: true
  says: the vault is paused at the block, so its signed paths are dormant
  for:
  - what
  - evidence-3
  - notes
- id: unpause
  call: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  data: '0x3f4ba83a'
  from: '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  is: 0x
  says: the owner can unpause it, so the pause is a reopening condition
  for:
  - what
  - evidence-3
  - notes
- id: pause-tx
  tx: '0xcbaa796f12abc713a434cadfd405c4c5716ac159bf2f5fd6f7f3a6a48528852b'
  to: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  ok: true
  says: the owner paused the vault at block 26,441,052
  for:
  - evidence-3
  - notes
- id: no-set
  selector: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  fn: setVerifier(address,bool)
  absent: true
  says: the code has no function to set a key
  for:
  - justification
  - notes
- id: no-1271
  bytecode: '0xa8e3c0829907748b39ac32e1736d84cc6549cf0a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a178-5a3c-75c3-9849-a7a7991ee829, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The three keys are fixed in a slot-6 mapping with no setter, the sampled settlement passes one block before and fails with one digit changed; the vault is paused at the block and its owner can unpause it, so the path is dormant."
  claims: "16bc032aea52f9ee0b26e4617f414d09cf7f8d4c7e0cb08322129bc862cff6d6"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "9b7cbd082398d449d395203c8fa0c626a1faad3b848785b9f1da7087a5e835fc"
related: []
---

## What happens

This vault takes a user's USDC on one chain and pays on another. It is paused at the block, and its owner can unpause it. Two of three fixed keys must sign to move a deposit. Once two keys' accounts take real code, an open deposit stays locked: the user cannot make them vouch.

## Evidence

- [A call with two signatures](https://etherscan.io/tx/0xf5fd86dcba2bde410aa1a71392a998b1eec6d7fe87f74637565416f12587403b) passes from any account; with one signature changed it is refused.
- The [vault](https://etherscan.io/address/0xa8e3c0829907748b39ac32e1736d84cc6549cf0a#code) accepts three keys: [one](https://etherscan.io/address/0xa687090c909dbc14c49f39d93ae525773c8fda9f), [two](https://etherscan.io/address/0xffc0003cf1c63bff0c895fad49308d850e03303a) and [three](https://etherscan.io/address/0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c), its owner. None has code today.
- The owner's [withdrawal](https://etherscan.io/address/0xa8e3c0829907748b39ac32e1736d84cc6549cf0a#code) reaches only unreserved USDC; it [paused the vault](https://etherscan.io/tx/0xcbaa796f12abc713a434cadfd405c4c5716ac159bf2f5fd6f7f3a6a48528852b) at block 26,441,052 and can unpause it.

## Reviewer notes

### Mechanism

The keys are a mapping (slot 6) that only the constructor writes; its last three arguments are the three keys. A deposit records an amount as escrow. 0xea9aff6d (settle or refund a deposit), the payout functions and the owner's cancellation each want two signatures by distinct accepted keys, and none of them checks the caller except the cancellation. withdrawInventory and withdrawFees are the owner's; the first stops at the balance less the escrow ('reserved funds'), the second at the fees. No deposit can be made without two signatures either, so what locks is a deposit open when the second key moves. Every branch of the functions was walked: none writes the mapping, and none refunds by time. The vault is paused at the block; its owner can unpause it, so the signed paths are dormant, not closed.

### Checks

- eth_getCode at block 26,660,000: 15,263 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c
- Sourcify and Routescan for 0xa8e3c0829907748b39ac32e1736d84cc6549cf0a: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- This is its second version, in use from block 26,304,897; two sister vaults with the same owner and keys have their own entries. The code differs between the three.
- The calls found so far were sent by the first key's account; the deposit in the sampled settlement was the owner's own.
- The vault holds no USDC at the block and has no open deposit.
- paused() at block 26,660,000: true; unpause() from the owner passes, and from any other account it reverts.
- pause() transaction 0xcbaa796f12abc713a434cadfd405c4c5716ac159bf2f5fd6f7f3a6a48528852b at block 26,441,052 by the owner.
- Ruled out: an ERC-1271 path, a setter for the keys, an upgrade, a refund by time.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read from a real call, the bytecode and the state at the block for #4709 (census rows whose sampled call recovered its sender's own key), and filed: the key's holder also sent the sampled call, but the contract takes it from anyone.
- 2026-12-23: confirmed by skylenet:T-01a2a178-5a3c-75c3-9849-a7a7991ee829; read paused() at the block and recorded the pause, so the signed paths are dormant until the owner unpauses.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
