---
id: contract-51ef2fab-signed-shortcut-lost
format: 2
title: Token holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x51ef2fabd68c08b3eb2fe4200bb5b16d6425d813"
  name: nonnontoken
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2#code
  proxy_of: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  copies: 1
  family: "0xeda6626721155f11edfab1184d54b39b9a04e74fa2a0383cd4bd44155d068203"
  upgradeable: "yes"
  admin: "0xac03c870410343c0ba200b9b66a1a428dcf88760"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: source
checks:
- id: impl-slot
  storage: "0x51ef2fabd68c08b3eb2fe4200bb5b16d6425d813"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  says: the proxy runs the implementation whose source is cited
  for:
  - proxy_of
  - what
- id: name-decl
  source: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  file: NONNONToken.sol
  line: 18
  has: "contract NONNONToken is"
  says: the implementation's contract is named NONNONToken
  for:
  - name
- id: no-1271
  bytecode: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  has: "20c13b0b"
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  file: ERC20PermitUpgradeable.sol
  line: 49
  has: "function permit("
  says: permit is defined here
  for:
  - what
- id: recover
  source: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: permit recovers the holder with ECDSA and requires it to equal the owner before approving
  for:
  - evidence-1
  - what
  - justification
- id: match
  source: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  file: ERC20PermitUpgradeable.sol
  line: 67
  has: "if (signer != owner)"
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - what
  - justification
- id: approve-body
  source: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  file: ERC20Upgradeable.sol
  line: 150
  has: "function approve(address spender, uint256 value) public virtual returns (bool)"
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: symbol
  call: "0x51ef2fabd68c08b3eb2fe4200bb5b16d6425d813"
  fn: symbol()(string)
  is: NONNON
  says: the token's symbol is NONNON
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
  note: "tools/verify_card.py, another model, from --prepare: brief settles it: the slot holds impl 1500fd78, permit recovers with ECDSA at ERC20PermitUpgradeable.sol 66 and requires the owner at 67, approve stays direct at 150"
  claims: "6e1ec69fe052c5f87eedaf9ebd18eb52edd7016eabc7ff271f985b74798f205b"
related: []
---

## What happens

This sale token instance lets a holder approve a spender with a signed permit beside a direct approve. A holder whose account takes real code loses the signed path; the direct one stays.

## Evidence

- [permit](https://etherscan.io/address/0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

An EIP-1967 proxy for the verified NONNONToken (impl 0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2; the slot holds the implementation at the block). permit (ERC20PermitUpgradeable.sol 49-72) builds the EIP-2612 digest, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals the owner (line 67), then approves. approve (ERC20Upgradeable.sol 150) sets the caller's own allowance. No isValidSignature selector and no other recovery site in the source; an account with real code is not recovered while an EIP-7702 delegation still is. The owner read by the scaffold is 0xac03...8760; nothing owner-callable changes the recovery.

### Checks

- Header facts: the address is an EIP-1967 proxy for 0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2; the family counts 1 address at block 26,590,000.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and no source file calls the holder's account.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature outside permit and the OZ ECDSA library it calls.
- Read at the block: totalSupply() at this address is 250000000000000000000000000 base units.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the verified source of the implementation and calls at block 26,590,000 (symbol, totalSupply); the implementation reached Sourcify verification after the scaffold read it as bytecode. parithosh:01a25b36-9d47 (Zhipu (GLM)).
