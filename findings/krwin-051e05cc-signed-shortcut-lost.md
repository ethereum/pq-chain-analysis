---
id: krwin-051e05cc-signed-shortcut-lost
format: 2
title: KRWIN holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x051e05cc8173bf7b06e3918df7026db98932cc78'
  name: KRWIN
  code: verified
  code_url: https://etherscan.io/address/0x598517ecaf70375cb57cc901abad2e9c7aca9218#code
  proxy_of: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  copies: 5
  family: 2ae2377b18d1aa156893b1f40698df77
  upgradeable: 'yes'
  admin: '0x8107662cd764b076b9cd782fa5bb17cd8140041a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell KRWIN holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: initialized
  storage: '0x051e05cc8173bf7b06e3918df7026db98932cc78'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy was initialized once, which set the permit domain; its signed path is live
  for:
  - what
- id: supply
  call: '0x051e05cc8173bf7b06e3918df7026db98932cc78'
  fn: totalSupply()(uint256)
  is: '213633400000000000000000'
  says: 213,633.4 tokens (18 decimals) exist at the block, so the proxy is in use
  for:
  - what
- id: no-1271
  selector: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: recover
  source: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-scope
  source: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  file: contracts/KRWIN.sol
  line: 87
  has: function _update(address from, address to, uint256 amount) internal virtual override whenNotPaused {
  says: the pause gates only balance updates, not permit or approve
  for:
  - notes
- id: disable-init
  source: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  file: contracts/KRWIN.sol
  line: 57
  has: _disableInitializers();
  says: the implementation's constructor locks its own initializer
  for:
  - notes
- id: name
  source: '0x598517ecaf70375cb57cc901abad2e9c7aca9218'
  file: contracts/KRWIN.sol
  line: 16
  has: contract KRWIN is
  says: the implementation contract is named KRWIN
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
- who: r-051e05cc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KRWIN token proxy (213,633.4 supply): permit checked by ECDSA only, approve the twin; pause,
    blacklist and freeze cover balance updates only, so permit is live. PQ-19 migration notice, INFORMATIONAL (was
    LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner, approve direct; pause, blacklist and freeze sit in _update only; proxy initialized with supply"
  claims: "ca559e776eec8ac75abc29f9fa82ef447afbea3c93521c56ee40e0101546c1ad"
related: []
---

## What happens

KRWIN is a token whose permit, open at the block, sets a holder's allowance from the holder's ECDSA signature without asking an account with code. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x598517ecaf70375cb57cc901abad2e9c7aca9218#code) recovers the signer with ECDSA and requires it to be the holder named in the call.
- [approve](https://etherscan.io/address/0x598517ecaf70375cb57cc901abad2e9c7aca9218#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation is KRWIN, an upgradeable OFT token with ERC20Permit (OpenZeppelin upgradeable 5.4). permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, uses the holder's nonce, recovers the EIP-712 digest with ECDSA (plain ecrecover) and reverts unless the result is the owner argument, then calls _approve. KRWIN overrides neither permit nor _approve. approve (ERC20Upgradeable.sol, lines 143-147) sets the same allowance for the caller. Pause, blacklist and freeze sit in _update (KRWIN.sol, lines 87-89), not on permit or approve, so no stored guard closes the signed path: it is live at the block: the proxy points at this implementation and is initialized, and only an upgrade by its admin could change it.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature selector (either form) in the implementation, and no SignatureChecker in its source.
- Ruled out: another recovery: ECDSA is used only by permit; the LayerZero OFT code recovers nothing.
- Ruled out: the implementation used alone: its constructor disables initializers (KRWIN.sol, line 57); the proxy, initialized and holding the supply, is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
