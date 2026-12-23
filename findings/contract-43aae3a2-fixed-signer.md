---
id: contract-43aae3a2-fixed-signer
format: 2
title: The last NFTs cannot be minted once the gate signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the gate signer's account takes real code; no function rewrites the key and minters cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x43aae3a2384be2469429fd79e30f1975f788dba9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Mint the remaining tokens, or deploy a collection whose gate signer a function can replace, before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: mint-fn
  bytecode: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  has: 63f8ea8f16
  says: the dispatcher has the mint function 0xf8ea8f16
  for:
  - what
- id: signer-read
  bytecode: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  has: 8051602091820120600954601f880183900483028501830190935286845293506001600160a01b0390911691610953
  says: after hashing the permit, the code loads slot 9 and passes it with the signature to the verify routine
  for:
  - what
  - evidence-1
  - justification
- id: signer-slot
  storage: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  slot: "0x9"
  is: "0x000000000000000000000000f70cfd5828b456eea7af23187f57dc6240d7bd7a"
  says: slot 9 holds the gate signer
  for:
  - what
  - evidence-1
- id: signer
  call: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  fn: gateSigner()(address)
  is: "0xF70CfD5828b456EeA7Af23187F57dc6240d7Bd7A"
  says: gateSigner() returns the same address
  for:
  - evidence-2
- id: signer-code
  code: "0xf70cfd5828b456eea7af23187f57dc6240d7bd7a"
  is: empty
  says: the gate signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0xf70cfd5828b456eea7af23187f57dc6240d7bd7a"
  is: 0
  says: the gate signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: supply
  call: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  fn: totalSupply()(uint256)
  is: "2"
  says: two of the tokens are minted
  for:
  - evidence-3
  - what
- id: max
  call: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  fn: MAX_SUPPLY()(uint256)
  is: "5"
  says: the collection has five tokens
  for:
  - evidence-3
  - what
- id: unminted
  call: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  fn: isMinted(uint256)(bool)
  args:
  - "1"
  is: "false"
  says: token 1 is not minted yet
  for:
  - evidence-3
- id: no1271
  bytecode: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no-owner
  selector: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  fn: owner()
  absent: true
  says: no owner function in the runtime code
  for:
  - notes
- id: mint
  tx: "0x9f18978718b4d87847e8d6feb1e45546f7992a8ce06ccb04eebc7e66083b2d21"
  to: "0xdb9b1e94b5b69df7e401ddbede43491141047db3"
  ok: true
  says: a minter, not the gate signer, minted through the delegation manager
  for:
  - what
- id: real-call
  call: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  data: '0xf8ea8f160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000435df82000000000000000000000000000000000000000000000000000000006ab3f78b000000000000000000000000000000000000000000000000000000006ab3f80300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000416b7c837c19922c912d0ecfa6c06c578f71c1a41f8cb0e33085e6455b455d14057e4e6b378ef62eaad8b967dafa03adce603dd14340fc26344dacef01f859fc6b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xabdcb2d0e0390736080f3ceae7d4074fd40bbbc8'
  at: 26041234
  is: '0x'
  says: the real signed call passes in the block before it was sent
  for:
  - what
  - notes
- id: other-signer
  call: "0x43aae3a2384be2469429fd79e30f1975f788dba9"
  data: '0xf8ea8f160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000435df82000000000000000000000000000000000000000000000000000000006ab3f78b000000000000000000000000000000000000000000000000000000006ab3f80300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000416b7c837c19922c912d0ecfa6c06c578f71c1a41f8cb0e33085e6455b455d14057e4e6b378ef62eaad8b967dafa03adce603dd14340fc26344dacef01f859fc6b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xabdcb2d0e0390736080f3ceae7d4074fd40bbbc8'
  at: 26041234
  override:
    '0x43aae3a2384be2469429fd79e30f1975f788dba9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000002222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  says: the same call is refused once the stored signer is another address, so it must recover to that key
  for:
  - what
  - justification
  - evidence-1
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: No store writes slot 9 and there is no owner; the real mint is refused with another stored signer. Three tokens are left to mint, by callers who cannot make the key vouch."
  claims: "ad3f81a0ef5b6504ac3510a31ca265cd97386e1907d1b63ea289120d79b77fc1"
related: []
---

## What happens

This NFT collection mints a token to a caller only with a permit signed by one gate signer key, stored at deployment. No function writes it again. If that key's account takes real code, the three unminted tokens can never be minted: minters send the call and cannot make the key vouch.

## Evidence

- [The mint function](https://etherscan.io/address/0x43aae3a2384be2469429fd79e30f1975f788dba9#code) checks the permit's signer against slot 9, which no function writes; there is no owner and no proxy.
- The [gate signer](https://etherscan.io/address/0xF70CfD5828b456EeA7Af23187F57dc6240d7Bd7A) has no code and has never sent a transaction.
- Two of the [collection](https://etherscan.io/address/0x43aae3a2384be2469429fd79e30f1975f788dba9)'s five tokens are minted at the block.

## Reviewer notes

### Mechanism

The mint function (0xf8ea8f16) takes a token id from 1 to 5, an issue time, a deadline and a signature. It hashes the permit, loads gateSigner from slot 9 and verifies the signature against it, then mints the id to the caller. The runtime's SSTORE sites write the supply, a reentrancy flag and mappings, never slot 9, and there is no owner function or DELEGATECALL, so only the constructor set the key. Minters send the call (here through the delegation manager); they lose the mint when the key does not vouch, and cannot make it vouch: third-party. Nothing is held.

### Checks

- eth_getCode at block 26,680,000: 6,049 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x43aae3a2384be2469429fd79e30f1975f788dba9: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- Slot 9 is loaded on the verify path (the bytecode check); gateSigner() and the slot give the same address.
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (no SSTORE writes slot 9).
- Run on the real mint, one block earlier: it passes, and is refused with another address in slot 9. With 1 wei attached it is refused, so a mint costs no ETH.
- The collection's two mints were sent by its deployer; any caller with a permit can mint.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the code and the state at the block.
- 2026-12-23: confirmed for task #4706 from the code, and the real mint run again with another stored signer. The open question (the price) is answered: minting takes no ETH.
