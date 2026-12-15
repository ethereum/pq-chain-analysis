---
id: evermoondistribution-1abf296e-rotate-signer-before-migrating
format: 2
title: Evermoon distribution stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1abf296e2fd901ff8cc0fef116932019668c3c86'
  name: EvermoonDistribution
  code: verified
  code_url: https://etherscan.io/address/0x5bae1ae743092981dd46187c586da06f7d6d63c1#code
  proxy_of: '0x5bae1ae743092981dd46187c586da06f7d6d63c1'
  copies: 2
  family: a9983a9328c742274b8fee6e3adad551
  upgradeable: 'yes'
  admin: '0x995c655026b9b2fde12e1c310a9320034cf9ce2b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: claim-sig
  source: '0x5bae1ae743092981dd46187c586da06f7d6d63c1'
  file: src/EvermoonDistribution.sol
  line: 83
  has: if (ECDSA.recover(hash, signature_) != __signer) revert ErrInvalidSignature();
  says: claim recovers the signature with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: deposit-sig
  source: '0x5bae1ae743092981dd46187c586da06f7d6d63c1'
  file: src/EvermoonDistribution.sol
  line: 58
  has: if (ECDSA.recover(hash, signature_) != __signer) revert ErrInvalidSignature();
  says: deposit also requires the stored signer's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: claim-pay
  source: '0x5bae1ae743092981dd46187c586da06f7d6d63c1'
  file: src/EvermoonDistribution.sol
  line: 99
  has: 'payable(msg.sender).call{value: amount_}'
  says: claim sends the signed amount of ETH to the claimer
  for:
  - what
- id: claim-id
  source: '0x5bae1ae743092981dd46187c586da06f7d6d63c1'
  file: src/EvermoonDistribution.sol
  lines:
  - 86
  - 93
  has: if (claimID_ != __depositID) {
  says: a claim must name the current depositCount and be above the claimer's last claim
  for:
  - what
- id: setter
  source: '0x5bae1ae743092981dd46187c586da06f7d6d63c1'
  file: src/EvermoonDistribution.sol
  lines:
  - 73
  - 75
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1abf296e2fd901ff8cc0fef116932019668c3c86'
  fn: signer()(address)
  is: '0x2289A1FCdcf78263fc25bc2c3A9613207043663B'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x2289a1fcdcf78263fc25bc2c3a9613207043663b'
  is: empty
  says: the signer's account has no code
  for:
  - justification
- id: owner
  call: '0x1abf296e2fd901ff8cc0fef116932019668c3c86'
  fn: owner()(address)
  is: '0x31D650bdE669fFcd5A7E1745D6E8306c8100E520'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x31d650bde669ffcd5a7e1745d6e8306c8100e520'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x31d650bde669ffcd5a7e1745d6e8306c8100e520'
  min: 173
  says: the owner has sent transactions, so it is live
  for:
  - action
- id: count
  call: '0x1abf296e2fd901ff8cc0fef116932019668c3c86'
  fn: depositCount()(uint256)
  is: '0'
  says: no deposit has ever been made
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1abf296e2fd901ff8cc0fef116932019668c3c86'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1abf296e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EvermoonDistribution (proxy): deposits and claims need an ECDSA signature from one stored signer,
    with no ERC-1271 path; the owner (a live account without code) replaces it with setSigner. PQ-17 migration notice,
    re-rated LOW to INFORMATIONAL. Dormant: no deposit has been made and it holds no ETH. The refuter agreed on
    every part; no corrections. The study counts one more address running this code, which the dossier does not
    name (listed on the task).'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim and deposit require ECDSA.recover to equal the stored signer (EvermoonDistribution.sol:83, :58), which the live owner can replace with setSigner (:73-75)."
  claims: "134193e189451532ef83d5fbc39212c497b341d0210d979c931a1020d911157d"
related: []
---

## What happens

It pays out ETH claims, and takes the owner's deposits, only with an ECDSA signature from one stored signer key. If that key's account moves to real code, both stop; an EIP-7702 delegation keeps working. It has never taken a deposit and holds no ETH; its owner can deposit and replace the signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x5bae1ae743092981dd46187c586da06f7d6d63c1#code) recovers the signer with ECDSA in claim and deposit and requires the stored signer.
- The [owner](https://etherscan.io/address/0x31d650bde669ffcd5a7e1745d6e8306c8100e520) can replace the [signer](https://etherscan.io/address/0x2289a1fcdcf78263fc25bc2c3a9613207043663b) with setSigner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation is EvermoonDistribution. claim (lines 78-104) recovers the signer of (sender, amount, 'claim', claimID) with OpenZeppelin ECDSA.recover and reverts unless it equals the stored signer (line 83), then requires claimID to equal depositCount and exceed the sender's last claim, and sends the amount in ETH. deposit (lines 47-66) is onlyOwner and also requires the stored signer's ECDSA signature (line 58). setSigner (lines 73-75) lets the owner replace the key at any time. At the block depositCount is 0, so claim cannot succeed (claimID would have to be both 0 and above 0) until the owner makes a deposit; the contract holds no ETH. The signer is an account without code that has sent no transaction; the owner is an account without code that has sent 173. If the signer's account takes real code, ecrecover returns nothing for it and both deposit and claim revert; the owner restores them by calling setSigner with a new key. emergencyWithdraw (lines 68-71) lets the owner take out the ETH balance without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: claim and deposit call only ECDSA.recover and compare with the stored address (lines 58, 83).
- Ruled out: an unused implementation: this address is the proxy users call, initialized with a signer and an owner (signer() and owner() return set addresses).
- Ruled out: a path closed for good: the owner is an account without code that has sent 173 transactions and can deposit and replace the signer.
- Ruled out: locked funds: the contract holds no ETH and emergencyWithdraw lets the owner withdraw ETH without a signature; it accepts no ETH except through deposit.
- Ruled out: a rated issue that breaks by itself: the recovery goes through Solidity's ecrecover with all gas forwarded, so no fixed gas amount; no signature is checked later on chain for another party, since claim is checked when it is used and the signer can stop signing at will.
- Ruled out: other copies: the study counts one more address running this code; it is not this card's and was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
