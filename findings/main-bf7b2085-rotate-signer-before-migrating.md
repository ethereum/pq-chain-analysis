---
id: main-bf7b2085-rotate-signer-before-migrating
format: 2
title: "Whitelist mints would stop if the verifier's account took real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can name another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0"
  name: "main"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0#code
  proxy_of: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x35e2201fd264dd0e099c0543cdc7fbde9f9eb9c5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set as verifier only a key without real code, and replace it with setVerify before its account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  file: "main.sol"
  line: 72
  has: "address signatory = ecrecover(digest, v, r, s);"
  says: "the signer of a whitelist mint is recovered with ecrecover"
  for: [what, evidence-1, justification, notes]
- id: match
  source: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  file: "main.sol"
  line: 127
  has: "if(getSignatory(sign_hash,v,r,s) == verifyAddress){"
  says: "it must be the stored verifier"
  for: [what, evidence-1, justification, notes]
- id: white
  source: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  file: "main.sol"
  line: 203
  has: "require(verify(tokenAddr, payer, v, _r, _s),\"invalid white\");"
  says: "mintWhite is refused otherwise"
  for: [what, evidence-1, notes]
- id: only
  source: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  file: "main.sol"
  line: 184
  has: "require(!isWhiteList[tokenAddr],\"whiteList required\");"
  says: "a whitelisted token has no other mint"
  for: [what, notes]
- id: no-1271
  bytecode: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: verifier
  call: "0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0"
  fn: "verifyAddress()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no verifier is set at this block"
  for: [what, evidence-2, notes]
- id: nonzero
  source: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  file: "main.sol"
  line: 74
  has: "require(signatory != address(0), \"INVALID_SIG\");"
  says: "an empty recovery is refused, so an unset verifier accepts nothing"
  for: [what, notes]
- id: setter
  source: "0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  file: "main.sol"
  line: 107
  has: "function setVerify(address _verify) public onlyOwner{"
  says: "setVerify is for the owner"
  for: [evidence-2, action, notes]
- id: replace
  call: "0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0"
  data: "0x851f5b2c00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x510d377736eabb5cdf81d185cbe46500b08ba360"
  is: "0x"
  says: "the owner names another signer by a direct call to setVerify"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0"
  data: "0x851f5b2c00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: owner
  call: "0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0"
  fn: "owner()(address)"
  is: "0x510d377736eabb5cdf81d185cbe46500b08ba360"
  says: "the owner"
  for: [evidence-2, notes]
- id: owner-key
  code: "0x510d377736eabb5cdf81d185cbe46500b08ba360"
  is: "empty"
  says: "the owner has no code"
  for: [notes]
- id: owner-key-live
  nonce: "0x510d377736eabb5cdf81d185cbe46500b08ba360"
  min: 25
  says: "it has sent transactions"
  for: [notes]
- id: created
  nonce: "0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0"
  is: 2
  says: "the launcher has created one token"
  for: [notes]
- id: logic
  storage: "0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhite needs the verifier's signature and none is set; the live plain-key owner sets one by direct call (others refused). Replaceable by direct call, so covered: INFORMATIONAL, no unfixed."
  claims: "8a55fabc32e5b7e1924a4891086cb14678fea93f0a4efd703da5b6d88b54b8ad"
related: []
---

## What happens

This launcher lets buyers of a whitelisted token mint only with an ECDSA signature of one verifier. If that key's account takes real code, those mints are refused until the owner names another; an EIP-7702 delegation keeps working. No verifier is set yet, so no whitelist mint can pass now.

## Evidence

- mintWhite in [the code](https://etherscan.io/address/0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa#code) needs a signature that ecrecover traces to the stored verifier.
- [The contract](https://etherscan.io/address/0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0) has no verifier yet; its owner sets one with setVerify.

## Reviewer notes

### Mechanism

The proxy runs 0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa. mintWhite (line 196) requires verify, which hashes the token and the buyer, recovers the signer (line 72) and compares it with verifyAddress (line 127). mint (line 177) refuses whitelisted tokens (line 184), so for them the signature is the only way in. Other tokens mint and burn without one. The path is dormant and not closed: the owner has a live key and can set a verifier at any time.

### Checks

- eth_getCode at block 26,732,540: 2,161 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa
- EIP-1967 admin slot at block 26,732,540: 0x35e2201fd264dd0e099c0543cdc7fbde9f9eb9c5
- Sourcify for 0xbf7b20855d8ff1ec573232fff1da1501bd18dfb0: verified, name TransparentUpgradeableProxy
- Sourcify for 0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa: verified, name main
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `main-8b5f6ff7-rotate-signer-before-migrating`; the verifier and the owner here are this address's own.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
