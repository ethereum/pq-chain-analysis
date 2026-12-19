---
id: contract-ef8701ed-signed-shortcut-lost
format: 2
title: Collection token holders lose permit if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xef8701ed2e65eb840941dc1ff6ebb765720be0da"
  name: "CollectionToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x901124cb73e1e996280f9d763c7ec8bb3d764ba6#code
  proxy_of: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb4c5b5235b98114e9dc227b54e088c11680b2385"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct approve once the signer's account takes code.
evidence_level: source
checks:
- id: clone-target
  bytecode: "0xef8701ed2e65eb840941dc1ff6ebb765720be0da"
  has: "73901124cb73e1e996280f9d763c7ec8bb3d764ba65af4"
  says: the proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
- id: impl-slot-empty
  storage: "0xef8701ed2e65eb840941dc1ff6ebb765720be0da"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: the EIP-1967 implementation slot is empty, so the target is fixed in the proxy code
  for:
  - upgradeable
- id: no-1271
  bytecode: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  has: "20c13b0b"
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name-decl
  source: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  file: CollectionToken.sol
  line: 14
  has: "contract CollectionToken is ERC20PermitUpgradeable, Ownable"
  says: the implementation's contract is named CollectionToken
  for:
  - name
- id: permit-fn
  selector: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  file: ERC20PermitUpgradeable.sol
  lines: [53, 56]
  has: "function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s)"
  says: permit is defined here
  for:
  - what
- id: recover
  source: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  file: ERC20PermitUpgradeable.sol
  line: 65
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: permit recovers the signer with ECDSA before approving
  for:
  - evidence-1
  - what
  - justification
- id: match
  source: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: "if (signer != owner)"
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - what
  - justification
- id: approve-body
  source: "0x901124cb73e1e996280f9d763c7ec8bb3d764ba6"
  file: ERC20Upgradeable.sol
  line: 143
  has: "function approve(address spender, uint256 value) public virtual returns (bool)"
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: symbol
  call: "0xef8701ed2e65eb840941dc1ff6ebb765720be0da"
  fn: symbol()(string)
  is: RARI
  says: the token's symbol is RARI
  for:
  - what
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief settles it: the clone runtime embeds target 901124cb, whose verified source recovers permit with ECDSA at line 65 and requires the owner at 66; approve stays direct at 143"
  claims: "9212937ee5b8dace542696bcce8a919998ceeec5cab90b2ec0c959562a82f980"
related: []
---

## What happens

This collection token instance lets a holder approve a spender with a signed permit beside a direct approve. A holder whose account takes real code loses the signed path; the direct one stays.

## Evidence

- [permit](https://etherscan.io/address/0x901124cb73e1e996280f9d763c7ec8bb3d764ba6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x901124cb73e1e996280f9d763c7ec8bb3d764ba6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal proxy of the verified CollectionToken (Sourcify name CollectionToken); its runtime embeds the target as a constant. permit (ERC20PermitUpgradeable.sol 53-70) builds the EIP-2612 digest, recovers the signer with ECDSA.recover (line 65) and reverts unless it equals the owner (line 66), then approves. approve (ERC20Upgradeable.sol 143) sets the caller's own allowance. No isValidSignature selector and no other recovery site in the source; an account with real code is not recovered while an EIP-7702 delegation still is. The owner read by the scaffold is 0xb4c5...2385; nothing owner-callable changes the recovery.

### Checks

- Header facts: the address is a minimal proxy of 0x901124cb73e1e996280f9d763c7ec8bb3d764ba6; one address runs this code family.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and no source file calls the holder's account.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature outside permit and the OZ ECDSA library it calls.
- Read at the block: totalSupply() at this address is 0, so no holder exists yet; the finding is about the code's signed path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the verified source of the implementation and calls at block 26,590,000 (symbol, totalSupply). parithosh:01a25b36-9d47 (Zhipu (GLM)).
