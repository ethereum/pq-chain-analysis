---
id: contract-9095544d-signed-shortcut-lost
format: 2
title: RAVC holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b'
  label: Ravault Coin
  code: bytecode
  code_url: https://etherscan.io/address/0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b#code
  proxy_of: '0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x05c82b8654b55bbe5add6f9c531d38164a4fb8e6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - what
- id: approve-fn
  selector: '0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c'
  has: f645eedf
  says: the code holds OpenZeppelin's ECDSAInvalidSignature error, raised when ecrecover returns no address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c'
  has: 4b800e46
  says: the code holds ERC2612InvalidSigner, raised when the recovered address is not the holder
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b'
  fn: symbol()(string)
  is: RAVC
  says: the token's symbol is RAVC
  for:
  - what
- id: name
  call: '0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b'
  fn: name()(string)
  is: Ravault Coin
  says: the token's name is Ravault Coin
  for:
  - what
- id: supply
  call: '0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b'
  fn: totalSupply()(uint256)
  is: 3000000000000000000300000000
  says: the token has a supply at this address
  for:
  - what
- id: paused
  call: '0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: init
  storage: '0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy was initialized (version 1)
  for:
  - notes
- id: no-logs
  logs: '0x9095544dea352fa0bcd0bb9c4f2fb7ffc9f90f8b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer in the last 2,000 blocks before the pin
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
- who: r-9095544d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Ravault Coin proxy runs an ECDSA-only permit, direct approve open;
    the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d7f92135e6e6b3f9d098e22437cc86098957664f7ddddf15b96a9cf1abab3379"
related: []
---

## What happens

The Ravault Coin (RAVC) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit is open at the block: the token is not paused. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- The [token's code](https://etherscan.io/address/0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c#code) has permit, recovers its signer with ecrecover and holds no ERC-1271 call to the holder's account.
- The same [code](https://etherscan.io/address/0x4842caca52f2d35c6d8330501fdf3d74c4a59e2c#code) has a direct approve, which takes no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation 0x4842caca (unverified, 17,699 bytes, code hash 0x52ca4c5c… matching the dossier) is an OpenZeppelin 5 upgradeable ERC-20 with permit, pause, burn, mint, Ownable and UUPS. Its runtime holds the selectors of permit, nonces, DOMAIN_SEPARATOR, eip712Domain and approve, the OpenZeppelin ECDSA errors (ECDSAInvalidSignature, ECDSAInvalidSignatureLength, ECDSAInvalidSignatureS) and ERC2612InvalidSigner and ERC2612ExpiredSignature, the shape of ERC20Permit: the digest is recovered with a staticcall to the ecrecover precompile that forwards all gas, and the call reverts unless the result is the holder. Neither isValidSignature selector is present, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits revert; a 7702-delegated account still recovers. eip712Domain at the proxy names Ravault Coin, version 1, chain 1, the proxy itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: an unused implementation: the row's address is the proxy, it answers name Ravault Coin, a supply of 3,000,000,000.0000000003 RAVC and Initializable version 1, while the implementation's own initializer slot is disabled (max uint64).
- Ruled out: a gas fault: the recovery staticcall forwards all gas (GAS opcode), not a fixed amount.
- Ruled out: a dormant path: the token emitted no event in blocks 26,197,000 to 26,438,999 (logs read in 2,000-block windows), so permit is open but its last use is not known.
- Ruled out: the owner 0x05c8…e6 is an account with an EIP-7702 delegation and holds 202,480,098 RAVC of the supply; it can upgrade the code (UUPS), which does not change this notice.

### Questions

- The implementation's source is not verified: does its permit run as OpenZeppelin's ERC20PermitUpgradeable (ECDSA recover, signer must equal owner), as its error selectors suggest?
- Who holds the RAVC supply besides the owner (users or the team), and when was permit last used? No event is in the last 242,000 blocks before the pin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
