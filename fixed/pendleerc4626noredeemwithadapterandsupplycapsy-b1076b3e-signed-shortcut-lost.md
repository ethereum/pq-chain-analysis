---
id: pendleerc4626noredeemwithadapterandsupplycapsy-b1076b3e-signed-shortcut-lost
format: 2
title: Pendle SY token holders lose permit if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb1076b3e931ccd06fdd341721ae9e4be031e6623"
  name: "PendleERC4626NoRedeemWithAdapterAndSupplyCapSY"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x457991e4a780bb06876dae4f35642729c66f984c#code
  proxy_of: "0x457991e4a780bb06876dae4f35642729c66f984c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa28c08f165116587d4f3e708743b4dee155c5e64"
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
- id: impl-slot
  storage: "0xb1076b3e931ccd06fdd341721ae9e4be031e6623"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000457991e4a780bb06876dae4f35642729c66f984c"
  says: the proxy runs the implementation whose source is cited
  for:
  - proxy_of
  - what
- id: no-1271
  bytecode: "0x457991e4a780bb06876dae4f35642729c66f984c"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0x457991e4a780bb06876dae4f35642729c66f984c"
  has: "20c13b0b"
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: "0x457991e4a780bb06876dae4f35642729c66f984c"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: "0x457991e4a780bb06876dae4f35642729c66f984c"
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: "0x457991e4a780bb06876dae4f35642729c66f984c"
  file: PendleERC20PermitUpg.sol
  lines: [36, 44]
  has: "function permit("
  says: permit is defined here
  for:
  - what
- id: recover
  source: "0x457991e4a780bb06876dae4f35642729c66f984c"
  file: PendleERC20PermitUpg.sol
  line: 51
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: permit recovers the signer with ECDSA before approving
  for:
  - evidence-1
  - what
  - justification
- id: match
  source: "0x457991e4a780bb06876dae4f35642729c66f984c"
  file: PendleERC20PermitUpg.sol
  line: 52
  has: "require(signer == owner"
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - what
  - justification
- id: approve-body
  source: "0x457991e4a780bb06876dae4f35642729c66f984c"
  file: ERC20.sol
  line: 136
  has: "function approve(address spender, uint256 amount) public virtual override returns (bool)"
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: symbol
  call: "0xb1076b3e931ccd06fdd341721ae9e4be031e6623"
  fn: symbol()(string)
  is: SY-msHastra
  says: the token's symbol is SY-msHastra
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
  note: "tools/verify_card.py, another model, from --prepare: brief settles it: the slot holds impl 457991e4, whose verified source recovers permit with ECDSA at PendleERC20PermitUpg.sol 51 and requires the owner at 52; approve stays direct at ERC20.sol 136"
  claims: "0e8e7b7af6a99f5760965836ec25da106b0d3a49d1c268022a01bef6c6501fc6"
related: []
---

## What happens

This Pendle SY token instance lets a holder approve a spender with a signed permit beside a direct approve. A holder whose account takes real code loses the signed path; the direct one stays.

## Evidence

- [permit](https://etherscan.io/address/0x457991e4a780bb06876dae4f35642729c66f984c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x457991e4a780bb06876dae4f35642729c66f984c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy (verified) for the verified PendleERC4626NoRedeemWithAdapterAndSupplyCapSY (impl 0x457991e4a780bb06876dae4f35642729c66f984c). permit (PendleERC20PermitUpg.sol 36-54) builds the EIP-2612 digest, recovers the signer with ECDSA.recover (line 51) and requires it to equal the owner (line 52), then approves. approve (node_modules @openzeppelin ERC20.sol 136) sets the caller's own allowance. No isValidSignature selector and no other recovery site in the source; an account with real code is not recovered while an EIP-7702 delegation still is. The admin read by the scaffold is 0xa28c...5e64; nothing admin-callable changes the recovery.

### Checks

- Header facts: the address is a TransparentUpgradeableProxy for 0x457991e4a780bb06876dae4f35642729c66f984c; one address runs this code family.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and no source file calls the holder's account.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature outside permit and the OZ ECDSA library it calls.
- Read at the block: totalSupply() at this address is 0, so no holder exists yet; the finding is about the code's signed path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the verified source of the implementation and calls at block 26,590,000 (symbol, totalSupply). parithosh:01a25b36-9d47 (Zhipu (GLM)).
