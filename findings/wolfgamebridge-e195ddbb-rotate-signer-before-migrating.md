---
id: wolfgamebridge-e195ddbb-rotate-signer-before-migrating
format: 2
title: Wolf Gen2 bridge mints stop if its signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the owner can install a new signer key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe195ddbb48bf2ccee049cff277e8344643f54b21'
  name: WolfGameBridge
  code: verified
  code_url: https://etherscan.io/address/0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa#code
  proxy_of: '0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa'
  copies: 2
  family: b281cf7f20d82d3cd1e51b2e44645c0b
  upgradeable: 'yes'
  admin: '0x5641d3f12e8dd979bc0dd555d4c3dd6f5d48e14c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa'
  file: /contracts/aux/WolfGameBridge.sol
  lines:
  - 48
  - 52
  has: signerAddress == messageHash.toEthSignedMessageHash().recover(signature)
  says: mint recovers the signature over (caller, mintId) with ECDSA and requires it to equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa'
  file: /contracts/aux/WolfGameBridge.sol
  lines:
  - 54
  - 56
  has: woolfGen2.mint(msg.sender);
  says: after the signature check, mint mints a Gen2 token to the caller
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa'
  file: /contracts/aux/WolfGameBridge.sol
  lines:
  - 66
  - 68
  has: function updateSignerAddress(address newSignerAddress) external onlyOwner
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe195ddbb48bf2ccee049cff277e8344643f54b21'
  fn: owner()(address)
  is: '0x25025e203f892f50c357bc0703eaf258879a8def'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0x25025e203f892f50c357bc0703eaf258879a8def'
  is: 708
  says: the owner is an account that has sent 708 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xe195ddbb48bf2ccee049cff277e8344643f54b21'
  fn: signerAddress()(address)
  is: '0xb0485fa76b10ae597c1449a2b5d84785e1d2d61e'
  says: the stored signer key is set
  for:
  - what
- id: signer-code
  code: '0xb0485fa76b10ae597c1449a2b5d84785e1d2d61e'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - what
- id: gen2-name
  call: '0xfb40afd6b7cb87922e4fd828771c62421447e1d5'
  fn: name()(string)
  is: Wolf Gen2
  says: the contract the bridge mints through is named Wolf Gen2
  for:
  - what
- id: controller
  call: '0xfb40afd6b7cb87922e4fd828771c62421447e1d5'
  fn: controllers(address)(bool)
  args:
  - '0xe195ddbb48bf2ccee049cff277e8344643f54b21'
  is: true
  says: Wolf Gen2 lists this bridge as a controller allowed to mint
  for:
  - what
- id: mint-ok
  call: '0xfb40afd6b7cb87922e4fd828771c62421447e1d5'
  data: '0x6a627842000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe195ddbb48bf2ccee049cff277e8344643f54b21'
  is: 0x
  says: a Gen2 mint called by the bridge succeeds at the block, so the signed path is open
  for:
  - what
- id: owner-code
  code: '0x25025e203f892f50c357bc0703eaf258879a8def'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e195ddbb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (what users give up before a mint signature not established): Wolf
    Game bridge mint needs the stored signerAddress; the live owner can updateSignerAddress. LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "a5ba2ade8194a14f35173c1c482bfa64354a04b521d4422a7de16b4b5fca609a"
related: []
---

## What happens

This bridge mints a Wolf Gen2 NFT to a caller who shows a signature from one stored signer key over the caller and a mint id. If that key's account moves to real code, its signatures stop counting and minting stops until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa#code) requires the recovered address to equal the stored signerAddress, then mints through Wolf Gen2.
- [updateSignerAddress](https://etherscan.io/address/0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

The proxy runs WolfGameBridge. mint(mintId, signature) (lines 45-57) requires mintIds[mintId] to be unused, hashes (msg.sender, mintId), recovers the signer with OpenZeppelin ECDSA over the eth-signed-message hash and requires it to equal the stored signerAddress, then calls woolfGen2.mint(msg.sender). At the block: signerAddress is 0xb0485f…d61e, an account with no code and nonce 0 (presumed live); woolfGen2 is the Wolf Gen2 proxy 0xfb40…e1d5, which is not paused and lists this bridge as a controller; an eth_call of Gen2 mint from the bridge succeeds, while one from another address reverts 'Only controllers can mint'. updateSignerAddress (lines 66-69) is onlyOwner and sets any non-zero key; the owner 0x2502…8def has no code and nonce 708.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mint compares only the ECDSA-recovered address (lines 49-52).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas.
- Ruled out: a closed path: Gen2 is not paused, the bridge is a controller, and a Gen2 mint from the bridge succeeds at the block.
- Ruled out: an unset or already-migrated key: signerAddress is non-zero and has no code at the block.

### Questions

- Do users give up something (a token or payment on another chain or off chain) before they receive a mint signature? If so, a signature already handed out could be voided by the signer migrating, which would make this a rated finding rather than a notice; no check here shows how signatures are issued.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
