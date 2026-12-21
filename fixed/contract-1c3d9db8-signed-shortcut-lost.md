---
id: contract-1c3d9db8-signed-shortcut-lost
format: 2
title: JPEG token holders lose signed permits once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcuts break, for a holder whose account takes real code; approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  code: bytecode
  code_url: https://etherscan.io/address/0x1c3d9db84e0eee4744893a7faee6187f31e39539#code
  copies: 2
  family: 2b7f246e7e3cf95194ccf23c224f1bcb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve and delegate directly instead of signing permit or delegateBySig once their
  accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  fn: name()(string)
  is: JPEG'd Governance Token
  says: the token names itself JPEG'd Governance Token
  for:
  - what
- id: supply
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  fn: totalSupply()(uint256)
  is: '69420000000000000000000000000'
  says: 69,420,000,000 tokens are outstanding
  for:
  - notes
- id: permit-sel
  selector: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: dbs-sel
  selector: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-2
  - what
- id: invalid-sig
  bytecode: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code carries permit''s revert text ''ERC20Permit: invalid signature'''
  for:
  - evidence-1
- id: votes-nonce
  bytecode: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  has: 4552433230566f7465733a20696e76616c6964206e6f6e6365
  says: 'the code carries delegateBySig''s revert text ''ERC20Votes: invalid nonce'''
  for:
  - evidence-2
- id: ecrecover
  bytecode: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  has: 80840390855afa158015611a
  says: the ecrecover staticcall is made with all remaining gas (GAS STATICCALL)
  for:
  - notes
- id: permit-ok
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b1e6ed81e8753e3fd930d245089d228d851ddc937f01068b408bfc7e3144a4e2c135e75214f7e3e1a72bcfbc44a0d11a8905858eb10cfb5965dcfad07992c3cb4'
  is: 0x
  says: a permit that a test key signed for its own address succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature does not recover the named owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: dbs-ok
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  data: '0xc3cda52000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b556ea0b9fe6acfa4e655db8e2309d9b50cceeace2177af6256be49578e8500914f7b2b0bd9d676f24ef2818088e7ccbae10c46c8066f11f66e380d6f5f28eea0'
  is: 0x
  says: a delegateBySig that a test key signed succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dbs-nonce
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 99999999999
  - 27
  - '0x556ea0b9fe6acfa4e655db8e2309d9b50cceeace2177af6256be49578e850091'
  - '0x4f7b2b0bd9d676f24ef2818088e7ccbae10c46c8066f11f66e380d6f5f28eea0'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: the same signature with a nonce other than the recovered signer's reverts, so the recovered address is the
    one that delegates
  for:
  - evidence-2
  - what
- id: approve
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: delegate
  call: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a holder can delegate by a direct call
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1c3d9db84e0eee4744893a7faee6187f31e39539'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c3d9db8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. The JPEG governance token 0x1c3d9db8 accepts
    permit and delegateBySig only on an ECDSA signature of the holder, with no ERC-1271 path, while approve and
    delegate work directly: a holder whose account takes real code loses the two signed shortcuts, PQ-19, INFORMATIONAL.
    Both signed paths are live at the block. Who holds the supply stays an open question. The refuter agreed with
    no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: a test-key permit and delegateBySig succeed, the permit reverts 'invalid signature' for another owner, no 1626ba7e/20c13b0b; approve and delegate work directly"
  claims: "918e50c598ac5ff364c8bb9c01aa528a6bb14a3a368dbc1bcb7d60d3ced3d75e"
related: []
---

## What happens

This token lets a holder approve by a signed permit and delegate votes by a signed delegateBySig; both recover the signer with ECDSA and run at the block. A holder whose account takes real code loses both; an EIP-7702 delegation keeps them, and direct approve and delegate calls still work.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1c3d9db84e0eee4744893a7faee6187f31e39539#code) has permit, which reverts with "ERC20Permit: invalid signature" unless the recovered address is the owner, and no ERC-1271 check.
- The same [code](https://etherscan.io/address/0x1c3d9db84e0eee4744893a7faee6187f31e39539#code) has delegateBySig, which delegates the votes of whatever address the signature recovers, once its nonce matches.

## Reviewer notes

### Mechanism

The code is unverified; its revert strings and selectors match OpenZeppelin ERC20Permit and ERC20Votes with AccessControl and mint. permit (0xd505accf) builds the EIP-712 digest with nonces(owner), recovers the signer through the ECDSA library (the precompile staticcall forwards all remaining gas: GAS STATICCALL), and reverts 'ERC20Permit: invalid signature' unless it equals owner. delegateBySig (0xc3cda520) recovers the signer, requires the nonce to equal the signer's next nonce ('ERC20Votes: invalid nonce') and delegates the signer's votes. At the block a permit and a delegateBySig signed by a test key succeed (empty return), a permit with a wrong signature reverts, and direct approve and delegate succeed. No pause guard is in the code; the supply is 69,420,000,000 tokens and the address holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: a closed or paused path: no Pausable text is in the code, and valid permit and delegateBySig calls succeed at the block.
- Ruled out: the well-known JPEG'd token 0xe80c0cd204d654cebe8dd64a4857cab6be8345a3: it runs other code and is another address; this card is about this address only, and no check shows which team deployed it.
- Ruled out: the other address in this code family is not judged here.

### Questions

- Who holds this token's supply, and does anyone still use it? The dossier shows no calls in the 90 days to the block, while the old row claimed 125; reading holders needs logs, so whose money it is stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
