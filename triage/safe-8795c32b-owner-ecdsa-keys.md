---
id: safe-8795c32b-owner-ecdsa-keys
format: 2
title: "Two of three forged owner keys control the XAUSD stablecoin vault"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys hand out every role of the vault; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-28
block: 26726000
contract:
  address: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 95
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: "singleton"
  storage: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  slot: 0
  is: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy runs the Safe 1.4.1 singleton"
  for: [what, evidence-1]
- id: "threshold"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner signatures are needed"
  for: [what, evidence-1, justification]
- id: "owners"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  fn: "getOwners()(address[])"
  is: ["0xd373f360c5b46eeb8784376fca397d1cba2cfbdc", "0xa8d731c5367db90bd481ba0476fd196100bc72c8", "0x118750142e8291270ab31aae367cbbbf9275c2e4"]
  says: "the three owners"
  for: [what, evidence-1]
- id: "code-d373"
  code: "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"
  is: empty
  says: "owner 0xd373f360 has no code"
  for: [what, evidence-1]
- id: "nonce-d373"
  nonce: "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"
  min: 187
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-a8d7"
  code: "0xa8d731c5367db90bd481ba0476fd196100bc72c8"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "owner 0xa8d731c5 keeps its key: its code is an EIP-7702 delegation"
  for: [what, evidence-1]
- id: "nonce-a8d7"
  nonce: "0xa8d731c5367db90bd481ba0476fd196100bc72c8"
  min: 48
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-1187"
  code: "0x118750142e8291270ab31aae367cbbbf9275c2e4"
  is: empty
  says: "owner 0x11875014 has no code"
  for: [what, evidence-1]
- id: "nonce-1187"
  nonce: "0x118750142e8291270ab31aae367cbbbf9275c2e4"
  min: 37
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "guard"
  storage: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0"
  says: "no transaction guard is set"
  for: [notes]
- id: "modules"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: "ecdsa"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner's signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "member"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 331
  has: "owners[currentOwner] != address(0)"
  says: "the recovered address must be an owner"
  for: [what, evidence-1]
- id: "contract-owner"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)"
  says: "a contract owner is asked through its own isValidSignature(bytes,bytes)"
  for: [justification, action, notes]
- id: "swap"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: "the Safe itself can swap an owner"
  for: [justification, action, notes]
- id: "owner-vault"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "owner()(address)"
  is: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  says: "it owns the vault"
  for: [what, notes]
- id: "admin-vault"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "it is the vault's default admin"
  for: [what, evidence-2, notes]
- id: "strategy-vault"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x928286c473ded01ff8bf61a1986f14a0579066072fa8261442d9fea514d93a4c", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "and holds its strategy role"
  for: [notes]
- id: "nav-vault"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "and its reporter role"
  for: [notes]
- id: "admin-adapter"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "it is an admin of the vault's strategy adapter"
  for: [what, notes]
- id: "assets"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "totalAssets()(uint256)"
  is: 74310022638
  says: "the vault counts about 74,313 USDT of assets"
  for: [notes]
- id: "forged"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  data: "0x6a761202000000000000000000000000d3dcb074c007deb82b511e263d15966a05e6ef920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d928286c473ded01ff8bf61a1986f14a0579066072fa8261442d9fea514d93a4c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082838195a33c79d173fb46211d2b1c63b34c14d731554688bc1fdd4f3c3a181e8261fe7ce826b48cd78597b7972b37d17d59cf912f2af6631c60e1b222cf43f01c1cab4c3b76257d10d96a3b26e79d0aa99b612602467c7f93100ed082d2c7cb8ca23b2bfc92437bfa698cd92e18b8976d8dd694166686c3e4d2a72829ad341db9a21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8795c32b32664f96a5e87e5b5e199f847c2373be":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, a transaction they signed gives a stranger the vault's strategy role"
  for: [what, evidence-2, justification]
- id: "forged-short"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  data: "0x6a761202000000000000000000000000d3dcb074c007deb82b511e263d15966a05e6ef920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d928286c473ded01ff8bf61a1986f14a0579066072fa8261442d9fea514d93a4c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041838195a33c79d173fb46211d2b1c63b34c14d731554688bc1fdd4f3c3a181e8261fe7ce826b48cd78597b7972b37d17d59cf912f2af6631c60e1b222cf43f01c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8795c32b32664f96a5e87e5b5e199f847c2373be":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "GS020"
  says: "with one signature fewer it is refused"
  for: [evidence-2, notes]
- id: "forged-real"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  data: "0x6a761202000000000000000000000000d3dcb074c007deb82b511e263d15966a05e6ef920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d928286c473ded01ff8bf61a1986f14a0579066072fa8261442d9fea514d93a4c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082838195a33c79d173fb46211d2b1c63b34c14d731554688bc1fdd4f3c3a181e8261fe7ce826b48cd78597b7972b37d17d59cf912f2af6631c60e1b222cf43f01c1cab4c3b76257d10d96a3b26e79d0aa99b612602467c7f93100ed082d2c7cb8ca23b2bfc92437bfa698cd92e18b8976d8dd694166686c3e4d2a72829ad341db9a21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "GS026"
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: "vault-name"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "symbol()(string)"
  is: "XAUSD"
  says: "the vault calls itself XAUSD"
  for: [what, notes]
- id: "allocate"
  source: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  file: "src/StablecoinVault.sol"
  line: 318
  has: "function allocate(address adapter, uint256 amount) external onlyRole(STRATEGY_ROLE)"
  says: "the strategy role sends the vault's assets to an adapter"
  for: [what, notes]
- id: "twin-owners"
  call: "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"
  fn: "getOwners()(address[])"
  is: ["0xa8d731c5367db90bd481ba0476fd196100bc72c8", "0x118750142e8291270ab31aae367cbbbf9275c2e4", "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"]
  says: "the Safe 0xaefb371f has the same three owners"
  for: [notes]
- id: "twin-threshold"
  call: "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two of them"
  for: [notes]
- id: paid-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000aefb371fd1709c7f72ec8ad6efa1a580bbd2ab44", "0x0000000000000000000000008795c32b32664f96a5e87e5b5e199f847c2373be"]
  from: 25811350
  to: 25811350
  has: "0000000000000000000000000000000000000000000000000000000b230b6151"
  says: "0xaefb371f, a Safe with the same three owners, paid in 47,832.59 USDT"
  for: [notes]
- id: funded-1
  tx: "0xfce24d951ae8229c543dfe9284e36be40de82c457a6c177cdc12c22afd3478e6"
  ok: true
  says: "0xaefb371f had sent 0xd373f360, an owner, 0.015 ETH before that owner ran this Safe"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixes landed: vault-name, allocate, twin-owners and twin-threshold checks ok; the unbacked 'no signature check' sentence is dropped; PQ-12 and MEDIUM hold; forge runs ok, no relay fault"
  claims: "5249e3af9108192e14ed49080ddf529ab88730529dc5a7d1ac0283223153a950"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts re-read; whose mixed follows from the twin Safe's payment and the services' share; 2-of-3 ECDSA owners, owners can swap keys: MEDIUM."
  claims: "7437f6199ff41fa463af6c52b30a0d64a9d47522e0a147738ae3e705cdcac3e5"
related:
- safe-aefb371f-owner-ecdsa-keys
---

## What happens

This 2-of-3 Safe owns the XAUSD stablecoin vault and is an admin of its strategy adapter. All three owners are ECDSA keys. A quantum attacker who derives two of them can hand out every role of the vault, and so decide where users' deposits go.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner with ecrecover; two of three owners must sign, and all are ECDSA keys.
- In a simulation, two test keys as owners give a stranger the strategy role of the [vault](https://etherscan.io/address/0xd3dcb074c007deb82b511e263d15966a05e6ef92#code); one is refused.

## Reviewer notes

### Mechanism

execTransaction (Safe.sol 1.4.1, line 172) calls checkSignatures, which needs 2 signatures. checkNSignatures takes the scheme from each signature: an owner contract is asked through isValidSignature(bytes,bytes) (315), an owner may approve on chain (321), otherwise ecrecover (325, 329). All three owners have sent transactions, so their public keys are known; one of them carries an EIP-7702 delegation, which keeps its key.

The strategy role moves the vault's assets into an adapter. The Safe 0xaefb371f (its own card) has the same three owners, so two forged keys take both.

Rated MEDIUM (exposure rubric, step 3) as one wallet: its owners can swap each key for a post-quantum signer contract by a transaction of the Safe (swapOwner), before the keys can be forged.

### Checks

- eth_getCode at block 26,726,000: 171 bytes
- Safe proxy: slot 0 at block 26,726,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,726,000: no answer
- Sourcify for 0x8795c32b32664f96a5e87e5b5e199f847c2373be: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,726,000: 0.06 ETH + 0 priced tokens = $95
- Whose money: read from Etherscan's full lists up to block 26,726,000, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Safe 0xaefb371f left $47k. It has the same three owners and threshold, but nothing shows whose its own money is. It had sent owner 0xd373f360 ETH, about an eighth of what that owner ran this Safe with. Two services that pay the public, 0x9642b23e and 0x0d070796, paid in $31k, and nothing shows whose that is. Nearly all of it went on to the vault.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726000.
- 2026-12-28: judgment and checks written; found through cards whose fix rests on this multisig (#5908).
- 2026-12-28: which owners' public keys are known restated from the transactions they sent or signed.
- 2026-12-28: checks added for the vault's name, the strategy role and the other Safe's owners (#5998).
- 2026-12-31: back to a candidate with whose empty (operator before): the first reading of who paid in shows no answer (#6921).
