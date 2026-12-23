---
id: pendlesghosy-c7c6bfe2-signed-shortcut-lost
format: 2
title: Permit recovers the owner with ECDSA; approve is a direct call
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the owner with ECDSA; the holder can call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7c6bfe2d67893887ba7969c176fee9dba1d63d7'
  name: PendleSGHOSY
  code: verified
  code_url: https://etherscan.io/address/0xae14ae6818c1db507e471bcf90eb81288c71f609#code
  proxy_of: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-header
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  has: function permit(
  says: permit is declared
  line: 36
  for:
  - what
- id: permit-body
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA
  lines:
  - 36
  - 55
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  line: 52
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  has: _approve(owner, spender, value);
  says: permit approves the spender
  line: 54
  for:
  - what
- id: permit-deadline
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit has a deadline guard
  line: 45
  for:
  - notes
- id: recover-wrap
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s) internal pure returns (address) {
  says: the library recover overload
  line: 151
  for:
  - notes
- id: ecrecover-line
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  line: 139
  for:
  - what
- id: approve-header
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: a direct approve is declared
  line: 144
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  has: _approve(owner, spender, amount);
  says: approve calls _approve for the caller
  line: 146
  for:
  - evidence-2
  - what
- id: contract-name
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/AaveV3/PendleSGHOSY.sol
  has: contract PendleSGHOSY is SYBaseWithRewardsUpg, PendleAaveMerit {
  says: the contract's name
  line: 9
  for:
  - name
- id: impl-slot
  storage: '0xc7c6bfe2d67893887ba7969c176fee9dba1d63d7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ae14ae6818c1db507e471bcf90eb81288c71f609'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: admin-slot
  storage: '0xc7c6bfe2d67893887ba7969c176fee9dba1d63d7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000a28c08f165116587d4f3e708743b4dee155c5e64'
  says: the EIP-1967 admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: no-1271-selector
  bytecode: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  has: 1626ba7e
  absent: true
  says: the selector bytes 1626ba7e are absent from the implementation's code
  for:
  - notes
- id: supply
  call: '0xc7c6bfe2d67893887ba7969c176fee9dba1d63d7'
  fn: totalSupply()(uint256)
  is: '3281924064832021007933'
  says: totalSupply() reads 3281924064832021007933
  for:
  - what
- id: permit-valid
  call: '0xc7c6bfe2d67893887ba7969c176fee9dba1d63d7'
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2a23d061557056174743be9121cf017747fe63643c152a23f9f80fc3e14587484c89e97b5ae5f0a38f1bc3e3bc46e246515ed2e376025b2a630192c3aa32cbb3'
  is: 0x
  says: permit with a valid signature of a throwaway key returns
  for:
  - what
- id: permit-changed
  call: '0xc7c6bfe2d67893887ba7969c176fee9dba1d63d7'
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2a23d061557056174743be9121cf017747fe63643c152a23f9f80fc3e14587484c89e97b5ae5f0a38f1bc3e3bc46e246515ed2e376025b2a630192c3aa32cbb3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts
  for:
  - what
- id: permit-stub
  call: '0xc7c6bfe2d67893887ba7969c176fee9dba1d63d7'
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2a23d061557056174743be9121cf017747fe63643c152a23f9f80fc3e14587484c89e97b5ae5f0a38f1bc3e3bc46e246515ed2e376025b2a630192c3aa32cbb3'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner the changed call still reverts
  for:
  - what
- id: approve-caller
  source: '0xae14ae6818c1db507e471bcf90eb81288c71f609'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 145
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc7c6bfe2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the owner with ECDSA; the holder can call approve directly.;
    the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20PermitUpg.sol:36-55) recovers with ECDSA and requires signer==owner; approve (PendleERC20Upg.sol:144-146) is the direct twin; permit-valid shows it live."
  claims: "b0d3c056d76666e59dbc300d2aed64dab67678005d460025f0dbcf05f224b485"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner, then approves. A direct approve is declared. totalSupply() reads 3281924064832021007933; a valid signature returns, a changed value reverts. A changed call still reverts with ERC-1271-answering code at the owner.

## Evidence

- [permit](https://etherscan.io/address/0xae14ae6818c1db507e471bcf90eb81288c71f609#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0xae14ae6818c1db507e471bcf90eb81288c71f609#code) is a direct call that approves for the caller.

## Reviewer notes

### Mechanism

permit-body, permit-compare and permit-act show the signed path; ecrecover-line and recover-wrap show the library recovery; permit-deadline shows the deadline guard; approve-header and approve-act show the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271-selector shows the selector bytes absent from the implementation's code; permit-stub shows a changed call still reverts with code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
