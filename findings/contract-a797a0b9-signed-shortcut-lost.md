---
id: contract-a797a0b9-signed-shortcut-lost
format: 2
title: 'Geno Coin: permit and delegateBySig stop for holders with real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed paths; a holder can still call approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa797a0b99b887eba09552334d4d58d7246220c30'
  code: bytecode
  code_url: https://etherscan.io/address/0xa797a0b99b887eba09552334d4d58d7246220c30#code
  proxy_of: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate by direct call before their account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xa797a0b99b887eba09552334d4d58d7246220c30'
  fn: name()(string)
  is: Geno Coin
  says: the token at this address is named Geno Coin
  for:
  - what
- id: supply
  call: '0xa797a0b99b887eba09552334d4d58d7246220c30'
  fn: totalSupply()(uint256)
  is: '4483750000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has the permit function
  for:
  - what
- id: delegatebysig-fn
  selector: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has delegateBySig
  for:
  - what
- id: approve-fn
  selector: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  fn: approve(address,uint256)
  says: the code behind the proxy has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  fn: delegate(address)
  says: the code behind the proxy has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xa797a0b99b887eba09552334d4d58d7246220c30'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  from: '0x0000000000000000000000000000000000000002'
  is: 'true'
  says: a direct approve by the caller succeeds with no signature
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover-shape
  bytecode: '0x141043895e0dbd51b8e89a939a6d0a78bbff22b4'
  has: 5f6001888888886040515f81526020016040526040516133b59493929190615575565b6020604051602081039080840390855afa
  says: a STATICCALL to address 1 (ecrecover) that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0xa797a0b99b887eba09552334d4d58d7246220c30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e460000000000000000000000000f961238e8a2c4bf33dc6a55443773bb0deef3410000000000000000000000000000000000000000000000000000000000000001'
  says: permit recovers an address (0x0f96...f341) from the signature and rejects it as not the holder (0x...01)
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig-signer
  call: '0xa797a0b99b887eba09552334d4d58d7246220c30'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x752d88c0000000000000000000000000b5b9bd9e7aa8de2c7b76aa937147717cd71a01cf0000000000000000000000000000000000000000000000000000000000000000'
  says: delegateBySig recovers an address (0xb5b9...01cf) from the signature and checks that address's nonce
  for:
  - what
- id: not-paused
  call: '0xa797a0b99b887eba09552334d4d58d7246220c30'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a797a0b9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Geno Coin proxy (implementation 0x1410…22b4, unverified, OpenZeppelin 5.0 upgradeable token):
    permit and delegateBySig recover an ECDSA signer only, no ERC-1271; direct approve and delegate stay open; not
    paused. PQ-19, INFORMATIONAL (re-rated from LOW), candidate (bytecode). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/delegateBySig reach ECDSA signer checks (node reverts ERC2612InvalidSigner, InvalidAccountNonce), no 1271 selector; direct approve and delegate succeed at block 26438999"
  claims: "9b251c5b6583c0d49e563f3ef3f6729d2ba899a707152e27319e2f73c6e1e6a6"
related: []
---

## What happens

The Geno Coin token lets a holder approve a spender, or delegate votes, by an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x141043895e0dbd51b8e89a939a6d0a78bbff22b4#code) recovers a signer by ECDSA and rejects it unless it equals the holder; the holder's account is never asked.
- [approve and delegate](https://etherscan.io/address/0x141043895e0dbd51b8e89a939a6d0a78bbff22b4#code) do the same acts by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation slot points to unverified code (23,087 bytes), read from bytecode and by calls through the proxy at block 26,438,999. The selectors match an OpenZeppelin 5.0 upgradeable token (UPGRADE_INTERFACE_VERSION 5.0.0): ERC20 with burn, pause, AccessControl roles, permit, votes and UUPS upgrade. permit with an unexpired deadline recovers an address from the signature and reverts with ERC2612InvalidSigner(recovered, owner) unless they match; delegateBySig recovers the delegator the same way and checks its nonce (InvalidAccountNonce). The ecrecover STATICCALL goes to address 1 with all gas (GAS then STATICCALL); the only other STATICCALL asks a new implementation for proxiableUUID during an upgrade. Neither isValidSignature selector is in the code, so a holder with real code is never asked. approve and delegate act on the caller without a signature. The token is not paused at the block, and approve succeeds by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 is preceded by GAS, so it forwards all gas.
- Ruled out: an unused address: the proxy is initialized (name Geno Coin, supply 4,483,750,000,000 tokens), unlike its implementation, whose own row was removed as not in use.
- Ruled out: a closed path: paused() is false at the block, and permit's probe reaches the signer comparison.
- Ruled out: a missing direct path: approve and delegate selectors are in the code, and approve succeeds by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
