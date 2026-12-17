---
id: puqcoin-19476409-signed-shortcut-lost
format: 2
title: PUQCoin holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder migrating to real code loses signed approvals, but direct approve remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19476409469a25c97916630402024c1c8958532b'
  name: PUQCoin
  code: verified
  code_url: https://etherscan.io/address/0x92d79c6ea337a636163226bfe7214b447fdc4413#code
  proxy_of: '0x92d79c6ea337a636163226bfe7214b447fdc4413'
  copies: 2
  family: d4f6ff7ae321e7ef185a023b04ac2543
  upgradeable: 'yes'
  admin: '0x14ee87c6872acd854901ac392c1033cbc6e634b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch integrations to direct approve before migrating their accounts to real code.
evidence_level: source
checks:
- id: implementation
  storage: '0x19476409469a25c97916630402024c1c8958532b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000092d79c6ea337a636163226bfe7214b447fdc4413'
  says: The proxy runs the cited implementation.
  for:
  - what
- id: inherit
  source: '0x92d79c6ea337a636163226bfe7214b447fdc4413'
  file: project/contracts/PUQCoin.sol
  lines:
  - 10
  - 37
  has: contract PUQCoin is Initializable, ERC20Upgradeable, ERC20PermitUpgradeable, OwnableUpgradeable, UUPSUpgradeable
  says: PUQCoin inherits permit and approve without overrides.
  for:
  - what
- id: permit
  source: '0x92d79c6ea337a636163226bfe7214b447fdc4413'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit verifies the holder's ECDSA signature then sets allowance, subject to deadline and nonce.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x92d79c6ea337a636163226bfe7214b447fdc4413'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses ecrecover and rejects failed recovery.
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x92d79c6ea337a636163226bfe7214b447fdc4413'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approve uses the caller rather than a recovered signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x92d79c6ea337a636163226bfe7214b447fdc4413'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 309
  has: $._allowances[owner][spender] = value;
  says: The common approval operation writes allowance after address validation, without pause or supply gates.
  for:
  - evidence-2
  - what
- id: name
  call: '0x19476409469a25c97916630402024c1c8958532b'
  fn: name()(string)
  is: PUQCoin
  says: The proxy identifies its token as PUQCoin.
  for:
  - notes
- id: supply
  call: '0x19476409469a25c97916630402024c1c8958532b'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: The token has a positive supply at this proxy.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-19476409, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19: migration to real code removes the ECDSA approval shortcut, while the same
    holder retains direct approve. Prepare integrations for direct calls. The reader checked concrete inheritance
    and the complete shared allowance path; the refuter agrees and no correction was needed.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy runs PUQCoin's inherited ECDSA permit and direct approve; both share allowance validation and storage, with no supply or pause gate."
  claims: "e55332f967f3ed45c4046399dd3c4985d7f33de52093435737ae79561e9445b5"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy runs PUQCoin's inherited ECDSA permit and direct approve; both share allowance validation and storage, with no supply or pause gate."
  claims: "e55332f967f3ed45c4046399dd3c4985d7f33de52093435737ae79561e9445b5"
related: []
---

## What happens

PUQCoin uses ECDSA permits to set token allowances. Under EIP-8151, holders whose accounts take real code lose permit but can still call approve directly. EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x92d79c6ea337a636163226bfe7214b447fdc4413#code) recovers the holder's signature and sets its allowance.
- [approve](https://etherscan.io/address/0x92d79c6ea337a636163226bfe7214b447fdc4413#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The proxy's implementation slot points to PUQCoin, which inherits ERC20PermitUpgradeable without overriding permit or approve. permit checks the caller-supplied deadline, consumes the holder's nonce, hashes the EIP-712 message, recovers with ECDSA and requires the recovered holder before _approve. ECDSA rejects failed recovery; there is no ERC-1271 branch. _approve checks the holder and spender addresses and writes the allowance. No pause, sale phase, balance or supply gate restricts approvals. The parallel approve path uses msg.sender and the same allowance write. The proxy reports PUQCoin and a total supply of 100000000000000000000000000 at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Wrong implementation and unused implementation: read the proxy's implementation slot, name and positive supply at this address; this assessment concerns the proxy, not the implementation's own state.
- Ruled out: ERC-1271 fallback: the complete permit body uses ECDSA recovery and comparison, with no contract-signature branch.
- Ruled out: Loss of direct approvals: inherited approve calls the same _approve operation as permit and imposes no signature requirement.
- Ruled out: A permanently closed path: the permit deadline is supplied per call, and neither approval path has a global pause or cap.
- Ruled out: A fixed-budget recovery or observed activation-only regression: the source uses Solidity ecrecover, and the dossier supplies no replay to support a separate gas claim.
- Ruled out: A later recheck of rights already delivered: permit changes allowance in the same call, rather than settling a payment voucher or channel balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
