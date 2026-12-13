---
id: lendmodule-b0145b82-entry-by-own-signature-only
format: 2
title: Loan orders refuse vault owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a vault owner moves its account to real code; open loans still close without a signature.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0145b8216ad6a253a6c0001758a8b8cc2a90556'
  name: LendModule
  code: verified
  code_url: https://etherscan.io/address/0x1badd316d1e2112f73655a46ab7092a2ffad0064#code
  proxy_of: '0x1badd316d1e2112f73655a46ab7092a2ffad0064'
  copies: 1
  upgradeable: 'yes'
  admin: '0x680a27a4a6fb9769408a54c5b580022f4d04200b'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Upgrade this module to ask vault owners with real code through ERC-1271 before they move their accounts.
evidence_level: source
checks:
- id: submit
  source: '0x1badd316d1e2112f73655a46ab7092a2ffad0064'
  file: contracts/modules/LendModule.sol
  lines:
  - 113
  - 118
  has: handlePutOrder(_putOrder.lender,_putOrder,_lenderSignature);
  says: opening a put order checks the borrower's and the lender's signatures
  for:
  - what
- id: owner
  source: '0x1badd316d1e2112f73655a46ab7092a2ffad0064'
  file: contracts/modules/LendModule.sol
  line: 160
  has: address signer=IVault(_signer).owner();
  says: the expected signer is the owner of the vault named in the order
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1badd316d1e2112f73655a46ab7092a2ffad0064'
  file: contracts/modules/LendModule.sol
  lines:
  - 161
  - 162
  has: address recoverAddress=ECDSA.recover(digest,_signature);
  says: the signature is recovered with ECDSA and must equal the vault owner; no ERC-1271 call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: liquidate
  source: '0x1badd316d1e2112f73655a46ab7092a2ffad0064'
  file: contracts/modules/LendModule.sol
  lines:
  - 180
  - 188
  has: if(owner == msg.sender ||
  says: an open put order is closed by the borrower vault owner's direct call, or by anyone after expiry
  for:
  - justification
  - what
- id: upgrade
  source: '0x1badd316d1e2112f73655a46ab7092a2ffad0064'
  file: contracts/modules/LendModule.sol
  lines:
  - 36
  - 38
  has: ) internal override onlyOwner {}
  says: an upgrade needs onlyOwner
  for:
  - action
  - admin
  - evidence-2
- id: onlyowner
  source: '0x1badd316d1e2112f73655a46ab7092a2ffad0064'
  file: contracts/modules/LendModule.sol
  lines:
  - 19
  - 25
  has: msg.sender == IOwnable(diamond).owner(),
  says: onlyOwner means the diamond's owner
  for:
  - action
  - admin
  - evidence-2
- id: diamond
  call: '0xb0145b8216ad6a253a6c0001758a8b8cc2a90556'
  fn: diamond()(address)
  is: '0x5ffdd96bd604f915520d66c9eddd46dfc1434d71'
  says: the proxy is initialized with its diamond
  for:
  - evidence-2
- id: status
  call: '0x5ffdd96bd604f915520d66c9eddd46dfc1434d71'
  fn: getModuleStatus(address)(bool)
  args:
  - '0xb0145b8216ad6a253a6c0001758a8b8cc2a90556'
  from: '0xb0145b8216ad6a253a6c0001758a8b8cc2a90556'
  is: true
  says: the diamond has this address enabled as a module
  for:
  - evidence-2
- id: downer
  call: '0x5ffdd96bd604f915520d66c9eddd46dfc1434d71'
  fn: owner()(address)
  from: '0xb0145b8216ad6a253a6c0001758a8b8cc2a90556'
  is: '0x680a27a4a6fb9769408a54c5b580022f4d04200b'
  says: the diamond's owner, who can upgrade this module
  for:
  - action
  - admin
  - evidence-2
- id: downer-live
  nonce: '0x680a27a4a6fb9769408a54c5b580022f4d04200b'
  is: 128
  says: the diamond's owner has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b0145b82, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-21 (entry-by-own-signature-only), LOW to INFORMATIONAL: the LendModule proxy (enabled
    on its diamond 0x5ffd…4d71) opens a loan only on an ECDSA signature from the owner() of each vault named in
    the order, with no ERC-1271 path; it stores no signer to rotate, so the rotate-signer pattern does not fit.
    Open loans still close by a direct call or after expiry, so nothing is locked. The module is UUPS, upgradeable
    by the diamond''s owner 0x680a…200b (no code, nonce 128). whose left open (0.001 ETH). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: orders open only on ECDSA signatures from each vault's owner (lines 160-162, no ERC-1271), open loans close without a signature (lines 180-188), and the diamond's owner, a live account, can upgrade the module. The issue needs an entrant to move to real code, so it is a migration notice (PQ-21, INFORMATIONAL)."
  claims: "145fb2047dcc399faf28d8eb258248db4a7e3940b260fff9933eb5cf9efc5af6"
related: []
---

## What happens

This module opens a loan between two vaults only when the owner of each vault signs the order with ECDSA. A vault owner whose account takes real code can no longer open loans here; an EIP-7702 delegation keeps working, and open loans still close by a direct call.

## Evidence

- [verifySigbature](https://etherscan.io/address/0x1badd316d1e2112f73655a46ab7092a2ffad0064#code) recovers the signature with ECDSA and requires the vault's owner; there is no ERC-1271 path.
- The platform's [diamond](https://etherscan.io/address/0x5ffdd96bd604f915520d66c9eddd46dfc1434d71) lists this address as an enabled module, and the diamond's owner can upgrade it.

## Reviewer notes

### Mechanism

submitPutOrder and submitCallOrder (lines 113-118, 311-315) check one signature from the borrower vault and one from the lender vault. handlePutOrder and handleCallOrderr hash the order and call verifySigbature (lines 153-163), which reads owner() of the vault named in the order and requires that ECDSA.recover of the EIP-712 digest returns it. Nothing else opens an order. Closing is liquidatePutOrder and liquidateCallOrder (lines 173-191, 348-389): the borrower vault's owner calls directly, or anyone after expiry; no signature. The proxy's diamond (slot 0) is 0x5ffd...4d71, which lists this address in getAllModules and returns true for getModuleStatus. _authorizeUpgrade is onlyOwner, which requires msg.sender to be the diamond's owner(), an account with no code and nonce 128 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for vault owners with code: verifySigbature calls only ECDSA.recover (lines 160-162).
- Ruled out: a direct path to open an order: both submit functions require both signatures whoever calls (lines 113-118, 311-315).
- Ruled out: a stored signer to rotate (the row's old root issue): the key checked is the owner of the vault named in each order, not a key this module stores; the vault implementation 0xf45e0fd6 shows no owner-setter selector (transferOwnership, setOwner, changeOwner absent from its bytecode), so the order signer is the vault's own entrant key.
- Ruled out: the address being an unused implementation: this is the ERC-1967 proxy, initialized with its diamond, and the diamond lists it as an enabled module.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
