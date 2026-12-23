---
id: bearerswapv4-d46633c5-signed-shortcut-lost
format: 2
title: Vault issuers whose accounts take real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an issuer moves its account to real code, and a direct call still releases
  the vault.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  name: BearerSwapV4
  code: verified
  code_url: https://etherscan.io/address/0xd46633c54058d28cad5d77c897df042dccdadf4c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell vault issuers that signed withdrawals stop once their account takes real code, and that withdrawDirect
  still works.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  file: src/BearerSwapV4.sol
  line: 488
  has: address signer = digest.recover(signature);
  says: withdraw recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  file: src/BearerSwapV4.sol
  line: 490
  has: if (signer != v.issuer && !operators[v.issuer][signer]) revert InvalidSignature();
  says: the recovered address must be the vault's issuer or one of its operators
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  file: src/BearerSwapV4.sol
  lines:
  - 501
  - 516
  has: if (msg.sender != v.issuer && !operators[v.issuer][msg.sender]) revert Unauthorized();
  says: withdrawDirect lets the issuer or its operator withdraw by calling, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-3
- id: reserved
  call: '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  fn: totalReservedETH()(uint256)
  is: '1000000000000000'
  says: 0.001 ETH is reserved for open vaults
  for:
  - evidence-3
  - whose
- id: fees
  call: '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  fn: accumulatedFees(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000000000000'
  says: 0.000001 ETH of the balance is fees
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd46633c54058d28cad5d77c897df042dccdadf4c'
  is: '1001000000000000'
  says: the contract holds 0.001001 ETH
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d46633c5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to PQ-19 (signed shortcut lost), INFORMATIONAL, as the
    author found. BearerSwapV4 0xd46633c5''s withdraw (line 490) accepts a signature only from the vault''s own
    issuer or an operator that issuer approved, with no ERC-1271, while withdrawDirect (lines 501-516) does the
    same withdrawal by a direct call and reclaim is a second way out; an issuer whose account takes real code loses
    only the signed shortcut. Not PQ-15: the issuer can already empty the vault without migrating. whose users (0.001
    ETH reserved for open vaults, 0.000001 ETH fees). Project left out (only an @author comment). The refuter agreed
    with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers the EIP-712 signer and requires issuer or operator (src/BearerSwapV4.sol:488-490); withdrawDirect (501-516) does the same act by direct call; state reads match"
  claims: "6bb3473e8278d54808d91f68fb27968b0aa22d129a816b40ce4e9ecf52200730"
related: []
---

## What happens

This vault contract releases a signed vault when its issuer, or an operator the issuer named, signs a withdrawal with ECDSA or calls withdrawDirect. An issuer whose account takes real code loses the signed path and keeps the direct one; an EIP-7702 delegation keeps signing.

## Evidence

- [withdraw](https://etherscan.io/address/0xd46633c54058d28cad5d77c897df042dccdadf4c#code) recovers the signature with ECDSA and accepts only the vault's issuer or one of its operators.
- [withdrawDirect](https://etherscan.io/address/0xd46633c54058d28cad5d77c897df042dccdadf4c#code) releases the same vault, with no signature, when the issuer or its operator calls it.
- The [contract](https://etherscan.io/address/0xd46633c54058d28cad5d77c897df042dccdadf4c) is not paused and holds 0.001001 ETH, of which 0.001 ETH is reserved for open vaults.

## Reviewer notes

### Mechanism

withdraw (lines 458-495) builds an EIP-712 digest of the withdrawal, recovers it with OpenZeppelin ECDSA.recover (line 488) and reverts unless the recovered address is the vault's issuer or an operator the issuer approved (line 490). Under EIP-8151 an issuer or operator whose account has real code no longer recovers, so its signed withdrawals revert. withdrawDirect (lines 501-516) does the same withdrawal when msg.sender is the issuer or an approved operator, with no signature, and withdrawBatch and reclaim (after 30 days) are also direct calls. setOperator (line 810) lets an issuer approve any address, which a contract account can call. totalReservedETH is 0.001 ETH at the block and accumulatedFees for ETH is 0.000001 ETH, so the balance is mostly vault deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: withdraw uses ECDSA.recover only, and the contract has no isValidSignature call.
- Ruled out: a stored signer to rotate (the old claim): the recovered address is compared with the vault's own issuer or that issuer's operators, not with a key the team holds; the issuer keeps a direct call, so this is a signed shortcut, not a rotation notice.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards the gas it needs.
- Ruled out: BEARER vaults: reveal checks a hash commitment, not a signature (lines 570-589).
- Ruled out: the path closed: paused() is false at the block, and withdraw is not gated by pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
