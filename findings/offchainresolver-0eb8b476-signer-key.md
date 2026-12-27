---
id: offchainresolver-0eb8b476-signer-key
format: 2
title: "payfra.me's ENS resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; no function here can bring a post-quantum check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc2a442dc163daecd8eb36fd060389d9a358ebb64"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and point no name at this one."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  file: "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/SignatureVerifier.sol"
  line: 27
  has: "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"
  says: "the gateway response's signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "allow"
  source: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  file: "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol"
  lines: [98, 101]
  has: "signers[signer],"
  says: "resolveWithProof accepts the answer only if the recovered signer is on the stored list"
  for:
  - evidence-1
  - what
- id: "url"
  call: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  fn: "url()(string)"
  args: []
  is: "https://payfra.me/resolver/{sender}/{data}.json"
  says: "the resolver points clients to an off-chain gateway"
  for:
  - what
- id: "rotate"
  source: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  file: "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol"
  lines: [128, 131]
  has: "function setSigners(address[] calldata _signers) external onlyOwner {"
  says: "the owner can add keys to the signer list"
  for:
  - justification
  - action
- id: "owner"
  call: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  fn: "owner()(address)"
  args: []
  is: "0xc2a442dc163daecd8eb36fd060389d9a358ebb64"
  says: "the owner at the block"
  for:
  - justification
  - action
- id: "owner-live"
  nonce: "0xc2a442dc163daecd8eb36fd060389d9a358ebb64"
  min: 6
  says: "the owner account has sent 6 transactions: a live key"
  for:
  - notes
  - justification
- id: "signer-1"
  call: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  fn: "signers(address)(bool)"
  args: ["0xb9e7de28c2e6c8f3c29fc0e061485a34c5864614"]
  is: true
  says: "the first gateway key is on the signer list at the block"
  for:
  - notes
  - justification
- id: "signer-2"
  call: "0x0eb8b476b2d346537f302e99419b215d191a7efa"
  fn: "signers(address)(bool)"
  args: ["0xfbf1c84653574103358ab8b04ea70470146f8f7f"]
  is: true
  says: "the second gateway key is on the signer list at the block"
  for:
  - notes
  - justification
- id: "signer-1-code"
  code: "0xb9e7de28c2e6c8f3c29fc0e061485a34c5864614"
  is: "empty"
  says: "the first gateway key has no code at the block"
  for:
  - notes
  - justification
- id: "signer-2-code"
  code: "0xfbf1c84653574103358ab8b04ea70470146f8f7f"
  is: "empty"
  says: "the second gateway key has no code at the block"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered key in signers (OffChainResolver.sol 98-101); two codeless keys listed and a live owner at the block"
  claims: "2f3496d0d00d29b8ac787ed2f31c58dce116b58adfce21c7f011a30f7856fc3a"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; no known name uses it, so MEDIUM by design (the census session's #2876 ruling, 2026-12-27)."
  claims: "bfb8954aba7ae6f442297c0de3a0b4f239470b53fe15c223b478b768428d8ec9"
related:
- offchainresolver-0eb8b476-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) recovers the gateway's signature with ECDSA and requires the signer to be on the stored list.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the gateway URL stored in url (payfra.me). Clients call resolveWithProof (a view function) with the gateway's response; SignatureVerifier.verify (line 27) recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile forwarding all gas (ECDSA.sol line 142), and checks expiry; resolveWithProof requires signers[signer] (OffChainResolver.sol lines 98-101). setSigners (lines 128-133) adds keys and removeSigner (lines 140-143) removes one, both onlyOwner. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. No name we know of uses it at the block (the registry's NewResolver logs in blocks 9,380,000 to 26,700,000, Xatu), so it is rated by design: the fix belongs to whoever points a name at it. Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: its only guards are each answer's expiry and the signer list, which holds two keys without code, and the owner key that changes the list has sent transactions.

### Checks

- eth_getCode at block 26,700,000: 7,840 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc2a442dc163daecd8eb36fd060389d9a358ebb64
- Sourcify for 0x0eb8b476b2d346537f302e99419b215d191a7efa: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer list and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
