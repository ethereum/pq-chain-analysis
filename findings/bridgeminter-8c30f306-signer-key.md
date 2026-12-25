---
id: bridgeminter-8c30f306-signer-key
format: 2
title: "Switch token's bridge minter trusts two fixed keys with forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint without limit; the code is fixed, and the token's owner names its minter."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  name: "BridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a minter that checks post-quantum signatures and make it the token's issuer."
evidence_level: source
checks:
- id: "mint"
  source: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  file: "bridge_minter.sol"
  line: 55
  has: "IMinter(tokenAddress).mint(sender, bridgedAmount);"
  says: "the bridge mints the token to the address named in the call"
  for: [what, notes]
- id: "approve-req"
  source: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  file: "bridge_minter.sol"
  line: 51
  has: "require(checkEncoding(approvedMessage,messageHash,hashToVerify,approver));"
  says: "a signature from the stored approver is required before the mint"
  for: [evidence-1, what, notes]
- id: "notary-req"
  source: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  file: "bridge_minter.sol"
  line: 52
  has: "require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));"
  says: "a signature from the stored notary is required before the mint"
  for: [evidence-1, what, notes]
- id: "compare"
  source: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  file: "bridge_minter.sol"
  line: 67
  has: "return signer == recoverSigner(messageHash, signedMessage);"
  says: "the recovered address is compared with the stored key passed in"
  for: [what, justification, action, notes]
- id: "recover"
  source: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  file: "bridge_minter.sol"
  line: 108
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the signature is recovered with the ecrecover precompile"
  for: [what, justification, action, notes]
- id: "ctor-write"
  source: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  file: "bridge_minter.sol"
  lines: [23, 24]
  has: "approver = _approver; notary = _notary;"
  says: "both keys are written in the constructor and nowhere else"
  for: [evidence-2, what, justification, notes]
- id: "no-owner"
  call: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner to call a setter"
  for: [evidence-2, what, justification, notes]
- id: "no-upgrade"
  selector: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  fn: "upgradeTo(address)"
  absent: true
  says: "no upgrade function in the runtime code"
  for: [evidence-2, what, justification, notes]
- id: "no-set-notary"
  selector: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  fn: "setNotary(address)"
  absent: true
  says: "no function with the selector of a notary setter"
  for: [what, notes]
- id: "no-set-approver"
  selector: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  fn: "setApprover(address)"
  absent: true
  says: "no function with the selector of an approver setter"
  for: [what, notes]
- id: "open-submit"
  source: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  file: "bridge_minter.sol"
  lines: [43, 44]
  has: "external checkNonce(nonce){"
  says: "bridge has no sender restriction"
  for: [what, notes]
- id: "recent"
  tx: "0x9d20e65755ff24f49c4eab889744124b636473d92ba3bc6216449c3c14fce301"
  ok: true
  says: "a signed mint succeeded in block 26,448,382"
  for: [justification, action, notes]
- id: "no-pause"
  selector: "0x8c30f3061c736538ba71fd8955ce1a811ed0d668"
  fn: "paused()"
  absent: true
  says: "no pause function in the runtime code"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: switch token's bridge minter trusts two fixed keys with forgeable signatures."
  claims: "d7870e2ae34abf552798c16ff20874e579ac8ff43d9cc8aec4e3826101cccfc2"
related:
- bridgeminter-8c30f306-fixed-signer
---

## What happens

This contract mints the Switch token for bridged transfers when two fixed keys, an approver and a notary, both sign with ECDSA. Any account can submit the call. A quantum attacker who derives both keys can mint any amount and dilute every holder.

## Evidence

- The [verified source](https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code) requires a signature from the stored approver and from the stored notary before it mints.
- The [constructor](https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code) is the only place either key is written; the contract answers no owner call and has no upgrade function.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol 43-59), the only function, requires checkEncoding for the approver and the notary (51-52); each recovers with ecrecover (108) and compares with the key set in the constructor. Then it mints. Nothing here replaces the keys. The keys still sign: a mint ran in block 26,448,382. The signed path is live: both keys are set in the constructor and bridge has no pause or caller guard. Rated MEDIUM (exposure rubric, step 3): a new minter.

### Checks

- eth_getCode at block 26,700,000: 1,409 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x8c30f3061c736538ba71fd8955ce1a811ed0d668: verified, name BridgeMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: both keys are checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
