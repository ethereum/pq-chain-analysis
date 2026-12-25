---
id: bridgeminter-f79ab7db-signer-key
format: 2
title: "ELMT's bridge minter trusts two fixed keys with forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint ELMT without limit; the token's owner can name another minter."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  name: "BridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913#code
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
impact: funds-loss
action: "Deploy a minter that checks post-quantum signatures and make it ELMT's issuer."
evidence_level: source
checks:
- id: "approver-sig"
  source: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  file: "bridge_minter.sol"
  line: 51
  has: "require(checkEncoding(approvedMessage,messageHash,hashToVerify,approver));"
  says: "the call requires a signature that recovers to the stored approver"
  for: [evidence-1, what, notes]
- id: "notary-sig"
  source: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  file: "bridge_minter.sol"
  line: 52
  has: "require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));"
  says: "the call requires a second signature that recovers to the stored notary"
  for: [evidence-1, what, notes]
- id: "keys-set"
  source: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  file: "bridge_minter.sol"
  lines: [23, 24]
  has: "approver = _approver; notary = _notary;"
  says: "both keys are written once, in the constructor"
  for: [evidence-1, what, notes]
- id: "only-fn"
  bytecode: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  has: "639e07f0db14610030575b600080fd5b"
  says: "the dispatcher compares one selector, bridge, and reverts for any other call"
  for: [what, justification, notes]
- id: "recover"
  source: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  file: "bridge_minter.sol"
  line: 108
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the signature is recovered with the ECDSA precompile"
  for: [what, justification, action, notes]
- id: "compare"
  source: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  file: "bridge_minter.sol"
  line: 67
  has: "return signer == recoverSigner(messageHash, signedMessage);"
  says: "a signature that does not recover to the stored key makes the check false"
  for: [what, justification, action, notes]
- id: "notary-slot"
  storage: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  slot: 0
  is: "0x2f62c8df48a9b8ac5204f6befe20a6313f7adb64"
  says: "the stored notary is this address at the block"
  for: [what, notes]
- id: "approver-slot"
  storage: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  slot: 1
  is: "0xf2e706f3f563209b24237d0279233a1ca0adf8cb"
  says: "the stored approver is this address at the block"
  for: [what, notes]
- id: "mint-to-sender"
  source: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  file: "bridge_minter.sol"
  line: 55
  has: "IMinter(tokenAddress).mint(sender, bridgedAmount);"
  says: "the minted tokens go to the address named in the call, not to the caller"
  for: [what, whose, notes]
- id: "elmt-symbol"
  call: "0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f"
  fn: "symbol()(string)"
  is: "ELMT"
  says: "the token this minter mints is ELMT"
  for: [evidence-2, what, notes]
- id: "issuer-slot"
  storage: "0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f"
  slot: 2
  is: "0x000000000000000000000008f79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  says: "ELMT stores this contract as its issuer, packed with its 8 decimals in one slot"
  for: [what, notes]
- id: "token-owner"
  storage: "0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f"
  slot: 0
  is: "0x762157037a7d8c45ada39905fdce1d458c035725"
  says: "ELMT's owner is this address at the block"
  for: [evidence-2, what, notes]
- id: "safe-version"
  call: "0x762157037a7d8c45ada39905fdce1d458c035725"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "ELMT's owner is a Safe 1.3.0"
  for: [evidence-2, notes]
- id: "safe-threshold"
  call: "0x762157037a7d8c45ada39905fdce1d458c035725"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it needs two of its owners to act"
  for: [evidence-2, notes]
- id: "safe-owners"
  call: "0x762157037a7d8c45ada39905fdce1d458c035725"
  fn: "getOwners()(address[])"
  is: ["0xcd1e39d28842233c626aa6262bec90ca957e4291", "0xde2114d60540b7234501764dca6a0b3a8e4bc80c"]
  says: "it has two owners"
  for: [evidence-2, notes]
- id: "issuer-set"
  call: "0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f"
  fn: "setIssuer(address)()"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0x762157037a7d8c45ada39905fdce1d458c035725"
  is: ""
  says: "ELMT's owner can set a new issuer"
  for: [evidence-2, what, justification, notes]
- id: "issuer-guard"
  call: "0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f"
  fn: "setIssuer(address)()"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0x00000000000000000000000000000000000000ff"
  reverts: true
  says: "any other sender cannot set the issuer"
  for: [justification, notes]
- id: "mint-guard"
  call: "0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f"
  fn: "mint(address,uint256)()"
  args: ["0x00000000000000000000000000000000000000ff", "1"]
  from: "0x00000000000000000000000000000000000000ff"
  reverts: true
  says: "only the issuer can mint ELMT"
  for: [what, justification, notes]
- id: "open-submit"
  source: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
  file: "bridge_minter.sol"
  lines: [43, 44]
  has: "external checkNonce(nonce){"
  says: "bridge has no sender restriction"
  for: [what, notes]
- id: "no-pause"
  selector: "0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913"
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: eLMT's bridge minter trusts two fixed keys with forgeable signatures."
  claims: "80cece3912e5cfafdba48c33269c06b1b1315ac64e52e7d88a1f0fa103001ab3"
related:
- bridgeminter-f79ab7db-fixed-signer
---

## What happens

This contract mints ELMT for bridged transfers when two fixed keys, an approver and a notary, both sign with ECDSA. Any account can submit the call. A quantum attacker who derives both keys can mint any amount and dilute every holder.

## Evidence

- The [verified source](https://etherscan.io/address/0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913#code) needs one signature to recover to the stored approver and one to the stored notary.
- [ELMT's owner](https://etherscan.io/address/0x762157037a7d8c45ada39905fdce1d458c035725), a 2-of-2 Safe, can set another address as its issuer.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol 43-59), the only function, rebuilds the hash from nonce, receiver and amount and requires checkEncoding for the approver and the notary; each recovers with ecrecover (108) and compares with the key set in the constructor. Then it mints. ELMT's owner, a 2-of-2 Safe, can call setIssuer. No proxy. The signed path is live: both keys are set in the constructor and bridge has no pause or caller guard. Rated MEDIUM (exposure rubric, step 3): a new minter, named by the token's owner.

### Checks

- eth_getCode at block 26,700,000: 1,409 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913: verified, name BridgeMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: both keys are checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
