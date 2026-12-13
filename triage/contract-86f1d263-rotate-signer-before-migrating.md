---
id: contract-86f1d263-rotate-signer-before-migrating
format: 2
title: Token sale's KYC buys stop verifying while its signer is unset
status: candidate
severity: INFORMATIONAL
justification: The KYC signer is unset at the block, so no signature is checked, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  name: LendaryICO
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86f1d263903b9b764fc0f7f939df93ee5549b12a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Initialize with a kycSigner whose account stays a plain key, or re-key with setKycSigner before migrating.
evidence_level: source
checks:
- id: name
  source: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  file: ICO.sol
  line: 19
  has: contract LendaryICO is
  says: the verified contract names itself LendaryICO, composing KycSignatureGate and BasicMetaTransaction
  for: [name]
- id: recover
  source: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  file: KycSignatureGate.sol
  lines: [108, 109]
  has: recovered != signer
  says: a buy's KYC signature must recover to the stored kycSigner, with a per-wallet nonce, a deadline and single-use signatures
  for: [what, evidence-1]
- id: unset-guard
  source: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  file: KycSignatureGate.sol
  line: 103
  has: revert SignerUnset
  says: the gate reverts before any recovery while no signer is set
  for: [what, justification]
- id: init
  source: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  file: ICO.sol
  lines: [116, 152]
  has: _setKycSigner(_kycSigner)
  says: initialize sets the token, USDT, USDC, owner and the first KYC signer, public and once
  for: [what, justification]
- id: rekey
  source: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  file: ICO.sol
  lines: [304, 306]
  has: function setKycSigner(address _kycSigner) external onlyOwner
  says: the owner alone rotates the backend KYC signer
  for: [action, justification]
- id: signer
  call: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  fn: kycSigner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the KYC signer is unset at the block, so no signature is checked
  for: [what, evidence-2, justification]
- id: owner
  call: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at the block, so the one-time initialize has not run
  for: [justification, evidence-2]
- id: no-upgrade
  selector: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade selector, so the deployment is not upgradeable
  for: [upgradeable]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L20
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A verified token sale composes a KYC gate: every buy needs a backend signature over the wallet, nonce and deadline that must recover to the stored kycSigner. The signer and the owner are unset at the block, so the gate reverts SignerUnset before checking anything and nothing breaks by migration.

## Evidence

- The [verified code](https://etherscan.io/address/0x86f1d263903b9b764fc0f7f939df93ee5549b12a#code) reverts SignerUnset with no signer and otherwise requires `ECDSA.recover` to match it; only the owner's setKycSigner re-keys it.
- `kycSigner()` and `owner()` read the zero address at block 26,590,000 ([the account](https://etherscan.io/address/0x86f1d263903b9b764fc0f7f939df93ee5549b12a)).

## Reviewer notes

### Mechanism

LendaryICO (OZ Ownable2Step + Initializable, KycSignatureGate, BasicMetaTransaction) sells a token in phases for native, USDT and USDC: buyTokens verifies the KYC signature over (userId, wallet, nonce, deadline, chainId, this address) before any state change, marks it used, and increments the nonce. initialize sets the token pair, owner and first signer; setKycSigner (onlyOwner) rotates. The meta-transaction path wraps the same calls for gasless wallets. At the block the deployment is uninitialized, so the signed paths are closed. Under EIP-8151 the KYC signer's account taking real code stops buys until re-keyed.

### Checks

- Verified on Blockscout (project/contracts/ICO.sol and its KycSignatureGate base; Sourcify holds none); eth_getCode at block 26,590,000: 10,837 bytes, no EIP-7702 designator, not a proxy
- An earlier bytecode-only read guessed the initialize signature wrong: the source shows five arguments (token, USDT, USDC, owner, kycSigner), public and once
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).
- 2026-12-11: re-judged from verified source when Blockscout verified the contract mid-session; the initialize and rotation questions below were answered by the source (task #536).
- 2026-12-11: second reading from source and bytecode (task #1637).

### Questions

- Which address in use runs this code (#1565)? This deployment's constructor disables its initializers and its owner and KYC signer are zero, so nothing can open the signed path here.
