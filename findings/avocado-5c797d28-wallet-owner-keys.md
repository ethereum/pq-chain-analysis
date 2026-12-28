---
id: avocado-5c797d28-wallet-owner-keys
format: 2
title: Avocado wallet moves its funds on ECDSA-signed approvals
status: confirmed
severity: MEDIUM
justification: Forging the owner's and second factor's keys moves the funds; MEDIUM as the signers can change or move out.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5c797d2831ebe2f27390c9a62b77767134694f89"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5c797d2831ebe2f27390c9a62b77767134694f89#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x1d8374810d1beb5f04897e8196ee76c302f9fafb"
value:
  usd: 1090
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the second factor's ECDSA signers with post-quantum ones, or move the funds to a post-quantum wallet.
evidence_level: bytecode
checks:
- id: impl
  call: '0x5c797d2831ebe2f27390c9a62b77767134694f89'
  fn: _avoImpl()(address)
  is: '0xea4ebf3ec9f3be577a04b02782d8683b2304b614'
  says: the wallet delegates every other call to the AvocadoMultisig logic
  for:
  - what
  - notes
- id: recover
  source: '0xea4ebf3ec9f3be577a04b02782d8683b2304b614'
  file: contracts/AvocadoMultisig/AvocadoMultisigCore.sol
  line: 279
  has: recoveredSigners_[i] = ECDSA.recover(digest_, signaturesParams_[i].signature);
  says: a signer without code is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: code-first
  source: '0xea4ebf3ec9f3be577a04b02782d8683b2304b614'
  file: contracts/AvocadoMultisig/AvocadoMultisigCore.sol
  line: 273
  has: if (Address.isContract(signaturesParams_[i].signer)) {
  says: a signer with code is not recovered with ECDSA
  for:
  - evidence-1
  - action
- id: erc1271
  source: '0xea4ebf3ec9f3be577a04b02782d8683b2304b614'
  file: contracts/AvocadoMultisig/AvocadoMultisigCore.sol
  lines:
  - 322
  - 324
  has: IERC1271(signaturesParams_[i].signer).isValidSignature(digest_, signaturesParams_[i].signature) !=
  says: a signer with code is asked through ERC-1271 with the full signature
  for:
  - evidence-1
  - action
  - justification
- id: any-call
  source: '0xea4ebf3ec9f3be577a04b02782d8683b2304b614'
  file: contracts/AvocadoMultisig/AvocadoMultisigCore.sol
  line: 677
  has: '(success_, result_) = action_.target.call{ value: action_.value }(action_.data);'
  says: a signed cast calls any target with any value and data
  for:
  - what
  - justification
- id: owner-stays
  source: '0x50bde2dbf42172c85fe358f0603eed0b7ecbc2ef'
  file: contracts/AvocadoMultisig/AvocadoMultisigSecondary.sol
  lines:
  - 424
  - 426
  has: if (removeSigners_[removedCount_] == owner_) { revert AvocadoMultisig__InvalidParams();
  says: removeSigners refuses to remove the owner
  for:
  - what
  - evidence-2
  - action
- id: owner-eoa
  source: '0x50bde2dbf42172c85fe358f0603eed0b7ecbc2ef'
  file: contracts/AvocadoMultisig/AvocadoMultisigSecondary.sol
  lines:
  - 524
  - 526
  has: if (Address.isContract(owner_) || owner_ == address(0)) { revert AvocadoMultisig__InvalidParams();
  says: initialize requires an owner without code, so the owner signs with a key
  for:
  - what
  - notes
- id: owner
  call: '0x5c797d2831ebe2f27390c9a62b77767134694f89'
  fn: _owner()(address)
  is: '0x1d8374810d1beb5f04897e8196ee76c302f9fafb'
  says: the wallet's owner, fixed in the proxy's code
  for:
  - evidence-3
  - whose
- id: signers
  call: '0x5c797d2831ebe2f27390c9a62b77767134694f89'
  fn: signers()(address[])
  is:
  - '0x1d8374810d1beb5f04897e8196ee76c302f9fafb'
  - '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  says: the wallet's allowed signers, the owner included
  for:
  - evidence-3
  - what
- id: required
  call: '0x5c797d2831ebe2f27390c9a62b77767134694f89'
  fn: requiredSigners()(uint8)
  is: 2
  says: 2 signatures needed
  for:
  - evidence-3
  - what
  - action
- id: code-owner
  code: '0x1d8374810d1beb5f04897e8196ee76c302f9fafb'
  is: empty
  says: 'the owner has no code: it signs with ECDSA'
  for:
  - evidence-3
- id: code-mfa
  code: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  is: contract
  says: the second signer is a contract, asked through ERC-1271
  for:
  - evidence-3
  - notes
- id: mfa-impl
  storage: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  says: the second-factor proxy runs the AvoMFAManager code
  for:
  - notes
- id: mfa-recover
  source: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  file: contracts/AvoMFAManager.sol
  line: 130
  has: address signer_ = ECDSA.recover(hash_, signature_);
  says: the second factor recovers one ECDSA key from a single signature
  for:
  - notes
  - what
- id: mfa-listed
  source: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  file: contracts/AvoMFAManager.sol
  line: 132
  has: if (!signers[signer_]) revert AvoMFAManager__UnauthorizedSigner();
  says: the recovered key must be in the manager's own signer list
  for:
  - notes
- id: mfa-signer
  call: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  fn: signers(address)(bool)
  args:
  - '0x3cb36b4af68265acaa1e39a9ae613a1dea675455'
  is: 'true'
  says: one key is enabled, 0x3cb36b4a
  for:
  - notes
- id: mfa-signer-code
  code: '0x3cb36b4af68265acaa1e39a9ae613a1dea675455'
  is: empty
  says: the second-factor key has no code, so it signs with ECDSA
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the second factor is AvoMFAManager, which recovers one ECDSA key and requires it in its own list; the only enabled key 0x3cb36b4a has no code, and the wallet asks for two signers"
  claims: "a2ddd91300daddcf8dee407f88e583bde6437c8c18e619706a6b2c208239d658"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "f208b5f62d1a054e7251a509c331ffe2c5ee140c3ff727ba2dcd14b1b58e3eb3"
related:
- avocado-1c48892f-wallet-owner-keys
- contract-3b31f5ec-wallet-owner-keys
- avocado-99e8e6dc-wallet-owner-keys
- contract-bddfe5b9-wallet-owner-keys
- avocado-d94a88bd-wallet-owner-keys
- contract-eb11c9b0-wallet-owner-keys
- avocado-ec6ad77f-wallet-owner-keys
---

## What happens

This Avocado wallet runs any calls once two signers approve: its owner, who signs with an ECDSA key and can never be removed, and a second-factor contract that checks its own signers. A quantum attacker who forges the owner's key and the second factor's keys can move its funds.

## Evidence

- [_verifySig](https://etherscan.io/address/0xea4ebf3ec9f3be577a04b02782d8683b2304b614#code) recovers a signer without code with ECDSA and asks a signer with code through ERC-1271.
- [removeSigners](https://etherscan.io/address/0x50bde2dbf42172c85fe358f0603eed0b7ecbc2ef#code) refuses to remove the owner, so the owner's key always counts as a signer.
- [signers](https://etherscan.io/address/0x5c797d2831ebe2f27390c9a62b77767134694f89#readProxyContract) are the owner, which has no code, and a contract; requiredSigners is 2.

## Reviewer notes

### Mechanism

cast, castChainAgnostic and castAuthorized build an EIP-712 digest and call _verifySigWithRevert, which runs _verifySig (AvocadoMultisigCore.sol, lines 233 to 342). Line 273 sends a signer with code to ERC-1271 with the full signature (line 324); a signer without code is recovered with ECDSA.recover on line 279 and must match the signer named in the call and appear in the stored signer list, ascending. When requiredSigners signatures pass, _executeCast calls _callTargets, which runs every action with any target, value and data (line 677), or delegatecalls (line 691). isValidSignature (ERC-1271 for other protocols) goes through the same check. addSigners, removeSigners, setRequiredSigners and upgradeTo are onlySelf, so they too need the signers. The owner is fixed in the proxy's immutable data and the secondary logic refuses to remove it (AvocadoMultisigSecondary.sol, line 425); initialize requires it to have no code (line 524). The second signer is a contract and is asked through ERC-1271; its code (AvoMFAManager) recovers one ECDSA signature and requires the key to be in its own signer list, and it accepts a wallet only when requiredSigners is at least 2. One key is enabled there, 0x3cb36b4a, with no code, and the manager's owner 0x91ffc68d toggles the list for every wallet that uses it.

### Checks

- eth_getCode at block 26,590,000: 327 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x1d8374810d1beb5f04897e8196ee76c302f9fafb
- Etherscan shows source for 0x5c797d2831ebe2f27390c9a62b77767134694f89 only as a Similar Match of 0xe95ec44a32cfca82cd9b88e267c4c0d68ec5127a (Avocado), so this address has no verified source of its own.
- value at block 26,590,000: 0.00 ETH + 1 priced token = $1,090
- _avoImpl() gives the logic; the proxy keeps it in slot 0, outside EIP-1967, so proxy_of and upgradeable stay empty.
- Ruled out under EIP-8151: a signer with code goes to ERC-1271, so moving to code does not lock this wallet.
- Ruled out: a fixed gas amount on the recovery.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from the verified source of the logic and the secondary, and the wallet's signer events.
- 2026-12-09: the second-factor question answered from the manager's verified source and one log: it is AvoMFAManager (impl 0x407b47d8), which recovers one ECDSA key and requires it in its signer list; the only enabled key is 0x3cb36b4a (no code), and the wallet needs requiredSigners >= 2. Confirmed at block 26,590,000.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
