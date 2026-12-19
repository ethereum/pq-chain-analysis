---
id: contract-403f8367-signed-shortcut-lost
format: 2
title: Governance token holders lose permit and signed votes on migration
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x403f8367d6a00218c9d966da65adc37e06a188d4"
  name: "pcemainnettoken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9a38929ad09922ba09198cc2806f38267a130b71#code
  proxy_of: "0x9a38929ad09922ba09198cc2806f38267a130b71"
  copies: 1
  family: "0xeece38678eec5181e0963dc1863d0a2225c80613d05dc8a75a83f1004e500a58"
  upgradeable: "yes"
  admin: "0x208983f723245c765b4f9e57faab2633c9ddac6b"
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
- id: no-1271
  bytecode: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: delegate-by-sig-fn
  selector: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed vote function
  for:
  - what
- id: approve-fn
  selector: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
- id: permit-recover
  source: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  file: ERC20PermitUpgradeable.sol
  lines: [64, 69]
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: permit recovers the holder with ECDSA and requires it to equal the owner before approving
  for:
  - evidence-1
  - what
  - justification
- id: delegate-by-sig-recover
  source: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  file: VotesUpgradeable.sol
  lines: [178, 186]
  has: "address signer = ECDSA.recover("
  says: delegateBySig recovers the holder with ECDSA before moving the vote
  for:
  - evidence-1
  - what
- id: direct-delegate
  source: '0x9a38929ad09922ba09198cc2806f38267a130b71'
  file: VotesUpgradeable.sol
  lines: [159, 165]
  has: "function delegate(address delegatee) public virtual"
  says: delegate moves the caller's own vote without a signature
  for:
  - action
  - evidence-2
- id: symbol
  call: '0x403f8367d6a00218c9d966da65adc37e06a188d4'
  fn: symbol()(string)
  is: PCE
  says: the token's symbol is PCE
  for:
  - what
- id: supply
  call: '0x403f8367d6a00218c9d966da65adc37e06a188d4'
  fn: totalSupply()(uint256)
  is: 222156723489999990835174897
  says: 'the token has a supply at this address: it is in use here'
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
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA (ERC20PermitUpgradeable.sol 64, VotesUpgradeable.sol 178), no ERC-1271 selector anywhere, direct approve and delegate remain, supply read at the address"
  claims: "681cc6f9095961e73f0bdf47b0a4225d1518efa3995380e8d2f0994a5a5c390a"
related: []
---

## What happens

This governance token lets holders approve spenders with a signed permit and move voting power with delegateBySig; both recover the holder with ecrecover. A holder whose account takes real code loses both signed paths and keeps direct approve, transfer and delegate.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x9a38929ad09922ba09198cc2806f38267a130b71#code) recover the holder with ECDSA and require the recovered signer; the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x9a38929ad09922ba09198cc2806f38267a130b71#code) act on the caller's own allowance and vote without a signature.

## Reviewer notes

### Mechanism

A UUPS proxy for the verified PCE token (impl 0x9a38929ad09922ba09198cc2806f38267a130b71). permit (ERC20PermitUpgradeable.sol 50-69) builds the
EIP-2612 digest, recovers the signer with ECDSA.recover (line 64) and reverts unless it equals the owner, then
approves. delegateBySig (VotesUpgradeable.sol 167-186) recovers with ECDSA.recover (line 178) and moves the
signer's vote. Direct paths: approve and transfer on the ERC-20 base, delegate (VotesUpgradeable.sol 159) for the
caller's own vote. No isValidSignature selector and no ERC-1271 branch anywhere in the source; the recovery is
ecrecover-based through OZ ECDSA, so an account with real code is not recovered while an EIP-7702 delegation still
is. The owner is the DAO Timelock (admin 0x208983f7 read by the scaffold) and distribute is onlyOwner; nothing
owner-callable changes the recovery.

### Checks

- Header facts: the address is a UUPS proxy for 0x9a38929ad09922ba09198cc2806f38267a130b71; one address runs this code family.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and no source file calls the holder's account.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature outside permit and delegateBySig and the OZ ECDSA library they call.
- Ruled out: an unused copy: totalSupply at this address is 222156723489999990835174897 base units.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the verified source and calls at block 26,590,000 (symbol, totalSupply). parithosh:01a25b36-9d47 (Zhipu (GLM)).
