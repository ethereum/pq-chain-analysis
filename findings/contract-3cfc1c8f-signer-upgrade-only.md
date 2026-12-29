---
id: contract-3cfc1c8f-signer-upgrade-only
format: 2
title: Sandwich RFQ quotes stop if its quote key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the quote and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057'
  code: bytecode
  code_url: https://etherscan.io/address/0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057#code
  proxy_of: '0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfc883afdca9f704522a6e28647605d719ccc8721'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that trusts a new quote key before the current key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer-eq
  bytecode: '0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7'
  has: 73651ed4cc2557d2956f1e98e2dbe57c755403ce2614
  says: the running code compares a value with the constant address 0x651e…ce26 (PUSH20 then EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: badsig
  bytecode: '0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7'
  has: '62616420736967'
  says: the code holds the revert reason "bad sig"
  for:
  - evidence-1
  - what
- id: reserve
  bytecode: '0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7'
  has: '72657365727665'
  says: the code holds the revert reason "reserve", raised when its own balance cannot pay the fill
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer-const
  call: '0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057'
  data: '0x1d4e8900'
  is: '0x000000000000000000000000651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the contract reports 0x651e…ce26 as its fixed signer constant
  for:
  - evidence-1
  - justification
- id: domain
  call: '0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  args: []
  is:
  - '0x0f'
  - Sandwich RFQ
  - '1'
  - 1
  - '0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract signs quotes under the EIP-712 name Sandwich RFQ
  for:
  - what
- id: owner
  call: '0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057'
  fn: owner()(address)
  args: []
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the signer key is also the contract's owner
  for:
  - evidence-2
  - whose
- id: sweep-token
  selector: '0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7'
  fn: sweepToken(address,address,uint256)
  says: the owner can sweep the reserve's tokens
  for:
  - whose
- id: padmin-owner
  call: '0xfc883afdca9f704522a6e28647605d719ccc8721'
  fn: owner()(address)
  args: []
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the signer key owns the proxy admin
  for:
  - action
  - evidence-2
  - justification
- id: upgrade-fn
  call: '0xfc883afdca9f704522a6e28647605d719ccc8721'
  fn: UPGRADE_INTERFACE_VERSION()(string)
  args: []
  is: 5.0.0
  says: the proxy admin is OpenZeppelin's 5.0.0 ProxyAdmin, which upgrades through upgradeAndCall
  for:
  - action
  - justification
- id: upgrade-run
  call: "0xfc883afdca9f704522a6e28647605d719ccc8721"
  fn: "upgradeAndCall(address,address,bytes)()"
  args: ["0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057", "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11", "0x"]
  from: "0x651ed4cc2557d2956f1e98e2dbe57c755403ce26"
  override: {"0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11": {"code": "0x00"}}
  is: []
  says: "called by the proxy admin's owner, an upgrade of this proxy to other code succeeds"
  for: [action, justification, notes]
- id: upgrade-other
  call: "0xfc883afdca9f704522a6e28647605d719ccc8721"
  fn: "upgradeAndCall(address,address,bytes)()"
  args: ["0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057", "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11", "0x"]
  from: "0x7777777777777777777777777777777777777713"
  override: {"0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11": {"code": "0x00"}}
  reverts: true
  says: "the same call from another account is refused"
  for: [action, notes]
- id: signer-code
  code: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  is: empty
  says: the signer key has no code at the block
  for:
  - evidence-2
  - what
- id: use
  tx: '0xdcc176ebed0e010f6846a7d27597ac5e7777261112d38b283f085691530866ae'
  to: '0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057'
  ok: true
  says: a real signed fill through this address succeeded
  for:
  - notes
- id: "who-sends"
  tx: "0xce458a75e6b6a38f8da7d1ca6dbbf8181dc6c26f0389b415747db0042f8fdb4f"
  to: "0x3cfc1c8f3ab1ebd58a5174d8020c6a015363f057"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cfc1c8f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Sandwich RFQ proxy (implementation unverified, judged from bytecode): both fill paths compare the
    recovered quote signer with the constant 0x651e...ce26 and revert ''bad sig'', with no ERC-1271 path and all
    gas to the precompile. Moved from fixed-signer to signer-upgrade-only (PQ-17, INFORMATIONAL): the address is
    an upgradeable proxy whose ProxyAdmin is owned by that same live key, so only an upgrade replaces the signer.
    Holds 1 UNI of operator reserve (owner-only sweep). This is the copy in use of the three RFQ implementations
    in this lane (5344a0de, 704a7950, cc497df9), which are removed. Refuter agreed; no corrections. Candidate on
    bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: signer-eq/signer-const: quote signer is a code constant; no-1271: no ERC-1271 path; padmin-owner+upgrade-src: only an upgrade replaces it \u2014 PQ-17 holds"
  claims: "f379b5de43cd45e0d686c35788c0acf81b08505ec52cb1cd333ca27b4f0d7636"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: fills pay from the operator's own reserve in one call and the key's owner can upgrade; a refused quote costs takers nothing. All 16 checks ok; whose backed by 3 checks."
  claims: "43316a8c503aff81d08ca204f6e13925ee90e7554454001a0b88b49e3c791412"
related: []
---

## What happens

This Sandwich RFQ swap contract fills a trade from its own reserve only on a quote signed by one key written into its code. If that key's account takes real code, every quote is refused until its owner upgrades, and takers can't make it vouch; a 7702 delegation keeps working.

## Evidence

- The [running code](https://etherscan.io/address/0xcc497df9aed4fa35d1f98c47d754e7294f3a42c7#code) compares the recovered signer with the fixed address 0x651e…ce26 and reverts with "bad sig".
- The same [key](https://etherscan.io/address/0x651ed4cc2557d2956f1e98e2dbe57c755403ce26) owns this contract and the proxy admin that can upgrade it.

## Reviewer notes

### Mechanism

Unverified implementation 0xcc49...42c7 behind a transparent proxy. Two payable swap entry points (selectors 0x73f9d110 and 0x2873a10a, the latter for allow-listed Kyber callers) hash the quote under the EIP-712 domain "Sandwich RFQ", recover it through the ecrecover precompile with all gas forwarded (PUSH1 1, GAS, STATICCALL), compare the result with the constant 0x651ed4cc2557d2956f1e98e2dbe57c755403ce26 (PUSH20 then EQ, twice) and revert "bad sig" otherwise. The constant is also returned by selector 0x1d4e8900. On success the contract pays from its own balance ("reserve" check) and marks the quote used. No storage slot holds the signer, so only a new implementation can change it; the ProxyAdmin 0xfc88...8721 (OZ 5.0.0, upgradeAndCall onlyOwner) is owned by the same key, which is an EOA with nonce 902 and no code at the block. That key also owns the implementation (owner()) and can sweep tokens and ETH. If it moved to real code it could still call upgradeAndCall directly, if its new code can make calls. Amended text: takers need the key's signature and lose the quote when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a setter for the signer: it is a PUSH20 constant in the code, not a storage value; only an upgrade replaces it, so the root issue is signer-upgrade-only rather than fixed-signer.
- Ruled out: a signature rechecked later: the quote is checked in the same call that fills it, and the taker loses nothing if the key stops counting.
- Ruled out: an unused address: the proxy is initialized (owner() is set) and the dossier lists 534 recoveries of this key up to block 24,679,019; one real fill, tx 0xdcc176eb…, succeeded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the check that only the owner can upgrade is now a simulated upgrade, because the source it read is on Blockscout only (the census on #6179).
