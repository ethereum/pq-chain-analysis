---
id: contract-fd9af349-signed-shortcut-lost
format: 2
title: Token holders lose permit and signed votes if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfd9af349098ab4504be07c634723951976acfee2"
  name: "TokenERC20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code
  proxy_of: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use direct approve and delegate once the signer's account takes code.
evidence_level: source
checks:
- id: clone-target
  bytecode: "0xfd9af349098ab4504be07c634723951976acfee2"
  has: "73071b36bce6a1e1693a864b933275fc3775fc7cc95af4"
  says: the proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
- id: impl-slot-empty
  storage: "0xfd9af349098ab4504be07c634723951976acfee2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: the EIP-1967 implementation slot is empty, so the target is fixed in the proxy code
  for:
  - upgradeable
- id: no-1271
  bytecode: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  has: "20c13b0b"
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name-decl
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: TokenERC20.sol
  line: 42
  has: "contract TokenERC20 is"
  says: the implementation's contract is named TokenERC20
  for:
  - name
- id: permit-fn
  selector: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-fn
  selector: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed vote function
  for:
  - what
- id: delegate-fn
  selector: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
- id: permit-body
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20PermitUpgradeable.sol
  line: 56
  has: "function permit("
  says: permit is defined here
  for:
  - what
- id: permit-recover
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20PermitUpgradeable.sol
  line: 71
  has: "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"
  says: permit recovers the holder with ECDSA and requires it to equal the owner before approving
  for:
  - evidence-1
  - what
  - justification
- id: permit-match
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20PermitUpgradeable.sol
  line: 72
  has: "require(signer == owner"
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - what
  - justification
- id: approve-body
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20Upgradeable.sol
  line: 141
  has: "function approve(address spender, uint256 amount) public virtual override returns (bool)"
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: bysig-body
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20VotesUpgradeable.sol
  line: 173
  has: "function delegateBySig("
  says: delegateBySig is defined here
  for:
  - what
- id: bysig-recover
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20VotesUpgradeable.sol
  line: 182
  has: "address signer = ECDSAUpgradeable.recover("
  says: delegateBySig recovers the holder with ECDSA before moving the vote
  for:
  - evidence-1
  - what
- id: bysig-acts
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20VotesUpgradeable.sol
  line: 189
  has: "_delegate(signer, delegatee);"
  says: the votes moved are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: "0x071b36bce6a1e1693a864b933275fc3775fc7cc9"
  file: ERC20VotesUpgradeable.sol
  line: 166
  has: "function delegate(address delegatee) public virtual override"
  says: delegate moves the caller's own vote without a signature
  for:
  - action
  - evidence-2
- id: symbol
  call: "0xfd9af349098ab4504be07c634723951976acfee2"
  fn: symbol()(string)
  is: BBP
  says: the token's symbol is BBP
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
  note: "tools/verify_card.py, another model, from --prepare: brief settles it: the clone runtime embeds target 071b36bc, whose verified source recovers permit at line 71 and delegateBySig at 182 with the signer's votes moved at 189; approve and delegate stay direct"
  claims: "3d9c67b9c7341b1f9e4ed8ac9476eedafeceb7bb5de6205ac1920db817147269"
related: []
---

## What happens

This governance token lets holders approve spenders with a signed permit and move voting power with delegateBySig; both recover the holder with ecrecover. A holder whose account takes real code loses both signed paths and keeps direct approve and delegate.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code) recover the holder with ECDSA and act for the recovered signer; the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal proxy of the verified TokenERC20 (Sourcify name TokenERC20, thirdweb's prebuilt token); its runtime embeds the target as a constant. permit (ERC20PermitUpgradeable.sol 56-74) builds the EIP-2612 digest, recovers the signer with ECDSAUpgradeable.recover (line 71) and requires it to equal the owner (line 72), then approves. delegateBySig (ERC20VotesUpgradeable.sol 173-190) recovers with ECDSAUpgradeable.recover (line 182) and delegates the signer's votes (line 189). Direct paths: approve (ERC20Upgradeable.sol 141) and delegate (ERC20VotesUpgradeable.sol 166). No isValidSignature selector and no other recovery site in the source; an account with real code is not recovered while an EIP-7702 delegation still is.

### Checks

- Header facts: the address is a minimal proxy of 0x071b36bce6a1e1693a864b933275fc3775fc7cc9; one address runs this code family.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and no source file calls the holder's account.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature outside permit, delegateBySig and the OZ ECDSA library they call.
- Read at the block: totalSupply() at this address is 0, so no holder exists yet; the finding is about the code's signed path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the verified source of the implementation and calls at block 26,590,000 (symbol, totalSupply). parithosh:01a25b36-9d47 (Zhipu (GLM)).
