---
id: raac-vault-66b849ae-signed-shortcut-lost
format: 2
title: RAAC vault permit stops working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose the signed permit; approve by direct call remains, nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  name: raac_vault
  code: verified
  code_url: https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit fails once their account takes real code; approve by direct call still works.
evidence_level: source
checks:
- id: share-token
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: src/modules/erc4626.vy
  line: 85
  has: 'implements: IERC4626'
  says: the vault implements ERC-4626
  for:
  - what
- id: permit-recover
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: lib/pypi/snekmate/tokens/erc20.vy
  line: 380
  has: 'signer: address = ecdsa._recover_vrs(hash, convert(v, uint256), convert(r, uint256), convert(s, uint256))'
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: lib/pypi/snekmate/tokens/erc20.vy
  line: 381
  has: 'assert signer == owner, "erc20: invalid signature"'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: lib/pypi/snekmate/tokens/erc20.vy
  line: 383
  has: self._approve(owner, spender, amount)
  says: permit sets the owner's allowance after the check
  for:
  - what
- id: permit-code
  selector: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: lib/pypi/snekmate/utils/ecdsa.vy
  line: 134
  has: 'signer: address = ecrecover(hash, v, r, s)'
  says: the recover helper calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-revert
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: lib/pypi/snekmate/utils/ecdsa.vy
  line: 135
  has: 'assert signer != empty(address), "ecdsa: invalid signature"'
  says: an empty recovery result reverts the permit call
  for:
  - what
- id: approve
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: lib/pypi/snekmate/tokens/erc20.vy
  line: 259
  has: self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-def
  source: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  file: lib/pypi/snekmate/tokens/erc20.vy
  line: 234
  has: 'def approve(spender: address, amount: uint256) -> bool:'
  says: approve takes only a spender and an amount, no signature
  for:
  - evidence-2
  - what
- id: approve-code
  selector: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: approve(address,uint256)
  says: the deployed code dispatches approve
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 single-hash signature check
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - justification
  - what
- id: gas
  bytecode: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  has: 6020610160608060e060015afa
  says: the ecrecover call is made with GAS, forwarding all remaining gas
  for:
  - notes
- id: no-proxy
  storage: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: supply
  call: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: totalSupply()(uint256)
  is: '10000000000000000'
  says: the vault's total supply at the block is 0.01 shares
  for:
  - evidence-3
  - what
- id: total-assets
  call: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: totalAssets()(uint256)
  is: '10000000000000000'
  says: the vault's total assets at the block are 0.01 of its asset
  for:
  - evidence-3
- id: approve-works
  call: '0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve succeeds from an ordinary caller at the block
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-66b849ae, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: raac_vault at 0x66b849ae is a standalone ERC-4626 vault (not a proxy, no upgrade selectors) whose
    shares carry an EIP-2612 permit: permit recovers the signer with ecrecover and asserts signer == owner, with
    no ERC-1271 path, beside a direct approve that sets the caller''s own allowance. A holder whose account takes
    real code loses permit only; approve stays and an EIP-7702 delegation keeps permit. At the block totalSupply
    and totalAssets are each 0.01 shares/asset. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires signer == owner, no ERC-1271, beside a direct approve; the card states totalSupply and totalAssets 0.01 at the block."
  claims: "15463e285164c4383b52a5d71c5915f0cf8e035d3fb3a65615a40a707a95ce8f"
related: []
---

## What happens

The RAAC vault issues ERC-4626 shares. A holder sets an allowance by signed permit or by direct approve. Permit recovers the signer with ECDSA, so a holder whose account takes real code loses permit while approve still works; an EIP-7702 delegation keeps it. At the block 0.01 shares are outstanding.

## Evidence

- [permit](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code) recovers the signer with ECDSA and requires the result to equal the owner argument.
- [approve](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code) sets the caller's own allowance with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#readContract) reads 0.01 shares and totalAssets reads 0.01 of the asset; the vault is not a proxy and has no upgrade function.

## Reviewer notes

### Mechanism

raac_vault is a Vyper ERC-4626 vault with snekmate's ERC-20 and EIP-2612 permit module. permit(owner, spender, amount, deadline, v, r, s) (erc20.vy lines 351-383) checks the deadline, reads and increments nonces[owner], builds the EIP-712 digest, recovers the signer with ecdsa._recover_vrs (line 380), requires signer == owner (line 381) and calls _approve(owner, spender, amount) (line 383). ecdsa._try_recover_vrs (ecdsa.vy lines 117-137) asserts s <= the malleability threshold, calls ecrecover (line 134) and asserts the result is not zero (line 135). There is no ERC-1271 branch. Under EIP-8151 ecrecover returns empty output when the recovered account has real code; the precompile call succeeds with zero output, the result reads as address(0), and the assert at line 135 reverts with 'ecdsa: invalid signature', so permit fails for that account; an EIP-7702 delegation still recovers. approve(spender, amount) (erc20.vy lines 234-260) calls _approve(msg.sender, spender, amount) (line 259) with no signature. The deployed runtime code dispatches both permit and approve; the contract is not a proxy and has no upgrade function. At block 26,438,999 totalSupply is 10000000000000000 (0.01 shares) and totalAssets is 10000000000000000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders whose accounts hold code: permit compares the recovered address with the owner argument and reverts otherwise; neither isValidSignature selector is in the runtime code.
- Ruled out: A second signed path: permit is the only signature recovery in the verified source; no other exported function takes a signature.
- Ruled out: A failure with nobody migrating: the Vyper ecrecover call is made with GAS, forwarding all remaining gas, so no fixed gas amount; the dossier lists no replay of a real transaction against this code.
- Ruled out: This address alone: not a proxy (the EIP-1967 implementation slot is empty) and no upgrade function; the dossier lists no copies.
- Ruled out: A direct path for the same act: approve sets the caller's own allowance with no signature, and a holder can call redeem or withdraw for its own shares directly.
- Ruled out: The vault is live at the block: totalSupply and totalAssets are 10000000000000000 each, so shares exist and the signed path is reachable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
