---
id: contract-c5e84357-fixed-signer
format: 2
title: Party depositors lose their NFT purchase if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed signer's account takes real code, the caller loses the buy; they cannot make it vouch or replace
  it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xc5e84357b0158b33277ccca4a238d9dd4e89075e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc5e84357b0158b33277ccca4a238d9dd4e89075e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 152
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code (an EIP-7702 delegation still works) until the party buys its NFT; depositors
  can withdraw now.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  slot: '0x0'
  is: '0x00000000000000000000000036ff0c3c161de6f664b4fca9149942e733f50ec7'
  says: slot 0 of the proxy holds implementation 0x36ff0c3c
  for:
  - evidence-1
  - proxy_of
  - what
- id: proxy-code
  code: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  is: contract
  says: the proxy is 172 bytes of contract code
  for:
  - evidence-1
- id: delegatecall
  bytecode: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  has: 5af43d6000803e
  says: the proxy delegates calls to the implementation
  for:
  - what
- id: no-sstore
  bytecode: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  has: '55'
  absent: true
  says: the proxy bytecode has no SSTORE opcode
  for:
  - upgradeable
  - notes
- id: no-upgrade
  selector: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  fn: upgradeTo(address)
  absent: true
  says: the proxy has no upgradeTo function
  for:
  - upgradeable
  - notes
- id: no-upgrade2
  selector: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the proxy has no upgradeToAndCall function
  for:
  - upgradeable
  - notes
- id: no-1271
  selector: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - what
- id: signer-constant
  bytecode: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  has: ccab4577f1c989228735a34eefc8c9f2df5c354c
  says: the implementation bytecode embeds the fixed signer 0xccab4577; no direct call replaces it
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: ecrecover
  bytecode: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls the ecrecover precompile and checks its answer
  for:
  - justification
  - what
- id: signer-getter
  call: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  data: '0x3e47158c'
  is: '0x000000000000000000000000ccab4577f1c989228735a34eefc8c9f2df5c354c'
  says: the 0x3e47158c getter returns the constant signer 0xccab4577
  for:
  - action
  - what
- id: admin-setter
  call: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  data: '0x56de96db0000000000000000000000000000000000000000000000000000000000000004'
  from: '0xccab4577f1c989228735a34eefc8c9f2df5c354c'
  is: '0x'
  says: the constant signer can call the admin setter 0x56de96db
  for:
  - notes
- id: buy-check
  call: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  data: '0x49fb1f1a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Unauthorized! Signatures don't match.
  says: 0x49fb1f1a rejects a signature that does not recover to the fixed signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nft
  call: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  data: '0xac513fb8'
  is: '0x0000000000000000000000000a57e26e480355510028b5310fd251df96e2274b00000000000000000000000000000000000000000000000000000000000000bb'
  says: the NFT contract the party targets
  for:
  - what
- id: state
  call: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  data: '0x1865c57d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the party state is 0 at the block
  for:
  - evidence-2
  - what
  - whose
- id: supply
  call: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  data: '0x18160ddd'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 1,000 party tokens are issued
  for:
  - evidence-2
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  is: 100000000000000000
  says: the contract holds 0.1 ETH
  for:
  - evidence-2
  - what
  - whose
- id: deposit-string
  bytecode: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  has: 6465706f7369742072656a6563746564
  says: the implementation has the deposit function's 'deposit rejected' message
  for:
  - whose
- id: redeem
  call: '0xc5e84357b0158b33277ccca4a238d9dd4e89075e'
  data: '0x42966c680000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xc5e84357b0158b33277ccca4a238d9dd4e89075e':
      stateDiff:
        '0x797464dbf411727de94027e1fdf88bb523a37123d715877a38fefe312b70e15a': '0x0000000000000000000000000000000000000000000000000000000000000064'
  is: '0x'
  says: with 100 tokens set for a test holder, the unsigned burn call 0x42966c68 pays their ETH share
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy with no way to change its slot-0 target; the buy call has only the constant key's signatures as a guard and is open in state 0; the caller loses the buy; holders burn tokens for their ETH"
  claims: "ec0d24ccaa37177dd8125f500f65d80aa2957c922b45d189b269f25fccd61e5d"
related:
- contract-a15e8344-fixed-signer
---

## What happens

This proxy runs a party buying an NFT. Buy call 0x49fb1f1a needs a caller's ECDSA signature from fixed key 0xccab4577, never asking its account. If the key takes real code, the caller loses the buy; the key does not, and no direct call replaces it. Depositors can still burn tokens for their share.

## Evidence

- [The proxy](https://etherscan.io/address/0xc5e84357b0158b33277ccca4a238d9dd4e89075e#code) delegates to 0x36ff0c3c, whose bytecode embeds signer 0xccab4577 and whose 0x49fb1f1a call rejects other signatures.
- [The contract](https://etherscan.io/address/0xc5e84357b0158b33277ccca4a238d9dd4e89075e#code) holds 0.1 ETH with 1,000 tokens issued and state 0; 0x42966c68 lets a holder burn tokens for their ETH share.

## Reviewer notes

### Mechanism

Same 172-byte proxy as the card contract-a15e8344-fixed-signer: it reads its implementation from slot 0 (0x36ff0c3c) and DELEGATECALLs every call; no upgrade selector and no SSTORE. The implementation's 0x49fb1f1a recovers two signatures with ecrecover and compares them with the constant 0xccab4577, reverting otherwise; passing CALLs a target with the party's ETH. The unsigned 0x42966c68 burns a holder's tokens for their ETH share (a call with a test holder's balance set succeeds). At the block state is 0, 1000 tokens, 100000000000000000 wei. The caller sends the key's signature and loses the buy; the key cannot be made to vouch or replaced: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 172 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- upgradeable: no. The proxy reads its implementation from slot 0 and has no SSTORE and no upgrade function.
- Read in the implementation's bytecode (0x0c7c to 0x0ebd): the buy call tests two signatures of the fixed key, calls the target and then writes the state. It reads no state, deadline or cap first, so the path is open while the party is in state 0.
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xc5e84357b0158b33277ccca4a238d9dd4e89075e: not verified
- value at block 26,690,000: 0.10 ETH + 0 priced tokens = $152

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of contract-a15e8344-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): upgradeable filled, the buy call's guards read.
