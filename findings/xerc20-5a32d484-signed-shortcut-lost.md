---
id: xerc20-5a32d484-signed-shortcut-lost
format: 2
title: InankrETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a32d48411387577c26a15775cf939494da8064a'
  name: XERC20
  code: verified
  code_url: https://etherscan.io/address/0x5a32d48411387577c26a15775cf939494da8064a#code
  copies: 4
  family: dac40b1458d84c95eb49fb6c6326ed3c
  upgradeable: 'no'
  admin: '0xa83b095cd14a89717e52718c7244885255e83223'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x5a32d48411387577c26a15775cf939494da8064a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x5a32d48411387577c26a15775cf939494da8064a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x5a32d48411387577c26a15775cf939494da8064a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  selector: '0x5a32d48411387577c26a15775cf939494da8064a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x5a32d48411387577c26a15775cf939494da8064a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x5a32d48411387577c26a15775cf939494da8064a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: lockbox-link
  call: '0x2f55bdc4be66e3665ce646b34c968aedeb8bac92'
  fn: XERC20()(address)
  is: '0x5A32d48411387577c26a15775cf939494dA8064A'
  says: the token's lockbox points back at this token, so deposits there mint it
  for:
  - what
- id: lockbox-mint
  source: '0x5a32d48411387577c26a15775cf939494da8064a'
  file: contracts/XERC20/XERC20Lockbox.sol
  lines:
  - 115
  - 120
  has: XERC20.mint(_to, _amount);
  says: the lockbox mints tokens to the depositor, so the tokens belong to users
  for:
  - whose
- id: lockbox-empty
  call: '0xfa2629b9cf3998d52726994e0fcdb750224d8b9d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f55bDC4be66e3665Ce646B34c968AEDEB8baC92'
  is: '0'
  says: the lockbox holds no ankrETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a32d484, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: InankrETH (XERC20) permit is ECDSA-only, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "90cf8e73e5c3e352b75df7f4f9701bd9e41624c769dac9be41a13fad148349af"
related: []
---

## What happens

The InankrETH token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. The path is open but unused: no tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x5a32d48411387577c26a15775cf939494da8064a#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x5a32d48411387577c26a15775cf939494da8064a#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x5a32d48411387577c26a15775cf939494da8064a#readContract) has a total supply of zero at the block.

## Reviewer notes

### Mechanism

XERC20 inherits OpenZeppelin ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol, lines 49-68) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (ecrecover with all remaining gas, ECDSA.sol line 139), reverts unless it equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature. Tokens are minted by the lockbox 0x2f55...ac92, whose XERC20() is this token and whose ERC20() is ankrETH, to whoever deposits (XERC20Lockbox.sol lines 115-120), and by bridges within limits the owner sets. At block 26,438,999 totalSupply is 0 and the lockbox holds no ankrETH; the owner, 0xa83b...3223, is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 49-68) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called through ECDSA.recover with all remaining gas, no fixed gas amount.
- Ruled out: a second signed path in this code: the verified bundle also holds InceptionBridge, whose notary check recovers a signature, but that is other code; the runtime at this address is XERC20, whose only recovery is permit.
- Ruled out: implementation code unused on its own: not a proxy; owner, lockbox and factory are set at this address, and the lockbox points back at it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
