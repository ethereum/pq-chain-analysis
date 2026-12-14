---
id: bridge-a3a3e830-signer-key
format: 2
title: wLBC bridge mints on its signer key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the signer key mints unbacked wLBC, claims on the custodian's LBC; the fix is a new deployment.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xa3a3e8304c88b017153ba5dfccdaccb7116a185f"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa3a3e8304c88b017153ba5dfccdaccb7116a185f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdc3988ce217c27db9d46377af25b537cc229e658"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: wrap-recover
  source: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  file: contracts/Bridge.sol
  line: 108
  has: if (digest.recover(signature) != signer) revert InvalidSignature();
  says: wrap requires the signature to recover to the stored signer
  for:
  - what
  - evidence-1
  - justification
- id: mint
  source: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  file: contracts/Bridge.sol
  lines:
  - 110
  - 111
  has: processed[lbcTxid] = true; token.mint(to, amount);
  says: after the check, wrap marks the deposit processed and mints to the recipient
  for:
  - what
  - evidence-1
- id: signer
  call: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  fn: signer()(address)
  is: '0xdc3988ce217c27db9d46377af25b537cc229e658'
  says: the stored signer at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xdc3988ce217c27db9d46377af25b537cc229e658'
  is: empty
  says: the signer has no code, so EIP-8151 still recovers it
  for:
  - notes
- id: live
  call: '0xb0f2c4f8b7c0f088f7844947ecbf1220bfca08c1'
  fn: bridge()(address)
  is: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  says: the token's minter is this bridge at the block
  for:
  - evidence-3
  - what
  - notes
- id: tx
  tx: '0xf1d91bbe88b84b9a746010fdc9bec76801769d5dce37483915f8d7802a5d26d3'
  to: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  ok: true
  says: a real wrap sent directly to the bridge succeeded
  for:
  - notes
- id: unwrap-burn
  source: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  file: contracts/Bridge.sol
  line: 126
  has: token.burn(msg.sender, amount);
  says: unwrapping burns the holder's wLBC for a native LBC payout off chain
  for:
  - evidence-2
  - whose
  - what
- id: set-signer
  source: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  file: contracts/Bridge.sol
  line: 69
  has: function setSigner(address newSigner) external onlyOwner {
  says: only the owner rotates the signing key
  for:
  - justification
  - notes
- id: no-proxy
  storage: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0xa3a3e8304c88b017153ba5dfccdaccb7116a185f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wrap requires the voucher to recover to the stored signer, marks the LBC txid and mints wLBC; the token's minter is this bridge; no proxy or upgrade"
  claims: "3cc96ec7a9b04300c2a6190b84d61410c9c5075d8808efea00d875a431729219"
related: []
---

## What happens

The live bridge mints wLBC to any address once its signer key signs the wrap voucher with ECDSA; unwrapping burns wLBC and the off-chain custodian pays native LBC. Forging the signer key mints unbacked supply that dilutes holders.

## Evidence

- [wrap](https://etherscan.io/address/0xa3a3e8304c88b017153ba5dfccdaccb7116a185f#code) requires the signature to recover to the stored signer, then mints wLBC to the recipient.
- [unwrap](https://etherscan.io/address/0xa3a3e8304c88b017153ba5dfccdaccb7116a185f#code) burns the holder's wLBC, and the custodian pays native LBC off chain.
- The wLBC [token](https://etherscan.io/token/0xb0f2c4f8b7c0f088f7844947ecbf1220bfca08c1) names this bridge as its minter.

## Reviewer notes

### Mechanism

wrap (contracts/Bridge.sol 97-114) is open to any caller: it refuses a used lbcTxid, recovers the signature over (to, amount, lbcTxid) with ECDSA (108) and requires the stored signer, then mints wLBC to to (111). unwrap (122-130) burns the caller's wLBC (126) and records the request; the off-chain custodian pays native LBC for it. setSigner (69-73) is onlyOwner (0xdc3988ce, who is also the signer) and installs another ECDSA key. At block 26,600,000 the bridge is in use (a real wrap on record) and holds about $0. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): the fix is a new deployment users move to.

### Checks

- eth_getCode at block 26,600,000: 2,815 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xdc3988ce217c27db9d46377af25b537cc229e658
- Sourcify/Blockscout for 0xa3a3e8304c88b017153ba5dfccdaccb7116a185f: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds about $0; the exposure is the unbacked minting of wLBC, a claim on the custodian's native LBC.
- setSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1638 against verified source; backed immutability with checks and tied the evidence and action to their checks.
