---
id: wweth-0c93a0fc-signed-shortcut-lost
format: 2
title: WWETH holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: An account with real code loses the signed permit; calling approve itself still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  name: WWETH
  code: bytecode
  code_url: https://etherscan.io/address/0x0c93a0fcee300f86a7913c85620db6543d1f1c9c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Tell holders whose accounts take real code to approve spenders by calling approve before they migrate.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has an EIP-2612 permit entry point
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 1 with all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: signer-cmp
  bytecode: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  has: 896001600160a01b0316816001600160a01b031614610ecf576040516325c0072360e11b81
  says: the recovered address is compared with the permit's owner, else ERC2612InvalidSigner reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check is in the runtime code
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b137aef5442d4a4b88220617ba6b0883923ac065604bc9510a849b701f65c82ed27a8f2116947bda9eed3ab597a05b68067b3293f3230a94c032126f858a52f42'
  is: 0x
  says: a permit signed by a fresh key for its current nonce 0 is accepted at the block
  for:
  - evidence-2
  - what
- id: bad-sig
  call: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b137aef5442d4a4b88220617ba6b0883923ac065604bc9510a849b701f65c82ed27a8f2116947bda9eed3ab597a05b68067b3293f3230a94c032126f858a52f1c'
  reverts_with: '0x4b800e460000000000000000000000004f5087eb9c0f192d1dc0cbf0e687198ff97cb0630000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: the same permit with a changed v recovers another address and reverts with ERC2612InvalidSigner
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  data: '0x095ea7b3000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve sent by an account that has code returns true
  for:
  - action
  - evidence-3
  - justification
  - what
- id: has-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  bytes: 3124
  says: the sender of that approve is a contract with code
  for:
  - action
  - evidence-3
- id: name
  call: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  fn: name()(string)
  is: WWETH
  says: the contract's name() answers WWETH
  for:
  - name
- id: supply
  call: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  fn: totalSupply()(uint256)
  is: '800499798812919945977008426'
  says: the token's supply at the block
  for:
  - whose
- id: owner
  call: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  fn: owner()(address)
  is: '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
  says: the owner at the block
  for:
  - whose
- id: owner-balance
  call: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
  is: '800494625811294958796743011'
  says: the owner holds almost all of the supply; other holders hold the rest
  for:
  - whose
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  is: '6480653255812'
  says: the contract holds WETH as backing at the block
  for:
  - whose
- id: not-proxy
  storage: '0x0c93a0fcee300f86a7913c85620db6543d1f1c9c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so this address runs this code itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c93a0fc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WWETH, an unverified wrapped-WETH token, has an OpenZeppelin-style permit that checks only an ECDSA
    signature against the holder, with no ERC-1271 path and no switch that turns it off; approve does the same by
    direct call. INFORMATIONAL PQ-19: a holder who moves its account to code loses permit but keeps approve. Evidence
    is bytecode only, so it stays a candidate. The refuter agreed; no corrections.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts a fresh key's permit at the block (path live), bad-sig reverts ERC2612InvalidSigner, no 1271 selector, approve from a code account returns true"
  claims: "bfe9e8d4f0e9e12901de0abbc5719bbcb89d2f18c63e62cd01ee70cb7588eb95"
related: []
---

## What happens

WWETH is a token whose holders can approve a spender with an ECDSA-signed permit or by calling approve. Permit is live: a signature for the holder's current nonce is accepted at the block. An account with real code loses permit and keeps approve; an EIP-7702 delegation still recovers.

## Evidence

- permit recovers an EIP-712 Permit with the ecrecover precompile and requires it to equal the owner, with no ERC-1271: [code](https://etherscan.io/address/0x0c93a0fcee300f86a7913c85620db6543d1f1c9c#code).
- A permit signed for the current nonce is accepted at the block, and the same permit with a changed signature reverts: [the contract](https://etherscan.io/address/0x0c93a0fcee300f86a7913c85620db6543d1f1c9c).
- approve succeeds when sent by an account that has code: [the contract](https://etherscan.io/address/0x0c93a0fcee300f86a7913c85620db6543d1f1c9c).

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (0xd505accf, body near 0x0dac) reverts with ERC2612ExpiredSignature when block.timestamp is past the deadline, hashes the Permit typehash with owner, spender, value, the owner's nonce (mapping at slot 7, read and bumped) and the deadline, wraps it in the EIP-712 digest, and recovers it through the OpenZeppelin ECDSA routine at 0x1a87: an s-value bound check, then STATICCALL to precompile 1 with all gas (GAS before STATICCALL). The recovered address must equal owner, else ERC2612InvalidSigner (0x4b800e46); then the allowance is set through the same internal approve that approve(address,uint256) uses with msg.sender. No call to the owner's code is made on this path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the isValidSignature(bytes32,bytes) selector is absent, and of the three STATICCALLs two read the Chainlink ETH/USD feed and one is the ecrecover precompile.
- Ruled out: A fixed gas amount on the recovery: the precompile call forwards all gas, so the higher recovery cost does not break it; the dossier lists no replay.
- Ruled out: A pause or owner switch on permit: none was found in the disassembly; the guards read are the deadline and the owner's nonce, and a fresh permit is accepted at the block.
- Ruled out: An upgrade path: the EIP-1967 implementation slot is empty and the scaffold reads the code as not upgradeable.
- Ruled out: Another party already acting on a held signature: permit is checked in the same call that uses it, so this is a notice, not a rated re-check.
- Ruled out: The owner key holds almost all of the supply (800,494,625.81 of 800,499,798.81 tokens); the contract holds 6,480,653,255,812 wei of WETH as backing. The card makes no claim that it holds nothing or that permit is an exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
