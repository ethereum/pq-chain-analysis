---
id: xplusbridge-92f228e6-rotate-signer-before-migrating
format: 2
title: XplusBridge withdrawals stop if its relayer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the relayer's account takes real code, and the owner can set a new relayer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92f228e6d9e823caa4ac22df9c5b811cb8820223'
  name: XplusBridge
  code: verified
  code_url: https://etherscan.io/address/0x791c9cf4f28b264239d8aa98773d61aa57d2af1a#code
  proxy_of: '0x791c9cf4f28b264239d8aa98773d61aa57d2af1a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new relayer with setRelayer before the current relayer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x791c9cf4f28b264239d8aa98773d61aa57d2af1a'
  file: contracts/XplusBridge.sol
  lines:
  - 296
  - 297
  has: 'address recoveredAddress = digest.recover(signature); require(recoveredAddress == relayer, "XplusBridge:
    invalid signature");'
  says: withdraw recovers the signer with ECDSA and requires it to be the stored relayer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x791c9cf4f28b264239d8aa98773d61aa57d2af1a'
  file: contracts/XplusBridge.sol
  lines:
  - 148
  - 150
  has: function setRelayer(address _relayer) external onlyOwner { _setRelayer(_relayer); }
  says: the owner can set the relayer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setbody
  source: '0x791c9cf4f28b264239d8aa98773d61aa57d2af1a'
  file: contracts/XplusBridge.sol
  lines:
  - 343
  - 348
  has: relayer = _relayer;
  says: _setRelayer stores the new relayer address
  for:
  - action
  - evidence-2
  - what
- id: relayer
  call: '0x92f228e6d9e823caa4ac22df9c5b811cb8820223'
  fn: relayer()(address)
  is: '0x5775f4ce24742c006bf35c1170ef0107d130acf1'
  says: the stored relayer at the block
  for:
  - what
- id: relayercode
  code: '0x5775f4ce24742c006bf35c1170ef0107d130acf1'
  is: empty
  says: the relayer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x92f228e6d9e823caa4ac22df9c5b811cb8820223'
  fn: owner()(address)
  is: '0x3338badfce4ed35d347ba7077dceefa5afb4e42d'
  says: the bridge's owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x3338badfce4ed35d347ba7077dceefa5afb4e42d'
  is: 32
  says: the owner is an account that has sent 32 transactions
  for:
  - notes
- id: rotatecall
  call: '0x92f228e6d9e823caa4ac22df9c5b811cb8820223'
  data: '0x6548e9bc0000000000000000000000002de860312b99b737d70abec0676357a11ffdb384'
  from: '0x3338badfce4ed35d347ba7077dceefa5afb4e42d'
  is: 0x
  says: setRelayer called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x92f228e6d9e823caa4ac22df9c5b811cb8820223'
  data: '0x6548e9bc0000000000000000000000002de860312b99b737d70abec0676357a11ffdb384'
  from: '0x2de860312b99b737d70abec0676357a11ffdb384'
  reverts_with: caller is not the owner
  says: setRelayer called by another account reverts
  for:
  - evidence-2
- id: adminowner
  call: '0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd'
  fn: owner()(address)
  is: '0x3338badfce4ed35d347ba7077dceefa5afb4e42d'
  says: the proxy's admin is owned by the bridge's owner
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
- who: r-92f228e6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x791c9cf4). PQ-17 INFORMATIONAL: XplusBridge withdraw pays only when ECDSA
    recovers the stored relayer (keyless, nonce 0); the owner (keyless, 32 txs, also owns the ProxyAdmin) can setRelayer,
    passing at the block. A deposit is marked withdrawn only when paid, so voiding a signature loses nothing. Holds
    0 ETH; whose empty. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "1f3ff08b51dcdf68e4524212d0099406021e0b1b89f31d7a0672175528669d8e"
related: []
---

## What happens

XplusBridge releases a withdrawal when its EIP-712 signature recovers, with ECDSA, to the stored relayer address. If the relayer's account takes real code, withdrawals stop until the owner sets a new relayer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x791c9cf4f28b264239d8aa98773d61aa57d2af1a#code) recovers the signature with ECDSA and requires it to equal the stored relayer.
- [setRelayer](https://etherscan.io/address/0x791c9cf4f28b264239d8aa98773d61aa57d2af1a#code) lets the [owner](https://etherscan.io/address/0x3338badfce4ed35d347ba7077dceefa5afb4e42d) replace the relayer; the same account owns the proxy's admin.

## Reviewer notes

### Mechanism

The proxy runs XplusBridge. withdraw (lines 249-308) builds an EIP-712 digest of the deposit, recovers the signer with OpenZeppelin ECDSAUpgradeable.recover (line 296) and requires it to equal the stored relayer (line 297) before _withdraw sends ETH or tokens. Under EIP-8151 a relayer account with real code recovers nothing, so recover reverts and every withdrawal fails. setRelayer (lines 148-150, onlyOwner) calls _setRelayer (lines 343-351), which stores any new nonzero address. At block 26,438,999 the relayer is 0x5775f4ce24742c006bf35c1170ef0107d130acf1 (no code, nonce 0), the owner is 0x3338badfce4ed35d347ba7077dceefa5afb4e42d (no code, nonce 32), and setRelayer called from the owner succeeds while a call from another account reverts. The EIP-1967 admin 0x8f0c6598102954e88c5033fa5f8113b0a4ff3efd is a ProxyAdmin owned by the same account, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a relayer with code: the implementation's sources contain no isValidSignature call; withdraw compares the recovered address only (line 297).
- Ruled out: a second recovery or signed path: withdraw is the only function that recovers a signature.
- Ruled out: an unset or contract relayer: relayer() returns an account with no code at the block.
- Ruled out: an unused implementation: this address is the proxy, initialized (Initializable slot 0 is 1) with its own relayer, operator and owner; depositCount is 3.
- Ruled out: a rated issue: the recovery goes through Solidity's ecrecover with all gas, no fixed gas amount; the relayer's signatures are not held by a party who later relies on them beyond the withdrawal itself.
- Ruled out: holdings: the tool read 0 ETH and no priced token; which tokens were added could not be listed (TokenAdded logs are not in the 2,000 blocks after deployment at 17,626,239), so the card says nothing of what it holds and leaves whose empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
