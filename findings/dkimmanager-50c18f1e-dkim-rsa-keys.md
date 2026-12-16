---
id: dkimmanager-50c18f1e-dkim-rsa-keys
format: 2
title: DKIM key registry trusts RSA email keys an attacker could factor
status: confirmed
severity: LOW
justification: Factoring a stored RSA modulus forges email proofs; the registry owner alone can replace the keys.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x50c18f1e36174e8bc852bc7a240c968ac11fba07"
  name: "DKIMManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfdac4435e163d98d6acaf2fc428c93356b8b29f9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Rotate or remove the registered RSA keys, and move the wallet's email proofs to a post-quantum scheme.
evidence_level: source
checks:
- id: set
  source: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  file: contracts/core/DKIMManager.sol
  line: 12
  has: function upgradeDKIM(bytes memory name, bytes memory _dkim) public onlyOwner {
  says: Only the owner can set a domain's DKIM key.
  for: [what, evidence-1, justification, action]
- id: store
  source: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  file: contracts/core/DKIMManager.sol
  line: 13
  has: allDkim[name] = _dkim;
  says: The key is stored per domain name.
  for: [what, evidence-1]
- id: get
  source: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  file: contracts/core/DKIMManager.sol
  line: 16
  has: function dkim(bytes memory name) public view returns (bytes memory) {
  says: Anyone reads a domain's stored key with dkim(name).
  for: [what, evidence-2]
- id: owner
  call: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  fn: owner()(address)
  is: '0xfdac4435e163d98d6acaf2fc428c93356b8b29f9'
  says: The registry has a set owner at the block.
  for: [justification, action]
- id: consumer
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines: [78, 80]
  has: 'bytes memory modulus = dkimManager.dkim(info.ds); require(modulus.length != 0, "Not find modulus!"); require(IVerifier(dkimVerifier).verifier(owner, modulus, info), "Verification failed!");'
  says: The Crescent wallet's addOwner reads the domain's modulus from this registry and requires the verifier's pass.
  for: [what, evidence-3, justification]
- id: only-proof
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines: [164, 172]
  has: 'bool isAddOwner = bytes4(userOp.callData) == 0x350bddaa; if (userOp.initCode.length != 0 && !isAddOwner) { revert("wallet: not allow"); } if (!isAddOwner) {'
  says: An addOwner op skips the wallet's owner-signature check, which sits inside if (!isAddOwner).
  for: [what, evidence-3]
- id: owner-powers
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  line: 116
  has: function transfer(address payable dest, uint256 amount) external onlyAdmin {
  says: A wallet owner can move the wallet's ETH out.
  for: [what]
- id: wallet-live
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  says: The Crescent wallet proxy in use runs this implementation.
  for: [what, notes]
- id: wiring-anchor
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: 3
  is: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  says: The wallet's dkimVerifier slot, the value its public dkimVerifier() getter returns; it anchors the next slot.
  for: [notes]
- id: wiring-registry
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: 4
  is: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  says: 'The wallet''s dkimManager slot holds this registry: the wallet in use reads its keys here.'
  for: [what, evidence-3, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a27b7e-7797-70c2-abc6-9de7e1f38cb9, Z.ai GLM"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on checks re-run ok at the block; the cited CrescentWallet addOwner and signature-skip lines match its verified source, and the wiring pins the wallet in use to this registry."
  claims: "b7b6148b6323a373a1c1f2bd13834d9610098ac8ccf495cbec012f42963e1453"
related:
- dkimverifier-e69307f1-dkim-rsa-proofs
---

## What happens

This registry maps each email domain to its DKIM RSA modulus, for contracts that check email proofs. Whoever factors a registered modulus can sign emails that pass. The Crescent wallet takes the modulus from here; a passing proof alone adds an owner, who can spend the wallet's funds.

## Evidence

- [upgradeDKIM](https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code) lets only the owner set a domain's DKIM key.
- [dkim](https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code) returns the stored key for a domain to any caller.
- [addOwner](https://sourcify.dev/server/repo-ui/1/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d) of the Crescent wallet reads the modulus here and requires the verifier's pass, with no owner signature.

## Reviewer notes

### Mechanism

DKIMManager (Ownable) keeps a private mapping from a domain name to bytes, the DKIM RSA modulus. upgradeDKIM (line 12, onlyOwner) writes an entry; dkim(name) (line 16) returns it. Contracts that verify DKIM email proofs read the modulus here and pass it to an RSA check, so the registry decides which keys are trusted.

The known consumer is the Crescent wallet: proxy 0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7 runs CrescentWallet 0x14f8d1dec1c3a2f814b718bb0569668a5625c83d, read at the block. Its addOwner (CrescentWallet.sol lines 74-85) takes the modulus from dkimManager.dkim(info.ds) (line 78) and requires IVerifier(dkimVerifier).verifier(owner, modulus, info) (line 80). For an addOwner user operation the wallet's owner-signature check is skipped (line 164 derives isAddOwner from the callData selector; the signature require sits inside if (!isAddOwner)), so a passing email proof alone adds the proven address as an owner, and an owner can move the wallet's funds (transfer, exec, execBatch, approve, withdrawDepositTo). DKIM keys are RSA (commonly 1024 or 2048 bits), which a factoring attacker can break. Rated LOW: one known operator, the registry's owner, can rotate or remove the keys.

### Checks

- eth_getCode at block 26,620,000: 1,523 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,620,000: 0xfdac4435e163d98d6acaf2fc428c93356b8b29f9
- Sourcify/Blockscout/Routescan for 0x50c18f1e36174e8bc852bc7a240c968ac11fba07: verified, name DKIMManager
- value at block 26,620,000: 0.00 ETH + 0 priced tokens = $0
- Wiring read at block 26,620,000 with eth_getStorageAt on the proxy 0x8e6b88e1: implementation slot 0x360894a1... = 0x14f8d1de... (CrescentWallet); slot 3 = 0xe69307f1... (dkimVerifier, matches the public getter); slot 4 = 0x50c18f1e... (dkimManager, private, layout anchored on the getter)
- CrescentWallet source read on Sourcify for 0x14f8d1dec1c3a2f814b718bb0569668a5625c83d: addOwner lines 74-85, the signature check lines 162-173, transfer line 116
- Related: the verifier that runs the RSA check is filed beside this entry.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: impact answered from the Crescent wallet's addOwner path; confirmed and moved to findings/ by a second reader (Z.ai GLM).
