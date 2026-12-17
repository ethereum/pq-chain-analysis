---
id: roycoseniortranche-14213215-signed-shortcut-lost
format: 2
title: Royco tranche holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder migrating to real code loses permit; direct approval remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x142132154914985ba23d6a30b33646e52640e754'
  name: RoycoSeniorTranche
  code: verified
  code_url: https://etherscan.io/address/0x4b90fe28b9d40a35dcb389954fcc14f89554f554#code
  proxy_of: '0x4b90fe28b9d40a35dcb389954fcc14f89554f554'
  copies: 4
  family: 6247509ca5965cdad491ae1b2ed25cc4
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch from permit to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: inheritance
  source: '0x4b90fe28b9d40a35dcb389954fcc14f89554f554'
  file: src/tranches/base/RoycoVaultTranche.sol
  line: 23
  has: abstract contract RoycoVaultTranche is IRoycoVaultTranche, RoycoBase, ERC20PausableUpgradeable, ERC20PermitUpgradeable
  says: The tranche inherits ERC20 permit support.
  for:
  - what
- id: permit
  source: '0x4b90fe28b9d40a35dcb389954fcc14f89554f554'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit checks deadline and nonce, requires the recovered holder and writes allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4b90fe28b9d40a35dcb389954fcc14f89554f554'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 185
  - 205
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses ecrecover and rejects failed recovery.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4b90fe28b9d40a35dcb389954fcc14f89554f554'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approval uses the caller and requires no signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x4b90fe28b9d40a35dcb389954fcc14f89554f554'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 275
  - 309
  has: $._allowances[owner][spender] = value;
  says: Both approval paths write allowance without a pause, supply or external-contract guard.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy
  storage: '0x142132154914985ba23d6a30b33646e52640e754'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004b90fe28b9d40a35dcb389954fcc14f89554f554'
  says: The reviewed proxy uses the implementation whose source was examined.
  for:
  - notes
- id: token-name
  call: '0x142132154914985ba23d6a30b33646e52640e754'
  fn: name()(string)
  is: Royco Senior Tranche sNUSD
  says: The proxy reports its token name.
  for:
  - notes
- id: supply
  call: '0x142132154914985ba23d6a30b33646e52640e754'
  fn: totalSupply()(uint256)
  is: 0
  says: The share supply is zero at the pinned block.
  for:
  - what
- id: pause
  call: '0x142132154914985ba23d6a30b33646e52640e754'
  fn: paused()(bool)
  is: false
  says: The tranche is not paused at the pinned block.
  for:
  - notes
- id: direct-call
  call: '0x142132154914985ba23d6a30b33646e52640e754'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: A read-only direct approval through the proxy succeeds at the pinned block.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-14213215, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This Royco proxy accepts holder-signed permits beside direct approve. Both allowance paths bypass
    the transfer pause and have no supply guard; direct approve succeeds at the pinned block. INFORMATIONAL PQ-19
    applies only when holders move to real code. The reader accepted the author and refuter checks unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked proxy linkage and unmodified permit require holder recovery; direct approval shares its allowance write and succeeds at the block without the transfer pause or supply guards."
  claims: "c38aff3de1bcb929b802e0996a282d9d30e7d5c4d5e5512d7eee14416377cf3a"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked proxy linkage and unmodified permit require holder recovery; direct approval shares its allowance write and succeeds at the block without the transfer pause or supply guards."
  claims: "c38aff3de1bcb929b802e0996a282d9d30e7d5c4d5e5512d7eee14416377cf3a"
related: []
---

## What happens

This Royco tranche accepts ECDSA permits to set share allowances; its share supply is zero at the block. Under EIP-8151, holders moving to real code lose permit but retain direct approve; EIP-7702 delegations keep working.

## Evidence

- [Permit](https://etherscan.io/address/0x4b90fe28b9d40a35dcb389954fcc14f89554f554#code) recovers the holder's signature before setting allowance.
- [Approve](https://etherscan.io/address/0x4b90fe28b9d40a35dcb389954fcc14f89554f554#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs RoycoSeniorTranche, inheriting ERC20PermitUpgradeable through RoycoVaultTranche. permit checks the supplied deadline, consumes the holder's nonce, hashes the typed permit and requires ECDSA.recover to match the holder before _approve writes allowance. ECDSA rejects failed recovery. Neither permit nor _approve has a pause, supply, role or external-contract guard. Direct approve uses the caller as holder and reaches the same allowance write. The balance-update hook is not invoked by allowance changes. State at block 26438999: the token is named Royco Senior Tranche sNUSD, supply is zero and paused is false. These facts do not establish absence of other assets.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 fallback: the inherited permit uses ECDSA recovery without an account-code branch or contract-signature fallback.
- Ruled out: Unused implementation: the reviewed address is the proxy; its implementation slot points to the source examined.
- Ruled out: Closed path: permit and approval have no supply or pause guard; the zero share supply does not disable allowances.
- Ruled out: Direct-path absence: inherited approve calls the same _approve implementation and a pinned read-only call returns true.
- Ruled out: Later signature recheck: permit sets allowance immediately; this is not a voucher or channel claim.
- Ruled out: No replay is supplied by this dossier; no sender-gas or executed-failure claim is made. This assessment concerns migration only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
