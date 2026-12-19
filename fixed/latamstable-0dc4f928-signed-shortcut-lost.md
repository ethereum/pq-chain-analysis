---
id: latamstable-0dc4f928-signed-shortcut-lost
format: 2
title: wARS holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only for a holder that moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dc4f92879b7670e5f4e4e6e3c801d229129d90d'
  name: LatamStable
  code: verified
  code_url: https://etherscan.io/address/0xba0030bba7112171a8a5bcc417ee1994051321b9#code
  proxy_of: '0xba0030bba7112171a8a5bcc417ee1994051321b9'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve spenders with a direct approve call once your account takes real code; permit signatures
  stop working.'
evidence_level: source
checks:
- id: permit-recover
  source: '0xba0030bba7112171a8a5bcc417ee1994051321b9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xba0030bba7112171a8a5bcc417ee1994051321b9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 151
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: name
  call: '0x0dc4f92879b7670e5f4e4e6e3c801d229129d90d'
  fn: symbol()(string)
  args: []
  is: wARS
  says: the token's symbol is wARS
  for:
  - what
- id: supply
  call: '0x0dc4f92879b7670e5f4e4e6e3c801d229129d90d'
  fn: totalSupply()(uint256)
  args: []
  is: '11229561839852121272421280368'
  says: holders hold about 11.23 billion wARS at the block
  for:
  - whose
- id: initialized
  storage: '0x0dc4f92879b7670e5f4e4e6e3c801d229129d90d'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '1'
  says: the proxy itself is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0dc4f928, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The wARS (Peso Argentino) proxy (verified LatamStable): OpenZeppelin''s permit accepts only an
    ECDSA signer equal to the holder, with no ERC-1271 path; approve stays open. A PQ-19 migration notice, INFORMATIONAL
    (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit only accepts ECDSA.recover == owner (ERC20PermitUpgradeable.sol:66-68), no isValidSignature; approve (ERC20Upgradeable.sol:149-151) stays direct; proxy live"
  claims: "fb5a921cc8485b52c1b1d3621d9f7f09b74ddb0c96e6bfa2b1f5d2e2fba3c256"
related: []
---

## What happens

The wARS (Peso Argentino) token lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xba0030bba7112171a8a5bcc417ee1994051321b9#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xba0030bba7112171a8a5bcc417ee1994051321b9#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy running LatamStable (OpenZeppelin ERC20 upgradeable with Permit, Pausable, AccessControl, UUPS). permit (ERC20PermitUpgradeable lines 49-72) hashes the EIP-712 struct, calls ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then calls _approve. Under EIP-8151 a holder whose account has real code makes ecrecover return nothing, so its permits revert. approve (ERC20Upgradeable lines 149-153) sets the allowance for msg.sender with no signature, so the act stays open by a direct call. The proxy is initialized and in use at the block (initializer slot 1, totalSupply about 11.23 billion wARS, not paused).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: none in the implementation's source (no isValidSignature).
- Ruled out: an unused implementation: the proxy itself is initialized (Initializable slot is 1) and has a non-zero supply at the block.
- Ruled out: a rated issue: ECDSA.recover forwards all gas, no gas amount is fixed in the code, and nobody else holds a permit signature to recheck later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
