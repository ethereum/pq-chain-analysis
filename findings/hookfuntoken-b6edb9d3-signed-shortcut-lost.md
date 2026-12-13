---
id: hookfuntoken-b6edb9d3-signed-shortcut-lost
format: 2
title: Doge Cake holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  name: HookFunToken
  code: verified
  code_url: https://etherscan.io/address/0xb6edb9d351fdbf065fd85d451836104853a8dcde#code
  copies: 5
  family: 5b8a5b65e07c8c3f76ecf639b0781a96
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: contract-name
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 31
  has: contract HookFunToken {
  says: the verified source names the contract HookFunToken
  for:
  - name
- id: permit-fn
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 107
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: permit is defined here
  for:
  - action
  - what
- id: recover
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 115
  has: address recovered = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 116
  has: if (recovered == address(0) || recovered != owner) revert InvalidSigner();
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 118
  has: allowance[owner][spender] = value;
  says: permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-fn
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 92
  has: function approve(address spender, uint256 amount) external returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 93
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: host-zero
  source: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  file: src/HookFunToken.sol
  line: 144
  has: if (host != address(0)) ITransferHost(host).onTokenTransfer(from, to, amount);
  says: the transfer hook runs only when host is set
  for:
  - notes
- id: no-1271
  bytecode: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-valid
  call: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  data: '0xd505accf0000000000000000000000001dc7bea0a0a4c9f41586f83a0503765594b042b9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bf663e140c8b45b6fdb3897c50335711a1b3c064fc8ac47efc2703447e2a7ccb84093d43f133f6e36f3095f74a58c946bcfc9871f473dd85db31ac3b9655517af'
  is: 0x
  says: a permit signed by a fresh account succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-signer
  call: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  data: '0xd505accf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000001dc7bea0a0a4c9f41586f83a0503765594b042b900000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bf663e140c8b45b6fdb3897c50335711a1b3c064fc8ac47efc2703447e2a7ccb84093d43f133f6e36f3095f74a58c946bcfc9871f473dd85db31ac3b9655517af'
  reverts_with: '0x815e1d64'
  says: the same signature with the owner argument swapped reverts InvalidSigner
  for:
  - evidence-1
  - justification
- id: permit-expired
  call: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  data: '0xd505accf0000000000000000000000001dc7bea0a0a4c9f41586f83a0503765594b042b9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001bf663e140c8b45b6fdb3897c50335711a1b3c064fc8ac47efc2703447e2a7ccb84093d43f133f6e36f3095f74a58c946bcfc9871f473dd85db31ac3b9655517af'
  reverts_with: '0x1a15a3cc'
  says: a permit past its deadline reverts PermitExpired
  for:
  - notes
- id: approve-call
  call: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 12345
  from: '0x1dc7bea0a0a4c9f41586f83a0503765594b042b9'
  is: true
  says: approve returns true for a caller's own approval
  for:
  - action
  - evidence-2
  - justification
- id: name-call
  call: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  fn: name()(string)
  is: Doge Cake
  says: the token's on-chain name is Doge Cake
  for:
  - what
- id: supply
  call: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - notes
- id: pool-balance
  call: '0xb6edb9d351fdbf065fd85d451836104853a8dcde'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: 999999999999999999999987906
  says: the v4 PoolManager holds almost all of the token's supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6edb9d3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: HookFunToken (on-chain name Doge Cake) is a standard EIP-2612 token whose only
    signed path is permit, beside approve, which sets the caller''s own allowance. The permit is live at the block:
    a signature by a fresh code-free account at nonce 0 succeeds, the same signature with the owner argument swapped
    reverts InvalidSigner (0x815e1d64), and a permit past its deadline reverts PermitExpired. Neither ERC-1271 selector
    is in the 2,725-byte runtime, and the source has no isValidSignature, so an account with real code loses permit
    only; a 7702 delegation still recovers, and a direct approve call from an EOA returns true. The recovery forwards
    all gas (GAS before the STATICCALL to 0x01), so no fixed gas amount is involved. The token is in use: totalSupply
    is 1e27, launched at block 26,135,074, and the Uniswap v4 PoolManager holds all but 12,094 base units; host()
    is zero so the transfer hook never runs. The code verifies on Blockscout (src/HookFunToken.sol) and the refuter
    compiled that source to the deployed runtime, so the card is confirmed on source evidence. The refuter agreed
    with no objection. This address stands for 5 with the same code; the card is this address alone.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit (src/HookFunToken.sol line 107) recovers with ecrecover (115) and requires the recovered address to equal the named owner (116), neither ERC-1271 selector is in the 2,725-byte runtime, approve (92) writes the caller's own allowance (93), a fresh account's permit succeeds at the block while a swapped owner reverts InvalidSigner, and the token is in use with 1e27 supply."
  claims: "1edfc0e107c6eebc107a1a4745c4f70dc2949be44f6de3a7ef89333165060f8a"
related: []
---

## What happens

The Doge Cake token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb6edb9d351fdbf065fd85d451836104853a8dcde#code) recovers the signer with ECDSA and requires it to equal the holder; the code holds no ERC-1271 check.
- [approve](https://etherscan.io/address/0xb6edb9d351fdbf065fd85d451836104853a8dcde#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (src/HookFunToken.sol, line 107) checks the deadline (line 110), builds the struct hash from nonces[owner]++ (line 112) and the EIP-712 digest (line 113), recovers with ecrecover (line 115), and reverts InvalidSigner unless the recovered address is non-zero and equals owner (line 116); it then stores allowance[owner][spender] = value (line 118) and emits Approval (line 119). approve (line 92) stores allowance[msg.sender][spender] = amount (line 93) and returns true. DOMAIN_SEPARATOR (line 122) returns the cached separator for chain 1. Neither ERC-1271 selector is present. host() is zero, so the transfer hook on line 144 is not called.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the source has no isValidSignature, and neither selector is in the runtime code.
- Ruled out: another signed function: ecrecover appears only at line 115; the runtime code makes one STATICCALL to 0x01.
- Ruled out: a fixed gas amount on the recovery: the ecrecover call forwards all gas, so the 3,000-gas limit does not apply.
- Ruled out: an unused address: totalSupply() is 1e27, the token was launched at block 26,135,074, and the Uniswap v4 PoolManager holds all but 12,094 base units of the supply.
- Ruled out: a gated direct path: approve has no owner or allowlist check (line 93).
- Ruled out: the host hook: host() is zero, so the transfer hook on line 144 is not called.
- Ruled out: the other four addresses with this code: the row stands for five; this card's state and checks are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
